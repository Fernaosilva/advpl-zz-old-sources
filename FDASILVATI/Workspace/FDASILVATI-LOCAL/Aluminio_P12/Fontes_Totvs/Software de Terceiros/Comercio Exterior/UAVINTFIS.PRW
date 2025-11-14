#Include "Protheus.ch"
#Include "Average.ch" 
#Include "Dialog.ch"

#Define FO_READWRITE 02
#Define FO_EXCLUSIVE 16

/*
Funcao      : UAVINTFIS
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Inclusão de campos relacionados à integração padrão de dados fiscais.
Autor       : Igor de Araújo Chiba
Data/Hora   : 25/08/2008
Revisao     : Alessandro Rodrigues
Data/Hora   : 09/12/2008
Obs.        : 
*/

User Function UAVINTFIS()
lMsFinalAuto := .F.
cArqEmp := "SigaMat.Emp"
__cInterNet := Nil

Private cMessage
Private aArqUpd := {"EW2", "EW1"}
Private aREOPEN := {}
Private oMainWnd
Private cTabela := ""

//*** Definições para dados de importação ***
Private aSX3EW1 := {}
Private aSixEW1 := { {"EW1","1","EW1_FILIAL+EW1_NUMNF+EW1_SERNF","Num Nota+Serie"  ,"","","U","",""},;
                     {"EW1","2","EW1_FILIAL+EW1_CHAV"           ,"Chave Sequencial","","","U","",""} }
