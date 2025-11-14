#INCLUDE "Protheus.ch"
/*
Funcao      : UAVNFE
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Atualização da tabela SX3	
Autor       : Anderson Soares Toledo
Data/Hora   : 13/10/2008
Revisao     :
Obs.        :
*/
User Function UAVNFE() 

cArqEmp := "SigaMat.Emp"
__cInterNet := Nil

Private cMessage
//Private aArqUpd	 := {"SW6","SW8","SWN","EIX"}
Private aArqUpd	 := {}
Private aREOPEN	 := {}
Private oMainWnd 

Begin Sequence
   Set Deleted On

   lHistorico 	:= MsgYesNo("Deseja efetuar a atualização do Dicionário? Esta rotina deve ser utilizada em modo exclusivo! Faça um backup dos dicionários e da Base de Dados antes da atualização, para eventuais falhas de atualização.", "Atenção")
   lEmpenho	:= .F.
   lAtuMnu		:= .F.
   /*WFS 18/11/2008
   Define Window oMainWnd From 0,0 To 01,30 Title "Atualização do Dicionário"

   Activate Window oMainWnd ;
       On Init If(lHistorico,(Processa({|lEnd| EECProc(@lEnd)},"Processando","Aguarde , processando preparação dos arquivos",.F.) , Final("Atualização efetuada!")),oMainWnd:End())
   */
   
   If lHistorico
      Define Window oMainWnd From 0,0 To 01,30 Title "Atualização do dicionário de dados"
         oProcess := MsNewProcess():New({|| EECProc(oProcess) }, "Aguarde...", "Executando atualização", .F.)
      Activate Window oMainWnd ;
          On Init (oProcess:Activate(), Final("Atualização executada."), oMainWnd:End())
   Else
      Final("A atualização não foi executada.")
   EndIf
   
End Sequence
	   
Return

/*
Funcao      : EECProc
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Função de processamento da gravação dos arquivos.
Autor       : Johann Wilfried Josefy
Revisao     :
Obs.        :
*/

Static Function EECProc(oProcess)
Local cTexto    := ''
Local cFile     :=""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        :=0
Local aRecnoSM0 := {}     
Local lOpen     := .F. 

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
		 dbSkip()
	  EndDo	
      
	  oProcess:SetRegua1(Len(aRecnoSM0) + 1)
	  oProcess:IncRegua1("Atualizando as filiais do sistema.")
		
	  If lOpen
	     For nI := 1 To Len(aRecnoSM0)             
		     SM0->(dbGoto(aRecnoSM0[nI,1]))
		     oProcess:IncRegua1("Atualizando a empresa " + SM0->M0_CODIGO + " " + SM0->M0_NOME ) //Empresa[2] + Filial[3]	     
			 RpcSetType(2) 
			 RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)  //Abre ambiente em rotinas automáticas
			 nModulo := 17 //SIGAEIC
			 lMsFinalAuto := .F.
			 cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			 cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)
	  		 //ProcRegua(1)
       		 // Atualiza o dicionario de dados.³
			 //IncProc("Analisando Dicionario de Dados...")
             cTexto += AtuSX2(oProcess) //WFS
			 cTexto += AtuSX3(oProcess)
			 cTexto += AtuSX6(oProcess) //WFS
			 cTexto += AtuSX7(oProcess) //WFS
			 cTexto += AtuSIX(oProcess) //WFS

			 oProcess:SetRegua2(Len(aArqUpd)+1)
 			 //ProcRegua(Len(aArqUpd))
			 __SetX31Mode(.F.)
			 For nX := 1 To Len(aArqUpd)
			     //IncProc("Atualizando estruturas. Aguarde... ["+aArqUpd[nx]+"]")
			     oProcess:IncRegua2("Atualizando estruturas. Aguarde... ["+aArqUpd[nx]+"]")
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
			 RpcClearEnv()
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

Return(.T.)

/*
Funcao      : AtuSIX (oProcess)
Parametros  : oProcess
Retorno     : cTexto
Objetivos   : Função de processamento da gravação do SIX - Índices
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 17/11/08
Revisao     :
Obs.        :
*/

Static Function AtuSIX(oProcess)
Local cTexto := ""         
Local cAlias := ""
//Local , nInc, nCont, 
Local aSIX:= {}
Local i,j := 0
Local lInclui
Local aCpoSIX := {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

//Criação do índice
//          "INDICE" ,"ORDEM" ,"CHAVE"                                            ,"DESCRICAO"           ,"DESCSPA"             ,"DESCENG"             ,"PROPRI" ,"F3" ,"NICKNAME" ,"SHOWPESQ" 
Aadd(aSIX,{ "EIX"    ,"1"     ,"EIX_FILIAL+EIX_HAWB+EIX_TIPONF+EIX_DOC+EIX_SERIE" ,"Proc+tipo+num+serie" ,"Proc+tipo+num+serie" ,"Proc+tipo+num+serie" ,"S"      ,""   ,""         ,"S"        })              

oProcess:SetRegua2(Len(aSIX)+1)
oProcess:IncRegua2("Atualizando os índices")
             
DbSelectArea("SIX")
SIX->(DbSetOrder(1))

   For i:= 1 To Len(aSIX)                 	
      If !DbSeek(aSIX[i,1]+aSIX[i,2])
         If !(aSIX[i,1]$cAlias)
            lInclui	:= .T.
            cAlias  += aSIX[i,1]    
            If aScan(aArqUpd,aSIX[i,1]) == 0 
               aAdd(aArqUpd,aSIX[i,1])       
            EndIf
         EndIf
         RecLock("SIX",.T.)
		 For j:=1 To Len(aSIX[i])
            If FieldPos(aCpoSIX[j])>0 .And. aSIX[i,j] != Nil
               FieldPut(FieldPos(aCpoSIX[j]),aSIX[i,j])
            EndIf
         Next j
         dbCommit()
         MsUnLock()
      EndIf   
   Next i

   If lInclui
      cTexto += 'Foram incluídos índices para as seguintes tabelas: ' + cAlias + CHR(13) + CHR(10) 
   Else
      cTexto += 'Tabela EIX atualizada' + CHR(13) + CHR(10)  
   EndIf 
   
Return cTexto


/*
Funcao      : AtuSX2 (oProcess)
Parametros  : oProcess
Retorno     : cTexto
Objetivos   : Função de processamento da gravação do SX2 - Tabelas
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 17/11/08
Revisao     :
Obs.        :
*/

Static Function AtuSX2(oProcess)
Local cTexto:=""
Local lInclui,aSX2:={} //nInc, nCont,
Local aCpoSX2 := {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA","X2_MODO","X2_DELET","X2_TTS","X2_UNICO","X2_PYME","X2_MODULO","X2_DISPLAY"}
Local j,i    
Local cAlias := ""                

//Dados da Tabela
//          "X2_CHAVE" ,"X2_PATH" ,"X2_ARQUIVO"             ,"X2_NOME"                    ,"X2_NOMESPA"                 ,"X2_NOMEENG"                 ,"X2_ROTINA" ,"X2_MODO" ,"X2_DELET" ,"X2_TTS" ,"X2_UNICO","X2_PYME" ,"X2_MODULO", "X2_DISPLAY"
Aadd(aSX2,{ "EIX"      ,"\DATA\"  ,"EIX"+SM0->M0_CODIGO+"0" ,"Notas rejeitadas pela SEFAZ","Notas rejeitadas pela SEFAZ","Notas rejeitadas pela SEFAZ",""          ,"C"       ,0          ,""       ,""        ,"S"       ,17         ,""           })

oProcess:SetRegua2(Len(aSX2)+1)
oProcess:IncRegua2("Atualizando as tabelas")

DbSelectArea("SX2")
   For i:= 1 To Len(aSX2)
       If !Empty(aSX2[i][1])
		  lInclui := !SX2->(DbSeek(aSX2[i,1]))
		             lSX2	:= .T.
			         If !(aSX2[i,1]$cAlias)
        		    	cAlias += aSX2[i,1]
        		    	If aScan(aArqUpd,aSX2[i,1]) == 0 
           		    	   aAdd(aArqUpd,aSX2[i,1])
           		    	EndIf   
			         EndIf
			 RecLock("SX2",lInclui)
			 For j:=1 To Len(aSX2[i])
				 If FieldPos(aCpoSX2[j])>0 .And. aSX2[i,j] != Nil
					FieldPut(FieldPos(aCpoSX2[j]),aSX2[i,j])
				 EndIf
			 Next j
			 dbCommit()
			 MsUnLock()
	   EndIf
   Next i

   If lSX2
      cTexto += 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+CHR(13)+CHR(10)
   EndIf

Return cTexto

/*
Funcao      : AtuSX3 (oProcess)
Parametros  : oProcess
Retorno     : cTexto
Objetivos   : Função de processamento da gravação do Sx3 - Campos
Autor       : Thiago Rinaldi Pinto	
Data/Hora   : 13/03/2007
Revisao     :
Obs.        :
*/

Static Function AtuSX3(oProcess)
Local cTexto := ''    
Local aCampos := {"EC2_NF_COM","EI3_NF_COM","EI1_DOC","EI2_DOC","WD_NF_COMP","WW_NF_COMP","WN_DOC","ED8_NF",;
                  "ED9_NF","EE9_NF","EEZ_NF","EEZ_A_NF","EET_NUMTIT","W6_NF_SEG","W6_NF_COMP","W6_NUMDUP",;
                  "W6_NUMDUPF","W6_NUMDUPS","WB_NUMDUP","WD_CTRFIN1","WD_CTRFIN2","WD_CTRFIN3","W9_NUM",;
                  "EI2_NOTA","W6_FAT_DES"}//FSY - 09/09/2013 - Adicionado campo W6_FAT_DES para alterar o tamanho para 9.
Local nTamanho                                        
Local cCampo := ""
Local nI, i, cFilReserv, cFilUsado, aHelp:={}, nPos

Local aSx3 := {{"SW8","58","W8_SEQ_ADI","C",3,0,"Seq Adicao","Seq Adicao","Seq Adicao","Seq Adicao","Seq Adicao","Seq Adicao","999","","€€€€€€€€€€€€€€€","","",0,"þÀ","","","","N","A","R"," ","","","","","","","","","","N","","","N","N","N"},;
               {"SW8","59","W8_GRUPORT","C",3,0,"Grp RegTri","Grp RegTri","Grp RegTri","Grp RegTri","Grp RegTri","Grp RegTri","999","","€€€€€€€€€€€€€€€","","",0,"þÀ","","","","N","A","R"," ","","","","","","","","","","N","","","N","N","N"},;
               {"SWN","76","WN_SEQ_ADI","C",3,0,"Seq Adicao","Seq Adicao","Seq Adicao","Seq Adicao","Seq Adicao","Seq Adicao","999","","€€€€€€€€€€€€€€€","","",0,"þÀ","","","","N","A","R"," ","","","","","","","","","","N","","","N","N","N"}}

//AWR - 05/11/2008 ========================
AADD(aSx3,{"SWN","77","WN_PREDICM","N",06,2,"% Re Ba ICMS","% Re Ba ICMS","% Re Ba ICMS","% Redução Base ICMS"      ,"% Redução Base ICMS"      ,"% Redução Base ICMS"      ,"@E 999.99"            ,"","€€€€€€€€€€€€€€€","","",0,"þÀ","","","","N","A","R"," ","","","","","","","","","","N","","","N","N","N"})
AADD(aSx3,{"SWN","78","WN_DESCONI","N",15,2,"Vlr Desconto","Vlr Desconto","Vlr Desconto","Valor Desconto"           ,"Valor Desconto"           ,"Valor Desconto"           ,"@E 999,999,999,999.99","","€€€€€€€€€€€€€€€","","",0,"þÀ","","","","N","A","R"," ","","","","","","","","","","N","","","N","N","N"})
AADD(aSx3,{"SWN","79","WN_VLRIOF" ,"N",15,2,"Valor IOF"   ,"Valor IOF"   ,"Valor IOF"   ,"Valor  IOF"               ,"Valor  IOF"               ,"Valor  IOF"               ,"@E 999,999,999,999.99","","€€€€€€€€€€€€€€€","","",0,"þÀ","","","","N","A","R"," ","","","","","","","","","","N","","","N","N","N"})
AADD(aSx3,{"SWN","80","WN_DESPADU","N",15,2,"Vl Desp Adua","Vl Desp Adua","Vl Desp Adua","Valor Despesas Aduaneiras","Valor Despesas Aduaneiras","Valor Despesas Aduaneiras","@E 999,999,999,999.99","","€€€€€€€€€€€€€€€","","",0,"þÀ","","","","N","A","R"," ","","","","","","","","","","N","","","N","N","N"})
AADD(aSx3,{"SWN","81","WN_ALUIPI" ,"N",15,4,"Aliq esp IPI","Aliq esp IPI","Aliq esp IPI","Alíquota específica IPI"  ,"Alíquota específica IPI"  ,"Alíquota específica IPI"  ,"@E 9,999,999,999.9999","","€€€€€€€€€€€€€€€","","",0,"þÀ","","","","N","A","R"," ","","","","","","","","","","N","","","N","N","N"})
AADD(aSx3,{"SWN","82","WN_QTUIPI" ,"N",11,4,"Qtde esp IPI","Qtde esp IPI","Qtde esp IPI","Qtde específica IPI"      ,"Qtde específica IPI"      ,"Qtde específica IPI"      ,"@E 999,999.9999"      ,"","€€€€€€€€€€€€€€€","","",0,"þÀ","","","","N","A","R"," ","","","","","","","","","","N","","","N","N","N"})
AADD(aSx3,{"SWN","83","WN_QTUPIS" ,"N",11,4,"Qtde esp PIS","Qtde esp PIS","Qtde esp PIS","Qtde específica PIS"      ,"Qtde específica PIS"      ,"Qtde específica PIS"      ,"@E 999,999.9999"      ,"","€€€€€€€€€€€€€€€","","",0,"þÀ","","","","N","A","R"," ","","","","","","","","","","N","","","N","N","N"})
AADD(aSx3,{"SWN","84","WN_QTUCOF" ,"N",11,4,"Qtde esp COF","Qtde esp COF","Qtde esp COF","Qtde específica COFINS"   ,"Qtde específica COFINS"   ,"Qtde específica COFINS"   ,"@E 999,999.9999"      ,"","€€€€€€€€€€€€€€€","","",0,"þÀ","","","","N","A","R"," ","","","","","","","","","","N","","","N","N","N"})
//WFS 17/11/2008
AADD(aSx3,{"SWN","85","WN_INTDESP","C", 1,0,"Integ. Desp.","Integ. Desp.","Integ. Desp.","NF integ.pelo despachant?","NF integ.pelo despachant?","NF integ.pelo despachant?",""                     ,"","€€€€€€€€€€€€€€€","","",0,"þÀ","","","","N","A","R"," ","","","","","","","","","","N","","","N","N","N"})
AADD(aHelp,{"WN_INTDESP" ,{"Para indicar se a nota fiscal foi inte-",;
                          "grada pelo despachante."}})

SX3->(DBSETORDER(2))                                    
DbSelectArea("SX3")

SX3->(DBSEEK(AVKEY("W6_LOCAL","X6_VAR")))
cUsado :=SX3->X3_USADO
cRESERV:=SX3->X3_RESERV
IF SX3->(DBSEEK("W6_LOCALN"))
   SX3->(RecLock("SX3",.F.))
   SX3->X3_PICTURE := "@!"
   SX3->X3_VISUAL  := "A"
   SX3->X3_CONTEXT := "R"
   SX3->X3_RELACAO := 'IF(!EMPTY(M->W6_LOCAL),E_Field("W6_LOCAL","Y9_DESCR",,,2),IF(Inclui,"",SW6->W6_LOCALN))'
   SX3->X3_INIBRW  := ""
   SX3->(MsUnLock())
   If aScan(aArqUpd, SX3->X3_ARQUIVO) == 0
      aAdd(aArqUpd, SX3->X3_ARQUIVO)
   EndIf
   cTexto += 'Campo Atualizado com sucesso: W6_LOCALN'+ chr(10)+ chr(13)
ELSE
   cTexto += 'Atencao: campo W6_LOCALN nao foi encontrado na base.'+chr(13)+CHR(10)
ENDIF               

AADD(aSx3,{"SW6","13","W6_UFDESEM","C",02,0,"UF Desembara","UF Desembara","UF Desembara",;
           "UF do Desembaraco","UF do Desembaraco","UF do Desembaraco","@!",;
           'Vazio() .OR. ExistCpo("SX5","12"+M->W6_UFDESEM)',cUsado,"","12",0,cRESERV,;
           "","","","N","A","R","","","","","","","","","","1","N","","","N","N","N"})

//AWR - 05/11/2008 ========================

//WFS 17/11/2008 - Inclusão da tabela EIX ---
//Filial
If SX3->(MsSeek("EIC_FILIAL"))
   For nI := 1 To SX3->(FCount())
     If "X3_RESERV" $ SX3->(FieldName(nI))
	     cFilReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
	 EndIf
	 If "X3_USADO"  $ SX3->(FieldName(nI))
	    cFilUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
	 EndIf
   Next
EndIf

aCpoSx3:={         "X3_ARQUIVO" ,"X3_ORDEM" ,"X3_CAMPO"  ,"X3_TIPO" ,"X3_TAMANHO" ,"X3_DECIMAL" ,"X3_TITULO"    ,"X3_TITSPA"    ,"X3_TITENG"    ,"X3_DESCRIC"               ,"X3_DESCSPA"               ,"X3_DESCENG"               ,"X3_PICTURE" ,"X3_VALID" ,"X3_USADO"       ,"X3_RELACAO" ,"X3_F3" ,"X3_NIVEL" ,"X3_RESERV" ,"X3_CHECK" ,"X3_TRIGGER" ,"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA" ,"X3_CBOXENG" ,"X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"}
AADD(aSx3,{"EIX"        ,"01"       ,"EIX_FILIAL","C"       , 2           ,0            ,"Filial"       ,"Filial"       ,"Filial"       ,"Filial do sistema"        ,"Filial do sistema"        ,"Filial do sistema"        ,"@!"         ,""         ,cFilUsado        ,""           ,""      ,0          ,cFilReserv  ,""         ,""           ,""          ,"N"         ,"A"         ,"R"         ," "         ,""          ,""        ,""           ,""           ,""           ,""        ,""          ,""          ,""          ,""       })
AADD(aSx3,{"EIX"        ,"02"       ,"EIX_HAWB"  ,"C"       ,17           ,0            ,"Processo"     ,"Processo"     ,"Processo"     ,"Processo"                 ,"Processo"                 ,"Processo"                 ,"@!"         ,""         ,cUsado           ,""           ,""      ,0          ,cReserv     ,""         ,""           ,""          ,"N"         ,"A"         ,"R"         ," "         ,""          ,""        ,""           ,""           ,""           ,""        ,""          ,""          ,""          ,""       })
AADD(aSx3,{"EIX"        ,"03"       ,"EIX_TIPONF","C"       , 1           ,0            ,"Tipo de NF"   ,"Tipo de NF"   ,"Tipo de NF"   ,"Tipo de NF"               ,"Tipo de NF"               ,"Tipo de NF"               ,"@!"         ,""         ,cUsado           ,""           ,""      ,0          ,cReserv     ,""         ,""           ,""          ,"N"         ,"A"         ,"R"         ," "         ,""          ,""        ,""           ,""           ,""           ,""        ,""          ,""          ,""          ,""       })
AADD(aSx3,{"EIX"        ,"04"       ,"EIX_DOC"   ,"C"       , 9           ,0            ,"Número NFE"   ,"Número NFE"   ,"Número NFE"   ,"Número NFE"               ,"Número NFE"               ,"Número NFE"               ,"@!"         ,""         ,cUsado           ,""           ,""      ,0          ,cReserv     ,""         ,""           ,""          ,"N"         ,"A"         ,"R"         ," "         ,""          ,""        ,""           ,""           ,""           ,""        ,""          ,""          ,""          ,""       })
AADD(aSx3,{"EIX"        ,"05"       ,"EIX_SERIE" ,"C"       , 3           ,0            ,"Série NFE"    ,"Série NFE"    ,"Série NFE"    ,"Série NFE"                ,"Série NFE"                ,"Série NFE"                ,"@!"         ,""         ,cUsado           ,""           ,""      ,0          ,cReserv     ,""         ,""           ,""          ,"N"         ,"A"         ,"R"         ," "         ,""          ,""        ,""           ,""           ,""           ,""        ,""          ,""          ,""          ,""       })
AADD(aSx3,{"EIX"        ,"06"       ,"EIX_FORN"  ,"C"       , 6           ,0            ,"Fornecedor"   ,"Fornecedor"   ,"Fornecedor"   ,"Fornecedor"               ,"Fornecedor"               ,"Fornecedor"               ,"@!"         ,""         ,cUsado           ,""           ,""      ,0          ,cReserv     ,""         ,""           ,""          ,"N"         ,"A"         ,"R"         ," "         ,""          ,""        ,""           ,""           ,""           ,""        ,""          ,""          ,""          ,""       })
AADD(aSx3,{"EIX"        ,"07"       ,"EIX_LOJA"  ,"C"       , 2           ,0            ,"Loja"         ,"Loja"         ,"Loja"         ,"Loja"                     ,"Loja"                     ,"Loja"                     ,"@!"         ,""         ,cUsado           ,""           ,""      ,0          ,cReserv     ,""         ,""           ,""          ,"N"         ,"A"         ,"R"         ," "         ,""          ,""        ,""           ,""           ,""           ,""        ,""          ,""          ,""          ,""       })
AADD(aSx3,{"EIX"        ,"08"       ,"EIX_EMISSA","D"       , 8           ,0            ,"Dt. Emissão"  ,"Dt. Emissão"  ,"Dt. Emissão"  ,"Dt. Emissão"              ,"Dt. Emissão"              ,"Dt. Emissão"              ,"@D"         ,""         ,cUsado           ,""           ,""      ,0          ,cReserv     ,""         ,""           ,""          ,"N"         ,"A"         ,"R"         ," "         ,""          ,""        ,""           ,""           ,""           ,""        ,""          ,""          ,""          ,""       })
//WFS ---

   IF SX3->(DBSEEK("F1_DOC"))
      nTamanho := SX3->X3_TAMANHO   
      IF SX6->(DbSeek(xFilial()+AVKEY("MV_EASY","X6_VAR"))) .AND. UPPER(SX6->X6_CONTEUD) <> "S"
         nTamanho := 9
         AADD(aCampos, "F1_DOC")
      ENDIF
      
      For nI := 1 to Len(aCampos)
         If SX3->(dbSeek(AVKEY(aCampos[nI],"X3_CAMPO")))
            dbSelectArea(SX3->X3_ARQUIVO)
            cCampo := Alltrim(SX3->X3_ARQUIVO)+ "->" +aCampos[nI]
            If SX3->X3_TAMANHO <> nTamanho .or. Len(&cCampo) <> nTamanho
               RecLock("SX3",.F.) 
               SX3->X3_TAMANHO := nTamanho
               MsUnLock("SX3")          
               If aScan(aArqUpd,Alltrim(SX3->X3_ARQUIVO)) == 0
                  Aadd(aArqUpd,Alltrim(SX3->X3_ARQUIVO))   
               EndIf   
               
               cTexto += 'Tamanho do campo '+aCampos[nI]+' corrigido na base !!!'+chr(13)+CHR(10)
            Else
               //Força a atualização do campo na base de dados
               If aScan(aArqUpd,Alltrim(SX3->X3_ARQUIVO)) == 0
                  aAdd(aArqUpd,Alltrim(SX3->X3_ARQUIVO))
               EndIf
               cTexto += 'Campo '+aCampos[nI]+' com tamanho correto na base !!!'+chr(13)+CHR(10)
            EndIF
         Else
            cTexto += 'Atenção: campo '+aCampos[nI]+' não foi encontrado na base !!!'+chr(13)+CHR(10)
         EndIf
      Next      
   ELSE
      cTexto += 'Atenção: campo F1_DOC não foi encontrado na base !!!'+chr(13)+CHR(10)
   ENDIF               
   
   If SX3->(dbSeek("F1_SERIE"))
      nTamanho += SX3->X3_TAMANHO
      If SX3->(dbSeek("F1_CTR_NFC"))
         dbSelectArea("EF1")
         cCampo := Alltrim(SX3->X3_ARQUIVO)+ "->" +"F1_CTR_NFC"
         If SX3->X3_TAMANHO <> nTamanho .or. Len(&cCampo) <> nTamanho
            RECLOCK("SX3",.F.)
               SX3->X3_TAMANHO := nTamanho     
            MSUNLOCK("SX3")   
            cTexto += 'Campo F1_CTR_NFC com tamanho atualizado na base !!!'+chr(13)+CHR(10)
            If aScan(aArqUpd,Alltrim(SX3->X3_ARQUIVO)) == 0
               aAdd(aArqUpd,Alltrim(SX3->X3_ARQUIVO))
            EndIf
         Else
            //Força a atualização do banco de dados
            If aScan(aArqUpd,Alltrim(SX3->X3_ARQUIVO)) == 0
               aAdd(aArqUpd,Alltrim(SX3->X3_ARQUIVO))
            EndIf
            cTexto += "Campo F1_CTR_NFC com tamanho correto na base !!!"+chr(13)+CHR(10)
         EndIf   
      Else
         cTexto += 'Atenção: campo F1_CTR_NFC não foi encontrado na base !!!'+chr(13)+CHR(10)
      EndIf
   Else
      cTexto += 'Atenção: campo F1_SERIE não foi encontrado na base !!!'+chr(13)+CHR(10)
   EndIf
  
   oProcess:SetRegua2(Len(aSX3)+1)
   oProcess:IncRegua2("Atualizando os campos")  
   
   For i:= 1 to len(aSX3)
      lInclui:= !SX3->( DBSeek(aSx3[i][3] ) ) 
      RecLock("SX3",lInclui)
      For nI:=1 to Len(aCpoSx3)
         If  nI <= len(aSx3[i])
            SX3->( FieldPut(nI,aSx3[i][nI]) )                
         Else
            SX3->&aCpoSx3[i] := aSx3[i]
            Exit
         EndIf         
      Next
      If aScan(aArqUpd,Alltrim(SX3->X3_ARQUIVO)) == 0
         aAdd(aArqUpd,Alltrim(SX3->X3_ARQUIVO))
      EndIf
      SX3->( MSUnLock() )      
      If lInclui
         cTexto += 'Campo Incluido com sucesso: '+aSx3[i][3]+ chr(10)+ chr(13)
      Else
         cTexto += 'Campo Atualizado com sucesso: '+aSx3[i][3]+ chr(10)+ chr(13)
      EndIf
      nPos := aScan(aHelp,{|e| e[1] == aSX3[i,3]})
      If nPos > 0
         PutHelp("P" + aHelp[nPos][1],aHelp[nPos][2],aHelp[nPos][2],aHelp[nPos][2],.T.)
      EndIf
   Next

Return cTexto

/*
Funcao      : MyOpenSM0Ex
Parametros  : Nenhum
Retorno     : lOpen
Objetivos   : Efetua a abertura do SM0 exclusivo
Autor       : Julio de Paula Paz
Data/Hora   : 04/07/2006 - 16:05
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
Funcao      : AtuSX6 (oProcess)
Parametros  : oProcess
Retorno     : cTexto
Objetivos   : Função de processamento da gravação do SX6 - Parâmetros
Autor       : Wilsimar Fabrício da Silva	
Data/Hora   : 17/11/2008
Revisao     :
Obs.        :
*/

Static Function AtuSX6(oProcess)
Local cTexto := ''    
Local lInclui,aSX6:= {} //nInc, nCont,
Local aCpoSX6 := {"X6_FILIAL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1","X6_DESC2",;
                  "X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}
Local i,j
Local cAlias := ''

//AWR - 05/11/2008 ========================

IF !SX6->(DbSeek(xFilial()+AVKEY("MV_GRCPNFE","X6_VAR")))
   SX6->(RecLock("SX6",.T.))
   SX6->X6_FIL     := "  "
   SX6->X6_VAR     := "MV_GRCPNFE"
   SX6->X6_CONTEUD := "T"
   SX6->X6_CONTSPA := "T"
   SX6->X6_CONTENG := "T"
   SX6->X6_PROPRI  := "S"
   SX6->X6_PYME    := "N"
   cTexto += "MV_GRCPNFE adicionado com sucesso." + chr(10)+ chr(13)
ELSE
   SX6->(RecLock("SX6",.F.))
   cTexto += "MV_GRCPNFE atualizado com sucesso." + chr(10)+ chr(13)
EndIf
SX6->X6_TIPO    := "L"
SX6->X6_DESCRIC := "Indica se integracao vai gravar (T) ou nao (F) os campos novos da NFE"
SX6->X6_DESC1   := "campos novos da NFE"
SX6->X6_DSCSPA  := "Indica se integracao vai gravar (T) ou nao (F) os campos novos da NFE"
SX6->X6_DSCSPA1 := "campos novos da NFE"
SX6->X6_DSCENG  := "Indica se integracao vai gravar (T) ou nao (F) os campos novos da NFE"
SX6->X6_DSCENG1 := "campos novos da NFE"
SX6->(MsUnLock())               

//AWR - 05/11/2008 ========================

// WFS 17/11/2008 ---
// Parâmetro MV_NFEDESP
//         "X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                        ,"X6_DSCSPA"                                       ,"X6_DSCENG"                                        ,"X6_DESC1"                                        ,"X6_DSCSPA1"                                      ,"X6_DSCENG1"                                      ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME"
Aadd(aSX6,{ "  "       ,"MV_NFEDESP" ,"L"       ,"Indica se o numero da nota fiscal vinda do despa-","Indica se o numero da nota fiscal vinda do despa-","Indica se o numero da nota fiscal vinda do despa-","chante e real (T) ou nao (F)"                    ,"chante e real (T) ou nao (F)"                    ,"chante e real (T) ou nao (F)"                    ,""          ,""           ,""           ,"F"          ,"F"          ,"F"          ,"S"         ,"N"      })
// Parâmetro MV_SER_NFE
//         "X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                        ,"X6_DSCSPA"                                       ,"X6_DSCENG"                                        ,"X6_DESC1"                                        ,"X6_DSCSPA1"                                      ,"X6_DSCENG1"                                      ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME"
Aadd(aSX6,{ "  "       ,"MV_SER_NFE" ,"C"       ,"Indica a série a ser utilizada para a NF-e"        ,"Indica a serie a ser utilizada para a NF-e"      ,"Indica a serie a ser utilizada para a NF-e"       ,""                                                ,""                                                ,""                                                ,""          ,""           ,""           ,""           ,""           ,""           ,"S"         ,"N"      })
// Parâmetro MV_REAPNNF
//         "X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO" ,"X6_DESCRIC"                                        ,"X6_DSCSPA"                                       ,"X6_DSCENG"                                        ,"X6_DESC1"                                        ,"X6_DSCSPA1"                                      ,"X6_DSCENG1"                                      ,"X6_DESC2"  ,"X6_DSCSPA2" ,"X6_DSCENG2" ,"X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" ,"X6_PYME"
Aadd(aSX6,{ "  "       ,"MV_REAPNNF" ,"L"       ,"Indica se sera reaproveitado o número de NF es-"   ,"Indica se sera reaproveitado o número de NF es-" ,"Indica se sera reaproveitado o número de NF es-"  ,"tornada (T), indicando que foram rejeitadas pela","tornada (T), indicando que foram rejeitadas pela","tornada (T), indicando que foram rejeitadas pela","Sefaz."    ,"Sefaz."     ,"Sefaz."     ,"F"          ,"F"          ,"F"          ,"S"         ,"N"      })

oProcess:SetRegua2(Len(aSX6)+1)
oProcess:IncRegua2("Atualizando os parâmetros")

DbSelectArea("SX6")
SX6->(DbSetOrder(1))
   For i:= 1 To Len(aSX6)
       If !Empty(aSX6[i][2])
	      If !DbSeek(aSX6[i,1]+aSX6[i,2])
		  	lInclui	:= .T.
			If !(aSX6[i,2]$cAlias)
				cAlias += aSX6[i,2]+"/"
			EndIf
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aCpoSX6[j])))
					FieldPut(FieldPos(aCpoSX6[j]),aSX6[i,j])
				EndIf
			Next j
            dbCommit()
        	MsUnLock()
			IncProc("Atualizando Parametros...")
		 EndIf
	  EndIf
   Next i

   If lInclui
      cTexto := 'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '+cAlias+CHR(13)+CHR(10)
   Else
      cTexto := 'Parâmetros atualizados'+CHR(13)+CHR(10)   
   EndIf


// WFS ---
Return cTexto

/*
Funcao      : AtuSX7(oProcess)
Parametros  : oProcess
Retorno     : cTexto
Objetivos   : Função de processamento da gravação do SX7 - Gatilhos
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 17/11/2008
Revisao     :
Obs.        :
*/

Static Function AtuSX7(oProcess)
Local cTexto := ''    

oProcess:SetRegua2(1)
oProcess:IncRegua2("Atualizando os gatilhos")

//AWR - 05/11/2008 ========================

IF !SX7->(DbSeek(AVKEY("W6_LOCAL","X7_CAMPO")+AVKEY("002","X7_SEQUENC")))
   SX7->(RecLock("SX7",.T.))
   SX7->X7_CAMPO   :="W6_LOCAL"
   SX7->X7_SEQUENC :="002"
   cTexto += "Gatilho (W6_LOCAL+002) adicionado com sucesso." + chr(10)+ chr(13)
ELSE
   SX7->(RecLock("SX7",.F.))
   cTexto += "Gatilho (W6_LOCAL+002) atualizado com sucesso." + chr(10)+ chr(13)
ENDIF
SX7->X7_REGRA   :='E_Field("W6_LOCAL","Y9_ESTADO","G",,2)'
SX7->X7_CDOMIN  :="W6_UFDESEM"
SX7->X7_TIPO    :="P"
SX7->X7_SEEK    :="N"
//SX7->X7_ALIAS   :=""
//SX7->X7_ORDEM   :=""
//SX7->X7_CHAVE   :=""
//SX7->X7_CONDIC  :=""
SX7->X7_PROPRI  :="S"
SX7->(MsUnLock())    

//AWR - 05/11/2008 ========================

Return cTexto