Private aSx2EW1 := {"EW1","\SYSTEM\",,"Integracao Fiscal" ,"","","","C",0,""}
Private aSx6EW1 := { {"  ","MV_AVG0175","C","Diretorio onde sera criado o arquivo TXT de"  ,"","","Integração Fiscal"                 ,"","","","","","","","","U","N"},;
                     {"  ","MV_AVG0176","C","Ambiente responsavel por enviar as transacoes","","","(Ex: Client 100, Client 200 etc)","","","","","","","","","U","N"} }
//***

//*** Definições para dados de exportação ***
Private aSX3EW2 := {}
Private aSixEW2 := { {"EW2","1","EW2_FILIAL+EW2_NUMNF+EW2_SERNF","Num Nota+Serie","","","U","",""},;
                     {"EW2","2","EW2_FILIAL+EW2_CMEXP"          ,"No Processo"   ,"","","U","",""} }
Private aSx2EW2 := {"EW2","\SYSTEM\",,"Integracao Fiscal" ,"","","","C",0,""}
Private aSx6EW2 := { {"  ","MV_AVG0175","C","Diretorio onde sera criado o arquivo TXT de"  ,"","","Integração Fiscal"                 ,"","","","","","","","","U","N"},;
                     {"  ","MV_AVG0176","C","Ambiente responsavel por enviar as transacoes","","","(Ex: Client 100, Client 200 etc)","","","","","","","","","U","N"} }
//***

Begin Sequence
   Set Dele On

   lHistorico	:= MsgYesNo("Deseja efetuar a atualizacao do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !", "Atenção")
   lEmpenho		:= .F.
   lAtuMnu		:= .F.

   Define Window oMainWnd From 0,0 To 01,30 Title "Atualização do Dicionário"

   Activate Window oMainWnd ;
       On Init If(lHistorico,(Processa({|lEnd| ExecProc(@lEnd)},"Processando","Aguarde , processando preparação dos arquivos",.F.) , Final("Atualização efetuada!")),oMainWnd:End())

End Sequence

Return

/*
Funcao      : ExecProc
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Função de processamento da gravação dos arquivos.
Autor       : Pedro Baroni
Data/Hora   : 11/06/2007
Revisao     : Alessandro Rodrigues
Data/Hora   : 09/12/2008
Obs.        :
*/

Static Function ExecProc(lEnd)
Local cTexto := ''
Local cFile  := ""
Local cMask  := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno := 0
Local nI     := 0
Local nX     := 0
Local lOpen  := .F. 
Local nCont  := 1

Private nModulo
Private aRecnoSM0 := {}

Begin Sequence

   ProcRegua(1)
   IncProc("Verificando integridade dos dicionários....")
   If ( lOpen := MyOpenSm0Ex() )
      dbSelectArea("SM0")
      dbGotop()
      While !Eof() 
         If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
            Aadd(aRecnoSM0,{Recno(),M0_CODIGO})
         EndIf			
         DbSkip()
      EndDo

      If lOpen
         For nI := 1 To Len(aRecnoSM0)
            SM0->(dbGoto(aRecnoSM0[nI,1]))
            RpcSetType(2) 
            RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)//Abre ambiente em rotinas automáticas

            cTexto += AtuDadosEEC()
            cTexto += AtuDadosEIC()

            //Atualizando base de dados
            __SetX31Mode(.F.)
            For nX := 1 To Len(aArqUpd)
               IncProc("Atualizando estruturas. Aguarde... ["+aArqUpd[nx]+"]")
               If Select(aArqUpd[nx])>0
                  dbSelecTArea(aArqUpd[nx])
                  dbCloseArea()
               EndIf
               X31UpdTable(aArqUpd[nx])
               If __GetX31Error()
                  Alert(__GetX31Trace())
                  Aviso("Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : "+ aArqUpd[nx] + ". Verifique a integridade do dicionario e da tabela.",{"Continuar"},2)
                  cTexto += "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "+aArqUpd[nx] +CHR(13)+CHR(10)
               EndIf
            Next nX		
            //Final da atualização da base de dados
            RpcClearEnv()//Fecha o ambiente
            If !( lOpen := MyOpenSm0Ex() )
               Exit 
            EndIf 
         Next nI 
         If lOpen
            cTexto := "Log da atualizacao "+CHR(13)+CHR(10)+cTexto
            __cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
            Define FONT oFont NAME "Mono AS" Size 5,12   //6,15
            Define MsDialog oDlg Title "Atualizacao concluida." From 3,0 to 340,417 Pixel
            
            @ 5,5 Get oMemo  Var cTexto MEMO Size 200,145 Of oDlg Pixel
            oMemo:bRClicked := {||AllwaysTrue()}
            oMemo:oFont:=oFont

            Define SButton  From 153,175 Type 1 Action oDlg:End() Enable Of oDlg Pixel //Apaga
            Define SButton  From 153,145 Type 13 Action (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
            Activate MsDialog oDlg Center	
         EndIf 
      EndIf
   EndIf

End Sequence

Return .T.

Static Function AtuDadosEEC()
Local cTexto := ""
Local nCont

   nModulo := 29 //SIGAEEC
   cTexto += Replicate("-",128)+CHR(13)+CHR(10)
   cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)
   *
   cTabela := "EW2"+SM0->M0_CODIGO+"0" 
   aSx2EW2[3] := cTabela
   *
   ProcRegua(1)
   // Atualiza o dicionário de dados
   IncProc("Analisando Dicionario de Dados...")  
   
   INICIAEEC()//Carregando os vetores

   cTexto += AtuSXX("SX2",1,aSx2EW2,"A Tabela",aSx2EW2[1]) // Atualizando SX2

   For nCont := 1 to Len(aSixEW2)
      cTexto += AtuSXX("SIX",1,aSixEW2[nCont],"O Indice",aSixEW2[nCont][1]+aSixEW2[nCont][2]) // Atualizando SIX
   Next		      
   For nCont := 1 to len(aSX6EW2) 
      cTexto += AtuSXX("SX6",1,aSx6EW2[nCont],"O Parametro",aSx6EW2[nCont][1]+aSx6EW2[nCont][2]) // Atualizando SX6
   Next
   For nCont := 1 to len(aSX3EW2) 
      cTexto += AtuSXX("SX3",2,aSX3EW2[nCont],"O Campo" ,aSX3EW2[nCont][3]) // Atualizando SX3
   Next  
   cTexto += MenuEEC()

Return cTexto

Static Function AtuDadosEIC()
Local cTexto := ""
Local nCont

   cTexto += Replicate("-",128)+CHR(13)+CHR(10)
   cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)
   *
   cTabela := "EW1"+SM0->M0_CODIGO+"0" 
   aSx2EW1[3] := cTabela
   *
   ProcRegua(1)
   //Atualiza o dicionário de dados
   IncProc("Analisando Dicionario de Dados...")  
   INICIAEIC()//Carregando os vetores
   cTexto += AtuSXX("SX2",1,aSx2EW1,"A Tabela",aSx2EW1[1])//Atualizando SX2
   For nCont := 1 to Len(aSixEW1)
      cTexto += AtuSXX("SIX",1,aSixEW1[nCont],"O Indice",aSixEW1[nCont][1]+aSixEW1[nCont][2]) //Atualizando SIX
   Next
   For nCont := 1 to len(aSX6EW1) 
      cTexto += AtuSXX("SX6",1,aSx6EW1[nCont],"O Parametro",aSx6EW1[nCont][1]+aSx6EW1[nCont][2])//Atualizando SX6
   Next 
   For nCont := 1 to len(aSX3EW1) 
      cTexto += AtuSXX("SX3",2,aSX3EW1[nCont],"O Campo" ,aSX3EW1[nCont][3])//Atualizando SX3
   Next
   cTexto += MenuEIC()

Return cTexto
/*
Funcao      : AtuSXX
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Função de processamento da gravação do SX2-dicionario de tabela
Autor       : Igor Chiba
Data/Hora   : 25/08/08
Revisao     : Alessandro Rodrigues
Obs.        : 09/12/2008
*/

Static Function AtuSXX(cAlias,nOrder,aSxx,cMenssage,cSeek)
Local cTexto := ''
Local lInclui := .F.
Local nI

Begin Sequence

   DBSelectArea(cAlias)
   (cAlias)->( DBSetOrder(nOrder) )
   lInclui:= !(cAlias)->( DBSeek(cSeek) ) 
   RecLock(cAlias,lInclui) 
      For nI:=1 to (cAlias)->(Fcount())
         If nI <= len(aSxx)  
            (cAlias)->( FieldPut(nI,aSxx[nI]) )         
         Else
            Exit
         EndIf
      Next 
   (cAlias)->( MSUnLock() )      
   If lInclui
      cTexto :=  cMenssage +" " +cSeek +' foi incluido com sucesso. '+ chr(10) + chr(13)
   Else
      cTexto :=  cMenssage +" " +cSeek +' foi atualizado com sucesso.'+ chr(10) + chr(13)
   EndIf
	
End Sequence

Return cTexto     

/*
Funcao      : INICIAEEC()
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Função que carrega o vetor aDicio
Autor       : Igor Chiba
Data/Hora   : 25/08/08
Revisao     :
Obs.        :
*/

Static Function INICIAEEC()

Private cUsado1  := ""
Private cUsado2  := ""

SX3->(DBSETORDER(2))

IF SX3->(DBSEEK("W6_FILIAL"))
   cUsado1  := SX3->X3_USADO
ENDIF

IF SX3->(DBSEEK("W6_HAWB"))
	cUsado2 := SX3->X3_USADO
ENDIF

Aadd(aSX3EW2,{"EW2","01","EW2_FILIAL","C",02,0,"Filial","Sucursal","Branch","Filial do Sistema","Sucursal","Branch of the System","@!","",cUsado1,"","",1,"","","","U","N","","","","","","","","","","","","",""})
Aadd(aSX3EW2,{"EW2","02","EW2_CODEMP","C",04,0,"Cod Empresa" ,"","","Codigo da Empresa"        ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW2,{"EW2","03","EW2_MANDAN","C",03,0,"Mandante"    ,"","","Mandante"                 ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW2,{"EW2","04","EW2_DOCFAT","C",25,0,"Doc Int NF"  ,"","","Documento Interno da NF"  ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW2,{"EW2","05","EW2_DAT_RE","D",08,0,"Data RE"     ,"","","Data da RE"               ,"","","@D","",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW2,{"EW2","06","EW2_NUM_RE","C",12,0,"Num RE"      ,"","","Numero do RE"             ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW2,{"EW2","07","EW2_INDFIS","C",01,0,"Ind Pes Fis" ,"","","Indicador Pessoa Fisica"  ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW2,{"EW2","08","EW2_CODFIS","C",06,0,"Cod Pes Fis" ,"","","Codigo da Pessoa Fisica"  ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW2,{"EW2","09","EW2_NUMNF" ,"C",20,0,"Numero NF"   ,"","","Numero da Nota Fiscal"    ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW2,{"EW2","10","EW2_SERNF" ,"C",05,0,"Serie NF"    ,"","","Serie da Nota Fiscal"     ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW2,{"EW2","11","EW2_CODPRO","C",15,0,"Cod Produto" ,"","","Codigo do Produto"        ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW2,{"EW2","12","EW2_CODNBM","C",10,0,"Cod NBM_NCM" ,"","","Codigo NBM_NCM"           ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW2,{"EW2","13","EW2_NUMATO","C",13,0,"Num Ato Conc","","","Numero Ato Concessorio"   ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW2,{"EW2","14","EW2_PESBRU","N",15,3,"Peso Bruto"  ,"","","Peso Bruto Mercadoria"    ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW2,{"EW2","15","EW2_PESLIQ","N",15,3,"Peso Liquido","","","Peso Liquido Mercadoria"  ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW2,{"EW2","16","EW2_VLRUN" ,"N",18,8,"Valor Unit"  ,"","","Valor Unitario Mercadoria","","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW2,{"EW2","17","EW2_NUMDDS","C",20,0,"Num DDE DSE" ,"","","Numero da DDE DSE"        ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW2,{"EW2","18","EW2_DTDDS" ,"D",08,0,"Data DDE DSE","","","Data da DDE DSE"          ,"","","@D","",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW2,{"EW2","19","EW2_DATEMB","D",08,0,"Data Embarq" ,"","","Data de Embarque"         ,"","","@D","",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW2,{"EW2","20","EW2_DATAV" ,"D",08,0,"Data Averb"  ,"","","Data de Averbacao"        ,"","","@D","",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW2,{"EW2","21","EW2_MOEOP" ,"C",03,0,"Moeda"       ,"","","Moeda da Operacao"        ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW2,{"EW2","22","EW2_VLLIQ" ,"N",17,4,"Valor Liq"   ,"","","Valor Liquido Mercadoria" ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW2,{"EW2","23","EW2_VLMER" ,"N",17,4,"Valor USS"   ,"","","Valor Mercadoria em USS"  ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW2,{"EW2","24","EW2_VLMOED","N",17,4,"Vlr na Moeda","","","Valor Mercadoria na Moeda","","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW2,{"EW2","25","EW2_NUMFAT","C",20,0,"Num Invoice" ,"","","Numero da Invoice"        ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW2,{"EW2","26","EW2_DATFAT","D",08,0,"Data Invoice","","","Data da Invoice"          ,"","","@D","",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW2,{"EW2","27","EW2_INDTP" ,"C",01,0,"Tipo Operac" ,"","","Tipo de Operacao"         ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW2,{"EW2","28","EW2_IPRSE" ,"C",01,0,"Prod Ser Dir","","","Produto Servico Direito"  ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW2,{"EW2","29","EW2_INTP"  ,"C",01,0,"Ind Tpo Vend","","","Indicador Tipo de Venda"  ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW2,{"EW2","30","EW2_CMEXP" ,"C",20,0,"No Processo" ,"","","Numero Processo Embarque" ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW2,{"EW2","31","EW2_DTCOM" ,"D",08,0,"Dt Processo" ,"","","Data Processo Embarque"   ,"","","@D","",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW2,{"EW2","32","EW2_NUCON" ,"C",20,0,"Num Conh Emb","","","Numero Conhec Embarque"   ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW2,{"EW2","33","EW2_DTCON" ,"D",08,0,"Dt Conh Emb" ,"","","Data Conhec Embarque"     ,"","","@D","",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW2,{"EW2","34","EW2_INDAVE","C",01,0,"Ind Ave Desp","","","Indicador Averb Desp Exp" ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW2,{"EW2","35","EW2_CODREL","C",01,0,"Cod Relacion","","","Codigo de Relacionamento" ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW2,{"EW2","36","EW2_INTEG" ,"C",01,0,"Ind Integrac","","","Indicador de Integracao"  ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW2,{"EW2","37","EW2_CHAV"  ,"C",20,0,"Chave Seq"   ,"","","Chave Sequencial"         ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW2,{"EW2","38","EW2_DTINT" ,"D",08,0,"Dt Integrac" ,"","","Data da Integracao"       ,"","","@D","",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})

Return Nil

/*
Funcao      : INICIAEIC()
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Função que carrega o vetor aDicio
Autor       : Igor Chiba
Data/Hora   : 25/08/08
Revisao     :
Obs.        :
*/

Static Function INICIAEIC()

Private cUsado1  := ""
Private cUsado2  := ""

SX3->(DBSETORDER(2))

IF SX3->(DBSEEK("W6_FILIAL"))
   cUsado1  := SX3->X3_USADO
ENDIF

IF SX3->(DBSEEK("W6_HAWB"))
	cUsado2 := SX3->X3_USADO
ENDIF

Aadd(aSX3EW1,{"EW1","01","EW1_FILIAL","C",02,0,"Filial","Sucursal","Branch","Filial do Sistema","Sucursal","Branch of the System","@!","",cUsado1,"","",1,"","","","U","N","","","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","02","EW1_CODEMP","C",04,0,"Cod Empresa" ,"","","Codigo da Empresa"        ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","03","EW1_MANDAN","C",03,0,"Mandante"    ,"","","Mandante"                 ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","04","EW1_NUMDOC","C",10,0,"Numero Doc"  ,"","","Numero do Documento"      ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","05","EW1_DT_DI" ,"D",08,0,"Data DI"     ,"","","Data da DI"               ,"","","@D","",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","06","EW1_NUMDI" ,"C",10,0,"Num DI"      ,"","","Numero da DI"             ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","07","EW1_INDFIS","C",01,0,"Ind Pes Jur" ,"","","Indicador Pessoa Juridica","","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","08","EW1_CODFIS","C",06,0,"Cod Pes Jur" ,"","","Codigo da Pessoa Juridica","","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","09","EW1_NUMNF" ,"C",06,0,"Numero NF"   ,"","","Numero da Nota Fiscal"    ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","10","EW1_SERNF" ,"C",03,0,"Serie NF"    ,"","","Serie da Nota Fiscal"     ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","11","EW1_CODPRO","C",15,0,"Cod Produto" ,"","","Codigo do Produto"        ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","12","EW1_CODNBM","C",10,0,"Cod NBM_NCM" ,"","","Codigo NBM_NCM"           ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","13","EW1_VLRUN" ,"N",15,2,"Valor Unit"  ,"","","Valor Unitario na Moeda"  ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","14","EW1_VLRUNR","N",18,8,"Vlr Unit RS" ,"","","Valor Unitario em Reais"  ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","15","EW1_VLPRO" ,"N",14,2,"Valor Prod"  ,"","","Valor dos Produtos"       ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","16","EW1_VL_FRE","N",15,2,"Desp Fretes" ,"","","Despesas de Fretes"       ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","17","EW1_VL_SEG","N",15,2,"Desp Seguros","","","Despesas de Seguros"      ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","18","EW1_DESADU","N",15,2,"Desp Adua"   ,"","","Despesas Aduaneiras"      ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","19","EW1_VL_NF" ,"N",15,2,"Valor NF"    ,"","","Valor da Nota Fiscal"     ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","20","EW1_BS_IPI","N",15,2,"Base IPI"    ,"","","Base de Calculo do IPI"   ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","21","EW1_ALIPI" ,"N",06,2,"Aliq IPI"    ,"","","Aliquota do IPI"          ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","22","EW1_VL_IPI","N",15,2,"Valor IPI"   ,"","","Valor do IPI"             ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","23","EW1_BS_ICM","N",15,2,"Base Icms"   ,"","","Base de Calculo do Icms"  ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","24","EW1_ALIICM","N",06,2,"Aliq Icms"   ,"","","Aliquota do Icms"         ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","25","EW1_VL_ICM","N",14,2,"Valor Icms"  ,"","","Valor do Icms"            ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","26","EW1_BS_II" ,"N",15,2,"Base II"     ,"","","Base de Calculo do II"    ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","27","EW1_ALI_II","N",06,2,"Aliq II"     ,"","","Aliquota do II"           ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","28","EW1_VL_II" ,"N",15,2,"Valor II"    ,"","","Valor do II"              ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","29","EW1_VL_PIS","N",15,2,"Valor PIS"   ,"","","Valor do PIS"             ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","30","EW1_BS_PIS","N",15,2,"Base PIS"    ,"","","Base de Calculo do PIS"   ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","31","EW1_ALIPIS","N",06,2,"Aliq PIS"    ,"","","Aliquota do PIS"          ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","32","EW1_VL_COF","N",15,2,"Vlr Cofins"  ,"","","Valor do Cofins"          ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","33","EW1_BS_COF","N",15,2,"Base Cofins" ,"","","Base de Calculo do Cofins","","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","34","EW1_AL_COF","N",06,2,"Aliq Cofins" ,"","","Aliquota do Cofins"       ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","35","EW1_ADUSIC","N",15,2,"Desp Adu Icm","","","Despesas Adua sobre Icms" ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","36","EW1_MOEORI","C",03,0,"Moeda Origem","","","Moeda do Pais de Origem"  ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","37","EW1_LIQMER","N",18,8,"Vlr DI RS"   ,"","","Valor Liq Mercadoria RS"  ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","38","EW1_MER_US","N",18,8,"Vlr DI USS"  ,"","","Valor da Mercadoria USS"  ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","39","EW1_MER_MO","N",15,2,"Vlr DI Proc" ,"","","Valor DI Moeda Processo"  ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","40","EW1_PRSEDI","C",01,0,"Prod Ser Dir","","","Produto Servico Direito"  ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","41","EW1_MOEOPF","C",03,0,"Moeda Frete" ,"","","Moeda de Operacao Frete"  ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","42","EW1_FREMOE","N",15,2,"Desp Fretes" ,"","","Despesas de Fretes Moeda" ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","43","EW1_MOE_OP","C",03,0,"Moeda Seguro","","","Moeda de Operacao Seguro" ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","44","EW1_SEGMOE","N",15,2,"Desp Seguros","","","Desp Seguros Moeda"       ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","45","EW1_INTEG" ,"C",01,0,"Ind Integrac","","","Indicador de Integracao"  ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","46","EW1_CHAV"  ,"C",18,0,"Chave Seq"   ,"","","Chave Sequencial"         ,"","",""  ,"",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})
Aadd(aSX3EW1,{"EW1","47","EW1_DTINT" ,"D",08,0,"Dt Integrac" ,"","","Data da Integracao"       ,"","","@D","",cUsado2,"","",0,"","","","U","S","A","R","","","","","","","","","","",""})

Return Nil

/*
Funcao      : MyOpenSM0Ex
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Efetua a abertura do SM0 exclusivo
Autor       : Pedro Baroni
Data/Hora   : 11/06/2007
Revisao     :
Obs.        :
*/

Static Function MyOpenSM0Ex()

Local lOpen := .F. 
Local nLoop := 0 

Begin Sequence
   For nLoop := 1 To 20
       dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. ) 
	   If !Empty( Select( "SM0" ) ) 
	      lOpen := .T. 
		  dbSetIndex("SIGAMAT.IND") 
		  Exit	
	   EndIf
	   Sleep( 500 ) 
   Next nLoop 

   If !lOpen
      Aviso( "Atencao !", "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 ) 
   EndIf                                 
End Sequence

Return( lOpen ) 

/*
Funcao            : MENUEEC()
Parametros        : Nenhum
Retorno           : Nil
Objetivos         : Inclui novas opções no Menu (Integracao Fiscal)
Autor             : Alessandro Rodrigues
Data/Hora         : 09/12/2008
Autor Rotina Base : Eduardo C. Romanini
Obs.              :
*/
*------------------------*
Static Function MENUEEC()
*------------------------*
Local hFile, hFile2
Local cBuffer    := "", cBase := ""
Local nSize      := 0
Local cFuncao    := ""
Local cDesGrupo  := "" 
Local cDesItem1  := ""
Local cType      := ""
Local cNroModulo := ""
Local aTabelas, nI 
Local aOpcoes  
Local nPos, nPos1, nPos2, cMenu:=""
Local cRet := ""
Private aModulos := {"sigaeec","sigaeic","sigaedc","sigaeff","sigaeco"}
Private cModulo  := ""
Private cFile    := ""

Begin Sequence
   
   /*
      Seleciona o Módulo a ser alterado 
   */
   cModulo := aModulos[1] //Exportação
   //cModulo := aModulos[2] //Importação
   //cModulo := aModulos[3] //DrawBack
   //cModulo := aModulos[4] //Financiamento
   //cModulo := aModulos[5] //Contábil
   
   /*
      Seleciona o arquivo de menu a ser alterado.
   */   
   cFile := cModulo + ".xnu"
   
   /* 
      Array com as funcoes que já podem exitir no menu, começando da penultima função para a primeira.
      Será efetuado uma leitura sequencial no Array, de forma que a primeira que existir no menu
      será utilizada para pesquisa no Menu.
      A função que será inserida, ficará logo abaixo dessa função base.
   */
   aOpcoes := SelFuncao()
   
   If Empty(aOpcoes)
      MsgInfo("Nenhuma Função Base foi selecionada. O Menu não poderá ser atualizado.","Atenção")
      lRet := .F.
      Break
   EndIf  
   
   hFile := fOpen(cFile,FO_READWRITE+FO_EXCLUSIVE)
   
   IF fError() <> 0
      MsgStop("Não foi possível abrir o arquivo de menu.","Aviso")
      lRet := .F.
      Break
   Endif
    
   //Verifica o Tamaqnho total do arquivo
   nSize := fSeek(hFile,0,2)
   
   //Posiciona no Inicio do Arquivo
   FSeek(hFile,0)      
   
   cBuffer  := Space(nSize) // Aloca buffer
   FRead(hFile,@cBuffer,nSize) // Efetua leitura
   
   //Fecha arquivo
   FClose(hFile)
   
   
   //Inicializa as Variaveis que serão utilizadas na alteração do Menu.
   cFuncao    := "EECINTFIS"
   cDesGrupo  := "" 
   cDesItem1  := "Integração Fiscal"
   cType      := "3"         
   aTabelas   := {"EW2","SW9"}
   cNroModulo := NroModulo()
   
   /*
      Seleciona a Função que será utilizada para pesquisa no Menu.
      A função que será inserida, ficará logo abaixo dessa função base.
   */
   If ValType(aOpcoes) == "A"
       For nI := 1 To Len(aOpcoes)
           If At(AllTrim(aOpcoes[nI]),Upper(cBuffer)) == 0
              Loop
           Else    
              cBase := aOpcoes[nI]
              Exit
           EndIf
       Next
   Else
      cBase := aOpcoes   
   EndIf
   
   //Verifica se a função que será incluída não existe no menu.
   nPos := At(AllTrim(cFuncao),Upper(cBuffer))
   
   If nPos == 0
      
      hFile2 := FCreate(cFile,0)
      
      //Renomeia o menu antigo
      FRename(cFile,"MENU_OLD.XNU")
   
      nPos1 := At(Alltrim(cBase),Upper(cBuffer))
      If !Empty(cDesGrupo) 
         nPos2 := At("<MENU STATUS",Substr(Upper(cBuffer),nPos1,nSize))
      Else   
         nPos2 := At("</MENUITEM>",Substr(Upper(cBuffer),nPos1,nSize)) + 11
      EndIf
      nPos := nPos1 + nPos2

      If !Empty(cDesGrupo)
         cMenu := "<Menu Status="+CHR(34)+"Enable"+CHR(34)+">"                                 +ENTER +;
                  Space(24)+"<Title lang="+CHR(34)+"pt"+CHR(34)+">"+cDesGrupo+"</Title>"       +ENTER +;
                  Space(24)+"<Title lang="+CHR(34)+"es"+CHR(34)+">"+cDesGrupo+"</Title>"       +ENTER +;
                  Space(24)+"<Title lang="+CHR(34)+"en"+CHR(34)+">"+cDesGrupo+"</Title>"       +ENTER + Space(24) 
      Else
         cMenu += ENTER + Space(60)            
      EndIf
      cMenu := cMenu + "<MenuItem Status="+CHR(34)+"Enable"+CHR(34)+">"            +ENTER +;
                Space(80)+"<Title lang="+CHR(34)+"pt"+CHR(34)+">"+cDesItem1+"</Title>"       +ENTER +;
                Space(80)+"<Title lang="+CHR(34)+"es"+CHR(34)+">"+cDesItem1+"</Title>"       +ENTER +;
                Space(80)+"<Title lang="+CHR(34)+"en"+CHR(34)+">"+cDesItem1+"</Title>"       +ENTER +;
                Space(80)+"<Function>"+cFuncao+"</Function>"                                 +ENTER +;
                Space(80)+"<Type>"+cType+"</Type>"                                           +ENTER 
                For nI := 1 To Len(aTabelas)
                   cMenu += Space(80)+"<Tables>"+aTabelas[nI]+"</Tables>"+ENTER
                Next
      cMenu +=  Space(80)+"<Access>xxxxxxxxxx</Access>"                                      +ENTER +;
                Space(80)+"<Module>"+cNroModulo+"</Module>"                                  +ENTER +;
                Space(60)+"</MenuItem>"                                                    //+ENTER   
   
      If !Empty(cDesGrupo)
         cMenu += Space(16)+"</Menu>"                                                        +ENTER + Space(16)
      Else
         cMenu += Space(16)
      EndIf
      
      cBuffer := Substr(cBuffer,1,nPos-2) + cMenu + Substr(cBuffer,nPos-1,nSize)

      Fwrite(hFile2,cBuffer,Len(cBuffer))  
   
      cRet := "O menu do módulo SigaEEC foi atualizado." + ENTER
   
   Else
   
      cRet := "Não foi necessário atualizar o menu módulo SigaEEC." + ENTER
   
   EndIf
   
   fClose(hFile2)      
   
End Sequence

Return cRet

/*
Funcao            : MENUEIC()
Parametros        : Nenhum
Retorno           : Nil
Objetivos         : Inclui novas opções no Menu (Integracao Fiscal)
Autor             : Alessandro Rodrigues
Data/Hora         : 11/12/2008
Autor Rotina Base : Eduardo C. Romanini
Obs.              :
*/
*------------------------*
Static Function MENUEIC()
*------------------------*
Local hFile, hFile2
Local cBuffer    := "", cBase := ""
Local nSize      := 0
Local cFuncao    := ""
Local cDesGrupo  := "" 
Local cDesItem1  := ""
Local cType      := ""
Local cNroModulo := ""
Local aTabelas, nI 
Local aOpcoes  
Local nPos, nPos1, nPos2, cMenu:=""
Local cRet
Private aModulos := {"sigaeec","sigaeic","sigaedc","sigaeff","sigaeco"}
Private cModulo  := ""
Private cFile    := ""

Begin Sequence
   
   /*
      Seleciona o Módulo a ser alterado 
   */
   
   //cModulo := aModulos[1] //Exportação
     cModulo := aModulos[2] //Importação
   //cModulo := aModulos[3] //DrawBack
   //cModulo := aModulos[4] //Financiamento
   //cModulo := aModulos[5] //Contábil
   
   /*
      Seleciona o arquivo de menu a ser alterado.
   */   
   cFile := cModulo + ".xnu"
   
   /* 
      Array com as funcoes que já podem exitir no menu, começando da penultima função para a primeira.
      Será efetuado uma leitura sequencial no Array, de forma que a primeira que existir no menu
      será utilizada para pesquisa no Menu.
      A função que será inserida, ficará logo abaixo dessa função base.
   */
   aOpcoes := SelFuncao()
   
   If Empty(aOpcoes)
      MsgInfo("Nenhuma Função Base foi selecionada. O Menu não poderá ser atualizado.","Atenção")
      lRet := .F.
      Break
   EndIf  
   
   hFile := fOpen(cFile,FO_READWRITE+FO_EXCLUSIVE)
   
   IF fError() <> 0
      MsgStop("Não foi possível abrir o arquivo de menu.","Aviso")
      lRet := .F.
      Break
   Endif
    
   //Verifica o Tamaqnho total do arquivo
   nSize := fSeek(hFile,0,2)
   
   //Posiciona no Inicio do Arquivo
   FSeek(hFile,0)      
   
   cBuffer  := Space(nSize) // Aloca buffer
   FRead(hFile,@cBuffer,nSize) // Efetua leitura
   
   //Fecha arquivo
   FClose(hFile)
   
   
   //Inicializa as Variaveis que serão utilizadas na alteração do Menu.
   cFuncao    := "EICINTFIS"
   cDesGrupo  := "" 
   cDesItem1  := "Integração Fiscal"
   cType      := "3"         
   aTabelas   := {"EW1","SW9"}
   cNroModulo := NroModulo()
   
   /*
      Seleciona a Função que será utilizada para pesquisa no Menu.
      A função que será inserida, ficará logo abaixo dessa função base.
   */
   If ValType(aOpcoes) == "A"
       For nI := 1 To Len(aOpcoes)
           If At(AllTrim(aOpcoes[nI]),Upper(cBuffer)) == 0
              Loop
           Else    
              cBase := aOpcoes[nI]
              Exit
           EndIf
       Next
   Else
      cBase := aOpcoes   
   EndIf
   
   //Verifica se a função que será incluída não existe no menu.
   nPos := At(AllTrim(cFuncao),Upper(cBuffer))
   
   If nPos == 0
      
      hFile2 := FCreate(cFile,0)
      
      //Renomeia o menu antigo
      FRename(cFile,"MENU_OLD.XNU")
   
      nPos1 := At(Alltrim(cBase),Upper(cBuffer))
      If !Empty(cDesGrupo) 
         nPos2 := At("<MENU STATUS",Substr(Upper(cBuffer),nPos1,nSize))
      Else   
         nPos2 := At("</MENUITEM>",Substr(Upper(cBuffer),nPos1,nSize)) + 11
      EndIf
      nPos := nPos1 + nPos2

      If !Empty(cDesGrupo)
         cMenu := "<Menu Status="+CHR(34)+"Enable"+CHR(34)+">"                                 +ENTER +;
                  Space(24)+"<Title lang="+CHR(34)+"pt"+CHR(34)+">"+cDesGrupo+"</Title>"       +ENTER +;
                  Space(24)+"<Title lang="+CHR(34)+"es"+CHR(34)+">"+cDesGrupo+"</Title>"       +ENTER +;
                  Space(24)+"<Title lang="+CHR(34)+"en"+CHR(34)+">"+cDesGrupo+"</Title>"       +ENTER + Space(24) 
      Else
         cMenu += ENTER + Space(60)            
      EndIf
      cMenu := cMenu + "<MenuItem Status="+CHR(34)+"Enable"+CHR(34)+">"            +ENTER +;
                Space(80)+"<Title lang="+CHR(34)+"pt"+CHR(34)+">"+cDesItem1+"</Title>"       +ENTER +;
                Space(80)+"<Title lang="+CHR(34)+"es"+CHR(34)+">"+cDesItem1+"</Title>"       +ENTER +;
                Space(80)+"<Title lang="+CHR(34)+"en"+CHR(34)+">"+cDesItem1+"</Title>"       +ENTER +;
                Space(80)+"<Function>"+cFuncao+"</Function>"                                 +ENTER +;
                Space(80)+"<Type>"+cType+"</Type>"                                           +ENTER 
                For nI := 1 To Len(aTabelas)
                   cMenu += Space(80)+"<Tables>"+aTabelas[nI]+"</Tables>"+ENTER
                Next
      cMenu +=  Space(80)+"<Access>xxxxxxxxxx</Access>"                                      +ENTER +;
                Space(80)+"<Module>"+cNroModulo+"</Module>"                                  +ENTER +;
                Space(60)+"</MenuItem>"                                                    //+ENTER   
   
      If !Empty(cDesGrupo)
         cMenu += Space(16)+"</Menu>"                                                        +ENTER + Space(16)
      Else
         cMenu += Space(16)
      EndIf
      
      cBuffer := Substr(cBuffer,1,nPos-2) + cMenu + Substr(cBuffer,nPos-1,nSize)

      Fwrite(hFile2,cBuffer,Len(cBuffer))  
   
      cRet := "O menu do módulo SigaEIC foi atualizado." + ENTER
   
   Else
   
      cRet := "Não foi necessário atualizar o menu módulo SigaEIC." + ENTER
   
   EndIf
   
   fClose(hFile2)      
   
End Sequence


Return cRet

/*
Funcao            : SelFuncao(cDados)
Parametros        : cDados = Endereço de algum campo que receberá as informações.
Retorno           : Nil
Objetivos         : Seleciona a Função já existente no menu, onde o a Função que será incluída 
                    ficará posicionada abaixo. 
Autor             : Alessandro Rodrigues
Data/Hora         : 09/12/2006
Autor Rotina Base : Eduardo C. Romanini
Obs.              :
*/                    
*-------------------------------------*
Static Function SelFuncao(cDados)
*-------------------------------------*
Local cRet := ""

Begin Sequence   
   
   Do Case
      Case cModulo == aModulos[1] //Exportação
           cRet := {"AVDOCIMPOR","AVSELECTDO","EECDICDOC","EECIN315","EECPEM47","EDCDC150B","EICIN100","EICY0100","EECAA100"}
                    
      Case cModulo == aModulos[2] //Importação
           cRet  := {"EICTR175","EICIN100","EICWU100","EICOR102","EICTE110","EICIP300","EICAP200"}

      Case cModulo == aModulos[3] //Drawback
           cRet  := ""

      Case cModulo == aModulos[4] //Financiamento
           cRet  := ""
                
      Case cModulo == aModulos[5] //Contábil 
           cRet  := ""
  
   End Case

End Sequence

Return cRet

/*
Funcao     : NroModulo()
Parametros : Nenhum
Retorno    : Nil
Objetivos  : Seleciona o Número do Módulo.
Autor      : Julio de Paula Paz
Data/Hora  : 14/12/2006
Autor Rotina Base: Eduardo C. Romanini
Obs.       :
*/          
*-------------------------*
Static Function NroModulo()
*-------------------------*
Local cNro := ""                          

Do Case
      Case cModulo == aModulos[1] //Exportação
           cNro  := "29"

      Case cModulo == aModulos[2] //Importação
           cNro  := "17"

      Case cModulo == aModulos[3] //Drawback
           cNro  := "50"

      Case cModulo == aModulos[4] //Financiamento
           cNro  := "30"
     
      Case cModulo == aModulos[5] //Contábil 
           cNro  := "31"
  
   End Case

Return cNro