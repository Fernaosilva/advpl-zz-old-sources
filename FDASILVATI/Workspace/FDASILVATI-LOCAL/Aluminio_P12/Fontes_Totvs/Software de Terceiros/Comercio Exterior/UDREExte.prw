#INCLUDE "Protheus.ch"
#INCLUDE "average.ch"
#include "EEC.CH"
#include "EECRDM.CH"

#define FO_READWRITE  2 
#define FO_EXCLUSIVE 16    // Exclusive use (other processes have no access)

/*
Funcao      : Update
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Criacao de Uma Nova Tabela
Autor       : Igor de Araújo Chiba 
Data/Hora   : 07/01/2008
Revisao     :
Obs.        :
*/
*======================*
User Function UDREExte()
*======================*
cArqEmp := "SigaMat.Emp"
__cInterNet := Nil

Private cMessage
Private aArqUpd:={}
Private aREOPEN:={}
Private oMainWnd      
Private aHelp  :={}
Private aDicio :={} 
Private aCampos:={}
Private aSx7   :={}
Private aSx6   :={}
Private aSx2   :={}
Private aSx3   :={}
Private aSx5   :={}
Private aSix   :={}
Private aSxb   :={}

                                                                 
Begin Sequence
   Set Dele On

   lHistorico	:= MsgYesNo("Deseja efetuar a atualizacao do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !", "Atenção")
   lEmpenho		:= .F.
   lAtuMnu		:= .F.

   Define Window oMainWnd From 0,0 To 01,30 Title "Atualização do Dicionário"

   Activate Window oMainWnd ;
       On Init If(lHistorico,(Processa({|lEnd| EICProc(@lEnd)},"Processando","Aguarde , processando preparação dos arquivos",.F.) , Final("Atualização efetuada!")),oMainWnd:End())

End Sequence

Return

/*
Funcao      : EICProc
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Função de processamento da gravação dos arquivos.
Autor       : Pedro Baroni
Data/Hora   : 11/06/2007
Revisao     :
Obs.        :
*/

*=========================================*
Static Function EICProc(lEnd)
*=========================================*
Local cTexto    := ''
Local cFile     := ""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        := 0
Local aRecnoSM0 := {}     
Local lOpen     := .F. 
Local nCont     := 1
Local nQntProc  := 0
                 
Private aDados := {}

Begin Sequence
   ProcRegua(1)
   IncProc("Verificando integridade dos dicionários....")
   If ( lOpen := MyOpenSm0Ex() )

      dbSelectArea("SM0")
	  dbGotop()
	  While !Eof() 
  	     If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
		    If !SM0->(DELETED())
			   Aadd(aRecnoSM0,{Recno(),M0_CODIGO})
		    EndIf
		 EndIf			
		 dbSkip()
	  EndD	
		
	  If lOpen
	     For nI := 1 To Len(aRecnoSM0)
		     SM0->(dbGoto(aRecnoSM0[nI,1]))
			 RpcSetType(2) 
			 RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)  //Abre ambiente em rotinas automáticas
			 nModulo := 17 //SIGAEIC
			 lMsFinalAuto := .F.
			 cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			 cTexto += "Empresa.: "+SM0->M0_CODIGO+" - "+SM0->M0_NOME+CHR(13)+CHR(10)
			 cTexto += "Filial..: "+SM0->M0_CODFIL+" - "+SM0->M0_FILIAL+CHR(13)+CHR(10)
			 
			 //DRL - 29/01/09, Para a regua do Processa Funcionar.
			 __cInterNet := Nil
			 
			 nQntProc := len(aDicio)+len(aSx6)+len(aCampos)+len(aSX7)+Len(aArqUpd) + Len(aSxB) + Len(aSix) + ;
			 Len(aSxb)+Len(aArqUpd)+1
             ProcRegua(nQntProc)
       		 // Atualiza o dicionario de dados.³

			 IncProc("Analisando Dicionario de Dados...")
			 INICIA(SM0->M0_CODIGO) //carregando o vetor aDicio

             For nCont :=1 to len(aSx2)
                 IncProc("Atualizando SX2...")
                 cTexto += EICAtuSXX("SX2",1,aSx2[nCont],"A Tabela",aSx2[nCont][1])//atualizando SX2
             Next

             For nCont :=1 to len(aSix)
                 IncProc("Atualizando SIX...")
                 cTexto += EICAtuSXX("SIX",1,aSix[nCont],"O Indice",aSix[nCont][1]+aSix[nCont][2])//atualizando SIX
             Next
             
             //JVR - 28/04/10 - tratamento para atualizaçao do campo ED9_SEQSIS
             AtuCpoED9("SAVE")              

             For nCont :=1 to len(aSx3)
                 IncProc("Atualizando SX3...")
                 cTexto += EICAtuSXX("SX3",2,aSx3[nCont],"O Campo" , AVKEY(aSx3[nCont][3],"X3_CAMPO") )//atualizando sx3
             Next
             FOR nCont :=1 to len(aCampos) 
  			     IncProc("Atualizando tamanho...")
  			     cAlt := Altera("SX3",aCampos[nCont,1],aCampos[nCont,2],aCampos[nCont,3])
  			     If !(cAlt $ cTexto)
                    cTexto += cAlt
                 EndIf
             NEXT
             
             For nCont :=1 to len(aSx5)
                 IncProc("Atualizando SX5...")
                 cTexto += EICAtuSXX("SX5",1,aSx5[nCont],"O Campo" , xFilial("SX5") + aSX5[nCont][2] + aSX5[nCont][3] )//atualizando sx5
             Next

		   	 For nCont :=1 to len(aSX7)
   			     IncProc("Atualizando SX7...")
                 cTexto += EICAtuSXX("SX7",1,aSx7[nCont],"O Gatilho",aSx7[nCont][1],aSx7[nCont][2])  //atualizando SX7
			 Next 

			
		   	 For nCont :=1 to len(aSx6)
   			    IncProc("Atualizando SX6...")
                cTexto += EICAtuSXX("SX6",1,aSx6[nCont],"O Parâmetro",aSx6[nCont][1]+aSx6[nCont][2])//atulizando sx6
		     Next
		     
		     For nCont :=1 to len(aSxb)
   			    IncProc("Atualizando SXB...")
                cTexto += EICAtuSXX("SXB",1,aSxb[nCont],"A Pesquisa",AVKEY(aSxb[nCont][1],'XB_ALIAS')+aSxb[nCont][2]+aSxb[nCont][3]+aSxb[nCont][4])//atulizando SxB
		     Next
		     
		     cTexto += UpdateMenu()
		     
	  //atualizando base de dados		 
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
				 ELSE
                    cTexto += "Tabela atualizada com sucesso: "+aArqUpd[nx] +CHR(13)+CHR(10)
				 EndIf
			 Next nX		
    //fim atualização
             //JVR - 28/04/10 - tratamento para atualizaçao do campo ED9_SEQSIS
             AtuCpoED9("LOAD") 

			 RpcClearEnv()
			 If !( lOpen := MyOpenSm0Ex() )
				Exit 
			 EndIf 
		 Next nI 
		   
		 
		 
		 If lOpen
			
			cTexto := "Log da atualizacao "+CHR(13)+CHR(10)+cTexto
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			
			Define FONT oFont NAME "Mono AS" Size 6,15//5,12   //6,15
			Define MsDialog oDlg Title "Atualizacao concluida." From 3,0 to 340,417 Pixel

			@ 5,5 Get oMemo  Var cTexto MEMO Size 200,145 Of oDlg Pixel
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont

			Define SButton  From 153,175 Type 1 Action oDlg:End() Enable Of oDlg Pixel //Apaga
			Define SButton  From 153,145 Type 13 Action (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			Activate MsDialog oDlg Center	

            nArq:=FCreate("UPDATE.LOG")
            FWRITE(nArq,cTexto)
            FCLOSE(nArq)

		 EndIf 
		
	  EndIf
		
   EndIf 	
End Sequence

Return(.T.)


 /*
Funcao      : INICIA()
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Função que carrega o vetor aDicio
Autor       : Igor Chiba
Data/Hora   : 25/08/08
Revisao     :
Obs.        :
*/

*=========================================*
Static Function INICIA(cEmp)
*=========================================*
LOCAL H
Private cUsado    :="" //ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá W0_COMPRA
Private cNaoUsado :="" //ÇÇÇÇÇÇÇÇÇÇÇÇÇÇÇ W1_FILIAL
Private cReserv   :="" //W9_DESCONT

SX3->(DBSETORDER(2))
IF SX3->(DBSEEK("W9_DESCONT"))
   cReserv :=SX3->X3_RESERV
ENDIF

IF SX3->(DBSEEK("W0_COMPRA"))
   cUsado :=SX3->X3_USADO
ENDIF
IF SX3->(DBSEEK("W1_FILIAL"))
   cNaoUsado :=SX3->X3_USADO
ENDIF



SX2->(DBSETORDER(1))
SX2->(DBSEEK("SW0"))


// SX3
/*
AADD(aSX3,{"ED9","01","ED9_FILIAL" ,"C",02,0,"Filial"      ,"Filial"      ,"Filial"      ,"Filial da Empresa"    ,"Filial da Empresa"       ,"Filial da Empresa"       ,""                       ,""                  ,cNaoUsado,""                              ,""   ,1,cReserv,"","" ,"","N","","R","Ç" ,"",""           ,"","","","EMPTY(M->ED9_AC)"              ,"","","","N","","","S","N","N",""})
AADD(aSX3,{"ED9","02","ED9_EXPORT" ,"C",14,0,"CNPJ Exp."   ,"CNPJ Exp."   ,"CNPJ Exp."   ,"CNPJ Exportador"      ,"CNPJ Exportador"         ,"CNPJ Exportador"         ,"@R 99.999.999/9999-99"  ,"CGC(M->ED9_EXPORT)",cUsado   ,""                              ,""   ,1,cReserv,"","" ,"","S","","R","Ç" ,"",""           ,"","","","nOpc==3 .AND. EMPTY(M->ED9_AC)","","","","N","","","S","N","N",""})
AADD(aSX3,{"ED9","03","ED9_LOJA"   ,"C",02,0,"Loja"        ,"Loja"        ,"Loja"        ,"Loja"	             ,"Loja"	                ,"Loja"	                   ,""                       ,""                  ,cUsado   ,""                              ,""   ,1,cReserv,"","" ,"","S","","R","Ç" ,"",""           ,"","","","EMPTY(M->ED9_AC)"              ,"","","","N","","","S","N","N",""})
AADD(aSX3,{"ED9","04","ED9_RE"     ,"C",12,0,"R.E."        ,"R.E."        ,"R.E."        ,"R.E"                  ,"R.E"                     ,"R.E"                     ,"@R 99/9999999-999"      ,""                  ,cUsado   ,""                              ,""   ,1,cReserv,"","" ,"","S","","R","Ç" ,"",""           ,"","","","nOpc==3 .AND. EMPTY(M->ED9_AC)","","","","N","","","S","N","N",""})
AADD(aSX3,{"ED9","05","ED9_POSICA" ,"C",04,0,"Posicao"     ,"Posicao"     ,"Posicao"     ,"Posicao"              ,"Posicao"                 ,"Posicao"                 ,"@R 99/9999999-999"      ,""                  ,cUsado   ,""                              ,""   ,1,cReserv,"","" ,"","S","","R","Ç" ,"",""           ,"","","","nOpc==3 .AND. EMPTY(M->ED9_AC)","","","","N","","","S","N","N",""})
AADD(aSX3,{"ED9","06","ED9_DTRE"   ,"D",08,0,"Data R.E."   ,"Data R.E."   ,"Data R.E."   ,"Data do R.E."         ,"Data do R.E."            ,"Data do R.E."            ,""                       ,""                  ,cUsado   ,""                              ,""   ,1,cReserv,"","" ,"","S","","R","Ç" ,"",""           ,"","","","EMPTY(M->ED9_AC)"              ,"","","","N","","","N","N","N",""})
AADD(aSX3,{"ED9","07","ED9_DTEMB"  ,"D",08,0,"Dt.Embarq."  ,"Dt.Embarq."  ,"Dt.Embarq."  ,"Data do Embarque"     ,"Data do Embarque"        ,"Data do Embarque"        ,""                       ,""                  ,cUsado   ,""                              ,""   ,1,cReserv,"","" ,"","S","","R","Ç" ,"",""           ,"","","","EMPTY(M->ED9_AC)"              ,"","","","N","","","N","N","N",""})
AADD(aSX3,{"ED9","08","ED9_PROD"   ,"C",15,0,"Prod.Exporta","Prod.Exporta","Prod.Exporta","Produto Exportado"    ,"Produto Exportado"       ,"Produto Exportado"       ,""                       ,"EXISTCPO('SB1')"   ,cUsado   ,""                              ,"SB1",1,cReserv,"","S","","S","","R","Ç" ,"",""           ,"","","","EMPTY(M->ED9_AC)"              ,"","","","N","","","S","N","N",""})
AADD(aSX3,{"ED9","09","ED9_DESC"   ,"C",60,0,"Descri."     ,"Descri."     ,"Descri."     ,"Descricao"            ,"Descricao"               ,"Descricao"               ,"@!"                     ,""                  ,cUsado   ,"E_Field('ED9_PROD','B1_DESC')" ,""   ,1,cReserv,"","" ,"","S","","V","Ç" ,"",""           ,"","","","EMPTY(M->ED9_AC)"              ,"E_Field('ED9_PROD','B1_DESC')","","","N","","","N","N","N",""})
AADD(aSX3,{"ED9","10","ED9_PESO"   ,"N",17,7,"Peso Unit"   ,"Peso Unit"   ,"Peso Unit"   ,"Peso Unitario"        ,"Peso Unitario"           ,"Peso Unitario"           ,"@E 999,999,999.9999999" ,"Positivo()"                   ,cUsado   ,""                   ,""   ,1,cReserv,"","" ,"","S","","R","Ç" ,"",""           ,"","","","EMPTY(M->ED9_AC)"              ,"","","","N","","","N","N","N",""})
AADD(aSX3,{"ED9","11","ED9_QTD"    ,"N",15,5,"Qtd.Venda"   ,"Qtd.Venda"   ,"Qtd.Venda"   ,"Quantidade"           ,"Quantidade"              ,"Quantidade"              ,"@E 999,999,999.99999"   ,"Positivo().AND. U_ValidED9()" ,cUsado   ,""                   ,""   ,1,cReserv,"","" ,"","S","","R","Ç" ,"",""           ,"","","","EMPTY(M->ED9_AC)"              ,"","","","N","","","N","N","N",""})
AADD(aSX3,{"ED9","12","ED9_UM"     ,"C",02,0,"Unid.Med"    ,"Unid.Med"    ,"Unid.Med"    ,"Unidade de venda"     ,"Unidade de venda"        ,"Unidade de venda"        ,""                       ,"EXISTCPO('SAH')"              ,cUsado   ,""                   ,"SAH",1,cReserv,"","" ,"","S","","R","Ç" ,"",""           ,"","","","EMPTY(M->ED9_AC)"              ,"","","","N","","","N","N","N",""})
AADD(aSX3,{"ED9","13","ED9_VL_FOB" ,"N",15,2,"Vl.Fob US$"  ,"Vl.Fob US$"  ,"Vl.Fob US$"  ,"Valor FOB em US$"     ,"Valor FOB em US$"        ,"Valor FOB em US$"        ,"@E 999,999,999,999.99"  ,"Positivo()"        ,cUsado   ,""                              ,""   ,1,cReserv,"","" ,"","S","","R","Ç" ,"",""           ,"","","","EMPTY(M->ED9_AC)"              ,"","","","N","","","N","N","N",""})
AADD(aSX3,{"ED9","14","ED9_TX_MOE" ,"N",15,8,"Taxa Moeda"  ,"Taxa Moeda"  ,"Taxa Moeda"  ,"Taxa Moeda Venda"     ,"Taxa Moeda Venda"        ,"Taxa Moeda Venda"        ,"@E 999,999.99999999"    ,"Positivo()"        ,cUsado   ,""                              ,""   ,1,cReserv,"","" ,"","N","","R","Ç" ,"",""           ,"","","","EMPTY(M->ED9_AC)"              ,"","","","N","","","N","N","N",""})
AADD(aSX3,{"ED9","15","ED9_VALMOE" ,"N",15,2,"Moeda Venda" ,"Moeda Venda" ,"Moeda Venda" ,"Vl.FOB Moeda Venda"   ,"Vl.FOB Moeda Venda"      ,"Vl.FOB Moeda Venda"      ,"@E 999,999,999,999.99"  ,"Positivo()"        ,cUsado   ,""                              ,""   ,1,cReserv,"","" ,"","N","","R","Ç" ,"",""           ,"","","","EMPTY(M->ED9_AC)"              ,"","","","N","","","N","N","N",""})
AADD(aSX3,{"ED9","16","ED9_MOEDA"  ,"C",03,0,"Moeda"       ,"Moeda"       ,"Moeda"       ,"Moeda Venda"          ,"Moeda Venda"             ,"Moeda Venda"             ,""                       ,"EXISTCPO('SYF')"   ,cUsado   ,""                              ,"SYF",1,cReserv,"","" ,"","N","","R","Ç" ,"",""           ,"","","","EMPTY(M->ED9_AC)"              ,"","","","N","","","N","N","N",""})
AADD(aSX3,{"ED9","17","ED9_NF"     ,"C",06,0,"Nota Fisc."  ,"Nota Fisc."  ,"Nota Fisc."  ,"Nota fiscal"          ,"Nota fiscal"             ,"Nota fiscal"             ,""                       ,""                  ,cUsado   ,""                              ,""   ,1,cReserv,"","" ,"","N","","R",""  ,"",""           ,"","","","EMPTY(M->ED9_AC)"              ,"","","","N","","","N","N","N",""})
AADD(aSX3,{"ED9","18","ED9_SERIE"  ,"C",03,0,"Serie"       ,"Serie"       ,"Serie"       ,"Serie"		         ,"Serie"	                ,"Serie"	               ,""                       ,""                  ,cUsado   ,""                              ,""   ,1,cReserv,"","" ,"","N","","R",""  ,"",""           ,"","","","EMPTY(M->ED9_AC)"              ,"","","","N","","","N","N","N",""})
AADD(aSX3,{"ED9","19","ED9_EMISSA" ,"D",08,0,"Dt.Emissao"  ,"Dt.Emissao"  ,"Dt.Emissao"  ,"Dt.Emissao"           ,"Dt.Emissao"              ,"Dt.Emissao"              ,""                       ,""                  ,cUsado   ,""                              ,""   ,1,cReserv,"","" ,"","N","","R",""  ,"",""           ,"","","","EMPTY(M->ED9_AC)"              ,"","","","N","","","N","N","N",""})
AADD(aSX3,{"ED9","20","ED9_AC"     ,"C",13,0,"Ato.Concess" ,"Ato.Concess" ,"Ato.Concess" ,"Ato. COncessorio"     ,"Ato. COncessorio"        ,"Ato. COncessorio"        ,""                       ,"EXISTCPO('ED3',,2)",cUsado   ,""                              ,"ED3",1,cReserv,"","" ,"","N","","R",""  ,"",""           ,"","","",""                              ,"","","","N","","","N","N","N",""})
AADD(aSX3,{"ED9","21","ED9_SEQSIS" ,"C",03,0,"Seq.Siscom." ,"Seq.Siscom." ,"Seq.Siscom." ,"Seq.Siscom."          ,"Seq.Siscom."             ,"Seq.Siscom."             ,""                       ,"U_VALIDED9()"      ,cUsado   ,""                              ,""   ,1,cReserv,"","" ,"","N","","R",""  ,"",""           ,"","","",""                              ,"","","","N","","","N","N","N",""})
AADD(aSX3,{"ED9","22","ED9_QT_AC" ,"N",15,5,"Qtd.AC"      ,"Qtd.AC"      ,"Qtd.AC"      ,"Qtd. no AC"           ,"Qtd. no AC"              ,"Qtd. no AC"              ,"@E 999,999,999.99999"   ,"Positivo()"        ,cUsado   ,""                              ,""   ,1,cReserv,"","" ,"","S","","R",""  ,"",""           ,"","","","EMPTY(M->ED9_AC)"       ,"","","","N","","","N","N","N",""})
AADD(aSX3,{"ED9","23","ED9_VL_AC"  ,"N",15,2,"Vlr.AC"      ,"Vlr.AC"      ,"Vlr.AC"      ,"Valor no AC"          ,"Valor no AC"             ,"Valor no AC"             ,"@E 999,999,999,999.99"  ,"Positivo()"        ,cUsado   ,""                              ,""   ,1,cReserv,"","" ,"","S","","R",""  ,"",""           ,"","","","EMPTY(M->ED9_AC)"       ,"","","","N","","","N","N","N",""})
AADD(aSX3,{"ED9","24","ED9_NCM"    ,"C",10,0,"NCM"         ,"NCM"         ,"NCM"         ,"NCM"                  ,"NCM"                     ,"NCM"                     ,"@R 9999.99.99"          ,"EXISTCPO('SYD')"   ,cUsado   ,""                              ,"SYD",1,cReserv,"","" ,"","S","","R","Ç" ,"",""           ,"","","","EMPTY(M->ED9_AC)"       ,"","","","N","","","N","N","N",""})
*/

AADD(aCampos,{"ED9_DESC"   ,"X3_RELACAO","E_Field('ED9_PROD','B1_DESC')"})
AADD(aCampos,{"ED9_DESC"   ,"X3_INIBRW" ,"E_Field('ED9_PROD','B1_DESC')"}) 

AADD(aCampos,{"ED9_QTD"   ,"X3_VALID" ,"Positivo().AND. RE400ValidED9()"}) 

AADD(aCampos,{"ED9_FILIAL" ,"X3_TAMANHO",02})
AADD(aCampos,{"ED9_EXPORT" ,"X3_TAMANHO",14})
AADD(aCampos,{"ED9_LOJA"   ,"X3_TAMANHO",02})
AADD(aCampos,{"ED9_RE"     ,"X3_TAMANHO",12})
AADD(aCampos,{"ED9_POSICA" ,"X3_TAMANHO",04})
AADD(aCampos,{"ED9_DTRE"   ,"X3_TAMANHO",08})
AADD(aCampos,{"ED9_DTEMB"  ,"X3_TAMANHO",08})

AADD(aCampos,{"ED9_DESC"   ,"X3_TAMANHO",60})
AADD(aCampos,{"ED9_PESO"   ,"X3_TAMANHO",17})
AADD(aCampos,{"ED9_QTD"    ,"X3_TAMANHO",15})
AADD(aCampos,{"ED9_UM"     ,"X3_TAMANHO",02})
AADD(aCampos,{"ED9_VL_FOB" ,"X3_TAMANHO",15})
AADD(aCampos,{"ED9_TX_MOE" ,"X3_TAMANHO",15})
AADD(aCampos,{"ED9_VALMOE" ,"X3_TAMANHO",15})
AADD(aCampos,{"ED9_MOEDA"  ,"X3_TAMANHO",03})
AADD(aCampos,{"ED9_NF"     ,"X3_TAMANHO",06})
AADD(aCampos,{"ED9_SERIE"  ,"X3_TAMANHO",03})
AADD(aCampos,{"ED9_EMISSA" ,"X3_TAMANHO",08})
AADD(aCampos,{"ED9_AC"     ,"X3_TAMANHO",13})
AADD(aCampos,{"ED9_SEQSIS" ,"X3_TAMANHO",03})
AADD(aCampos,{"ED9_QT_AC" ,"X3_TAMANHO",15})
AADD(aCampos,{"ED9_VL_AC"  ,"X3_TAMANHO",15})
AADD(aCampos,{"ED9_NCM"    ,"X3_TAMANHO",10})


AADD(aCampos,{"ED9_FILIAL" ,"X3_DECIMAL",0})
AADD(aCampos,{"ED9_EXPORT" ,"X3_DECIMAL",0})
AADD(aCampos,{"ED9_LOJA"   ,"X3_DECIMAL",0})
AADD(aCampos,{"ED9_RE"     ,"X3_DECIMAL",0})
AADD(aCampos,{"ED9_POSICA" ,"X3_DECIMAL",0})
AADD(aCampos,{"ED9_DTRE"   ,"X3_DECIMAL",0})
AADD(aCampos,{"ED9_DTEMB"  ,"X3_DECIMAL",0})

AADD(aCampos,{"ED9_DESC"   ,"X3_DECIMAL",0})
AADD(aCampos,{"ED9_PESO"   ,"X3_DECIMAL",7})
AADD(aCampos,{"ED9_QTD"    ,"X3_DECIMAL",5})
AADD(aCampos,{"ED9_UM"     ,"X3_DECIMAL",0})
AADD(aCampos,{"ED9_VL_FOB" ,"X3_DECIMAL",2})
AADD(aCampos,{"ED9_TX_MOE" ,"X3_DECIMAL",8})
AADD(aCampos,{"ED9_VALMOE" ,"X3_DECIMAL",2})
AADD(aCampos,{"ED9_MOEDA"  ,"X3_DECIMAL",0})
AADD(aCampos,{"ED9_NF"     ,"X3_DECIMAL",0})
AADD(aCampos,{"ED9_SERIE"  ,"X3_DECIMAL",0})
AADD(aCampos,{"ED9_EMISSA" ,"X3_DECIMAL",0})
AADD(aCampos,{"ED9_AC"     ,"X3_DECIMAL",0})
AADD(aCampos,{"ED9_SEQSIS" ,"X3_DECIMAL",0})
AADD(aCampos,{"ED9_QT_AC" ,"X3_DECIMAL",5})
AADD(aCampos,{"ED9_VL_AC"  ,"X3_DECIMAL",2})
AADD(aCampos,{"ED9_NCM"    ,"X3_DECIMAL",0})


AADD(aCampos,{"ED9_FILIAL" ,"X3_PICTURE",""})
AADD(aCampos,{"ED9_EXPORT" ,"X3_PICTURE","@R 99.999.999/9999-99" })
AADD(aCampos,{"ED9_LOJA"   ,"X3_PICTURE",""})
AADD(aCampos,{"ED9_RE"     ,"X3_PICTURE","@R 99/9999999-999"})
AADD(aCampos,{"ED9_POSICA" ,"X3_PICTURE","9999"})
AADD(aCampos,{"ED9_DTRE"   ,"X3_PICTURE","@D"})
AADD(aCampos,{"ED9_DTEMB"  ,"X3_PICTURE","@D"})
AADD(aCampos,{"ED9_PROD"   ,"X3_PICTURE","@!"})
AADD(aCampos,{"ED9_DESC"   ,"X3_PICTURE","@!" })
AADD(aCampos,{"ED9_PESO"   ,"X3_PICTURE","@E 999,999,999.9999999"})
AADD(aCampos,{"ED9_QTD"    ,"X3_PICTURE","@E 999,999,999.99999"})
AADD(aCampos,{"ED9_UM"     ,"X3_PICTURE","@!"})
AADD(aCampos,{"ED9_VL_FOB" ,"X3_PICTURE","@E 999,999,999,999.99"})
AADD(aCampos,{"ED9_TX_MOE" ,"X3_PICTURE","@E 999,999.99999999"})
AADD(aCampos,{"ED9_VALMOE" ,"X3_PICTURE","@E 999,999,999,999.99" })
AADD(aCampos,{"ED9_MOEDA"  ,"X3_PICTURE","@!" })
AADD(aCampos,{"ED9_NF"     ,"X3_PICTURE","" })
AADD(aCampos,{"ED9_SERIE"  ,"X3_PICTURE","" })
AADD(aCampos,{"ED9_EMISSA" ,"X3_PICTURE","" })
AADD(aCampos,{"ED9_AC"     ,"X3_PICTURE","" })
AADD(aCampos,{"ED9_QT_AC" ,"X3_PICTURE","@E 999,999,999.99999" })
AADD(aCampos,{"ED9_VL_AC"  ,"X3_PICTURE","@E 999,999,999,999.99"})
AADD(aCampos,{"ED9_NCM"    ,"X3_PICTURE","@R 9999.99.99"})        

AADD(aCampos,{"ED9_FILIAL" ,"X3_ORDEM",  "01"  })
AADD(aCampos,{"ED9_EXPORT" ,"X3_ORDEM",  "02"  })
AADD(aCampos,{"ED9_LOJA"   ,"X3_ORDEM",  "03"  })
AADD(aCampos,{"ED9_RE"     ,"X3_ORDEM",  "04"  })
AADD(aCampos,{"ED9_POSICA" ,"X3_ORDEM",  "05"  })
AADD(aCampos,{"ED9_DTRE"   ,"X3_ORDEM",  "06"  })
AADD(aCampos,{"ED9_DTEMB"  ,"X3_ORDEM",  "07"  })
AADD(aCampos,{"ED9_PROD"   ,"X3_ORDEM",  "08"  })
AADD(aCampos,{"ED9_DESC"   ,"X3_ORDEM",  "09"  })
AADD(aCampos,{"ED9_PESO"   ,"X3_ORDEM",  "10"  })
AADD(aCampos,{"ED9_QTD"    ,"X3_ORDEM",  "11"  })
AADD(aCampos,{"ED9_UM"     ,"X3_ORDEM",  "12"  })
AADD(aCampos,{"ED9_VL_FOB" ,"X3_ORDEM",  "13"  })
AADD(aCampos,{"ED9_MOEDA"  ,"X3_ORDEM",  "14"  })
AADD(aCampos,{"ED9_VALMOE" ,"X3_ORDEM",  "15"  })
AADD(aCampos,{"ED9_TX_MOE" ,"X3_ORDEM",  "16"  })
AADD(aCampos,{"ED9_NF"     ,"X3_ORDEM",  "17"  })
AADD(aCampos,{"ED9_SERIE"  ,"X3_ORDEM",  "18"  })
AADD(aCampos,{"ED9_EMISSA" ,"X3_ORDEM",  "19"  })
AADD(aCampos,{"ED9_AC"     ,"X3_ORDEM",  "20"  })
AADD(aCampos,{"ED9_SEQSIS" ,"X3_ORDEM",  "21"  })
AADD(aCampos,{"ED9_QT_AC" ,"X3_ORDEM",  "22"  })
AADD(aCampos,{"ED9_VL_AC"  ,"X3_ORDEM",  "23"  })
AADD(aCampos,{"ED9_NCM"    ,"X3_ORDEM",  "24"  })  

AADD(aCampos,{"ED9_POSICA" ,"X3_F3","   "})

AADD(aCampos,{"ED9_PROD" ,"X3_VALID","CE400VALID('ED9_PROD')"})
AADD(aCampos,{"ED9_MOEDA","X3_VALID","CE400VALID('ED9_MOEDA')"})
AADD(aCampos,{"ED9_NCM","X3_VALID","CE400VALID('ED9_NCM')"})

AADD(aCampos,{"ED9_AC","X3_RESERV",cReserv})
AADD(aCampos,{"ED9_AC","X3_WHEN",".F."})

AADD(aSX3,{"ED9","08","ED9_PROD"   ,"C",LEN(SB1->B1_COD),0,"Prod.Exporta","Prod.Exporta","Prod.Exporta","Produto Exportado"    ,"Produto Exportado"       ,"Produto Exportado"       ,""                       ,"EXISTCPO('SB1')"   ,cUsado   ,""                              ,"SB1",1,cReserv,"","S","","S","","R","Ç"    ,"","","","","",""       ,"","","","N","","","S","N","N",""})
AADD(aSX3,{"ED9","25","ED9_VAL_SE" ,"N",15,2,"Val.Sem.Cob" ,"Val.Sem.Cob" ,"Val.Sem.Cob" ,"Valor Sem Combertura" ,"Valor Sem Combertura"    ,"Valor Sem Combertura"    ,"@E 999,999,999,999.99"  ,"Positivo()"        ,cUsado   ,""                              ,""   ,1,cReserv,"","" ,"","S","","R","" ,"",""            ,"","","",""       ,"","","","N","","","N","N","N",""})
AADD(aSX3,{"ED9","26","ED9_VALCOM" ,"N",15,2,"Val.Comis."  ,"Val.Comis."  ,"Val.Comis."  ,"Valor Comissao Agen." ,"Valor Comissao Agen.a"   ,"Valor Comissao Agen."    ,"@E 999,999,999,999.99"  ,"Positivo()"        ,cUsado   ,""                              ,""   ,1,cReserv,"","" ,"","S","","R","" ,"",""            ,"","","",""       ,"","","","N","","","N","N","N",""})
AADD(aSX3,{"ED9","27","ED9_VALORI" ,"N",15,2,"Val.Cond.Ven","Val.Cond.Ven","Val.Cond.Ven","Valor na Cond.Venda"  ,"Valor na Cond.Venda"     ,"Valor na Cond.Venda"     ,"@E 999,999,999,999.99"  ,"Positivo()"        ,cUsado   ,""                              ,""   ,1,cReserv,"","" ,"","S","","R","Ç" ,"",""           ,"","","",""       ,"","","","N","","","N","N","N",""})
AADD(aSX3,{"ED9","28","ED9_UMNCM"  ,"C",02,0,"Un.Med.NCM"  ,"Un.Med.NCM"  ,"Un.Med.NCM"  ,"Unid.Medida NCM"      ,"Unid.Medida NCM"         ,"Unid.Medida NCM"         ,""                       ,"EXISTCPO('SAH')"   ,cUsado   ,""                              ,"SAH",1,cReserv,"","" ,"","S","","R","Ç" ,"",""           ,"","","",""       ,"","","","N","","","N","N","N",""})
AADD(aSX3,{"ED9","29","ED9_QTDNCM" ,"N",15,5,"Qtd.NCM"     ,"Qtd.NCM"     ,"Qtd.NCM"     ,"Qtd.Unid.NCM"         ,"Qtd.Unid.NCM"            ,"Qtd.Unid.NCM"            ,"@E 999,999,999.99999"   ,"Positivo() "       ,cUsado   ,""                              ,""   ,1,cReserv,"","" ,"","S","","R","Ç" ,"",""           ,"","","",""       ,"","","","N","","","N","N","N",""})
AADD(aSX3,{"ED9","30","ED9_TX_USS" ,"N",15,8,"Taxa US$"    ,"Taxa US$"    ,"Taxa US$"    ,"Taxa US$ Dt.Emb"      ,"Taxa US$ Dt.Emb"         ,"Taxa US$ Dt.Emb"         ,"@E 999,999.99999999"    ,"Positivo()"        ,cUsado   ,""                              ,""   ,1,cReserv,"","" ,"","N","","R","Ç" ,"",""           ,"","","",""       ,"","","","N","","","N","N","N",""})
AADD(aSX3,{"ED9","31","ED9_DTAVRB" ,"D",08,0,"Dt.Averb"    ,"Dt.Averb"    ,"Dt.Averb"    ,"Data Averbacao S.D"   ,"Data Averbacao S.D"      ,"Data Averbacao S.D"      ,""                       ,""                  ,cUsado   ,""                              ,""   ,1,cReserv,"","" ,"","N","","R","Ç" ,"",""           ,"","","",""       ,"","","","N","","","N","N","N",""})
AADD(aSX3,{"ED9","32","ED9_ISENTO" ,"C",01,0,"Isento"      ,"Isento"      ,"Isento"      ,"Insencao Total"       ,"Insencao Total"          ,"Insencao Total"          ,""                       ,"Pertence('12')"    ,cNaoUsado,""                              ,""   ,1,cReserv,"","" ,"","N","","R",""  ,"","1=Sim;2=Nao","","","",""       ,"","","","N","","","N","N","N",""})
AADD(aSX3,{"ED9","33","ED9_SALISE" ,"N",15,5,"Saldo Inse." ,"Saldo Inse." ,"Saldo Inse." ,"Saldo Insencao"       ,"Saldo Insencao"          ,"Saldo Insencao"          ,"@E 999,999,999.99999"   ,"Positivo()"        ,cUsado   ,""                              ,""   ,1,cReserv,"","" ,"","S","","R",""  ,"",""           ,"","","",""       ,"","","","N","","","N","N","N",""})
AADD(aSX3,{"ED9","34","ED9_FASEDR" ,"C",01,0,"Drawback"    ,"Drawback"    ,"Drawback"    ,"Fase Drawback"        ,"Fase Drawback"           ,"Fase Drawback"           ,""                       ,"Pertence('12')"    ,cNaoUsado,""                              ,""   ,1,cReserv,"","" ,"","S","","R",""  ,"","1=Sim;2=Nao","","","",""       ,"","","","N","","","N","N","N",""})
AADD(aSX3,{"ED9","35","ED9_DT_INT" ,"D",08,0,"Dt.Int"      ,"Dt.Int"      ,"Dt.Int"      ,"Data da Integracao"   ,"Data da Integracao"      ,"Data da Integracao"      ,""                       ,""                  ,cUsado   ,""                              ,""   ,1,cReserv,"","" ,"","S","","R","" ,"",""           ,"","","",""       ,"","","","N","","","N","N","N",""})

SX3->(DBSETORDER(1))
SX3->(DBSEEK("SYD"+"15"))
DO WHILE SX3->(!EOF()) .AND. SX3->X3_ARQUIVO == "SYD"
   cOrder:= SX3->X3_ORDEM
   SX3->(DBSKIP())
ENDDO            
cOrder :=  STR( VAL(cOrder) + 1 , 2) 
 
AADD(aSX3,{"SYD",cOrder,"YD_PER_AC"  ,"C",01,0,"Permite AC"  ,"Permite AC"  ,"Permite AC"  ,"Permite NCM em A.C."  ,"Permite NCM em A.C."     ,"Permite NCM em A.C."     ,"@!"                     ,"Pertence('12')"  ,cUsado   ,""                              ,""   ,0,cReserv,"","" ,"U","N","","R",""  ,"","1=Sim;2=Nao","","","",""                       ,"","","","N","","","N","N","N",""})

//SIX
AADD(aSix,{"ED9","4","ED9_FILIAL+ED9_RE+ED9_POSICA","Re + Posicao" ,"Re + Posicao ","Re + Posicao" ,"U","","","S"})

//SX7
AADD(aSX7,{"ED9_PROD","001","SB1->B1_DESC","ED9_DESC","P","S","SB1",1,"XFILIAL('SB1')+M->ED9_PROD","","U"})

//SXB
AADD(aSXB,{"ED3","1","01","DB","Saldo dos Produtos","Saldo dos Produtos","Saldo dos Produtos","ED3",""})
AADD(aSXB,{"ED3","2","01","01","Ato Concessorio"   ,"Numero do contrato","Numero do contrato",""               ,""})
AADD(aSXB,{"ED3","4","01","01","Ato Concessorio"   ,"Numero"            ,"Numero"            ,"ED3->ED3_AC"    ,""})
AADD(aSXB,{"ED3","4","01","02","Seq.Siscomex"      ,"Fornecedor"        ,"Fornecedor"        ,"ED3->ED3_SEQSIS",""})
AADD(aSXB,{"ED3","5","01",""  ,""                  ,""                  ,""                  ,"ED3->ED3_AC"    ,""})
AADD(aSXB,{"ED3","5","02",""  ,""                  ,""                  ,""                  ,"ED3->ED3_SEQSIS",""})

//JVR - Atualizaçao/criaçao de campos.
AADD(aSX3,{"ED9","21","ED9_SEQSIS" ,"C",03,0,"Seq.AC." ,"Seq.AC." ,"Seq.AC." ,"Seq.AC."          ,"Seq.AC."             ,"Seq.AC."             ,"999"                       ,'CE400VALID("ED9_SEQSIS")'     ,cUsado   ,""                              ,"ERE",1,cReserv,"","" ,"","N","A","R",""  ,"",""           ,"","","","!Empty(M->ED9_PROD)"           ,"","","","N","","","N","N","N",""})

AADD(aSXB,{"E29","6",""  ,""  ,""                  ,""                  ,""                  ,"ED4->ED4_ITEM $ M->ED8_COD_I .and. ED4->ED4_AC $ M->ED8_AC",""})         
AADD(aSXB,{"ERE","1","01","DB","Itens"             ,"Itens"             ,"Itens"             ,"ED3"            ,""})
AADD(aSXB,{"ERE","2","01","02","Ato Concessorio"   ,"Ato Concessorio"   ,"Ato Concessorio"   ,""               ,""})
AADD(aSXB,{"ERE","4","01","01","Ato Concessorio"   ,"Ato Concessorio"   ,"Ato Concessorio"   ,"ED3->ED3_AC"    ,""})
AADD(aSXB,{"ERE","4","01","02","Item"              ,"Item"              ,"Item"              ,"ED3->ED3_PROD"  ,""})
AADD(aSXB,{"ERE","4","01","03","Posicao"           ,"Posicao"           ,"Posicao"           ,"ED3->ED3_SEQSIS",""})
AADD(aSXB,{"ERE","4","01","04","NCM"               ,"NCM"               ,"NCM"               ,"ED3->ED3_NCM"   ,""})
AADD(aSXB,{"ERE","4","01","05","U.M."              ,"U.M."              ,"U.M."              ,"ED3->ED3_UMPROD",""})
AADD(aSXB,{"ERE","5","01",""  ,""                  ,""                  ,""                  ,"ED3->ED3_SEQSIS",""})
AADD(aSXB,{"ERE","6","01",""  ,""                  ,""                  ,""                  ,"ED3->ED3_PROD $ M->ED9_PROD .and. ED3->ED3_AC $ M->ED0_AC",""})


//AWR - 11/12/08
nAux:= LEN(aSx3)

FOR H := 1 TO LEN(aSx3)
    AAdd(aHelp,{aSx3[H][3] ,{aSx3[H][10] } })
NEXT


RETURN Nil
/*
Funcao      : EICAtuSXX
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Função de processamento da gravação do SX2-dicionario de tabela
Autor       : Igor Chiba
Data/Hora   : 25/08/08
Revisao     :
Obs.        :
*/

*-----------------------------------------------------------*
Static Function EICAtuSXX(cAlias,nOrder,aSxx,cMenssage,cSeek)
*-----------------------------------------------------------*
Local cTexto  := ''
Local lInclui := .F.
Local nI
Local nPos    := 0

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
   
   If cAlias == "SX3"
      nPos := aScan(aHelp,{|e| e[1] == cSeek })
      If nPos > 0//Campo           ,Help Portugues,Help Espanhol ,Help Ingles
         PutHelp("P"+aHelp[nPos][1],aHelp[nPos][2],aHelp[nPos][2],aHelp[nPos][2],.T.)
      EndIf
      
      IF ASCAN(aArqUpd,aSxx[1])== 0
         AADD(aArqUpd,aSxx[1])
      ENDIF
      
   EndIf   
   
   If lInclui
      cTexto :=  cMenssage +" " +cSeek +' foi incluido com sucesso. (I) '+ chr(10) + chr(13)
   Else
      cTexto :=  cMenssage +" " +cSeek +' foi atualizado com sucesso.'+ chr(10) + chr(13)
   EndIf
	
End Sequence

Return cTexto   


/*
Funcao      : Altera
Parametros  : Nenhum
Retorno     : Nenhum
Objetivos   : Função de processamento de alteração de campos
Autor       : Igor Chiba
Data/Hora   : 25/08/08
Revisao     :
Obs.        :
*/
*-----------------------------------------------------------*
Static Function Altera(cAlias,cCampo,cAlterar,cValor) 
*-----------------------------------------------------------*
Local lAchou := .F.
Local cMsg := ""
Begin Sequence

   DBSelectArea(cAlias)
   (cAlias)->( DBSetOrder(2) )
   If (cAlias)->( DBSeek(cCampo)) 
      RecLock(cAlias,.F.)
      (cAlias)->&(cAlterar) := cValor
      lAchou  := .T.
   EndIf
   (cAlias)->( MSUnLock() )      
   
   If lAchou
      cMsg := "O Campo: " +cCampo +' foi alterado com sucesso. '+ chr(10) + chr(13)
   Else
      cMsg := "O Campo: " +cCampo +' não foi encontrado'+ chr(10) + chr(13)
   EndIf  
   
	
End Sequence

Return cMsg    
  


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
*=========================================*
Static Function MyOpenSM0Ex()
*=========================================*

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
Funcao     : MenuApPreco()
Parametros : Nenhum
Retorno    : Nil
Objetivos  : Inclui novas opções no Menu 
Autor      : Igor Chiba
Data/Hora  : 01/04/2009
Obs.       :
*/
*------------------------*
Static Function UpdateMenu()
*------------------------*
Local hFile, hFile2
Local cBuffer    := ""
Local nSize      := 0

Local aMenu      := {}
Local nI         := 0     
Local lMenu      // se for .T. ira criar um menu e um item menu, caso contrario so ira criar um item menu
Local cTexto := ""

Private aModulos := {"sigaeec","sigaeic","sigaedc","sigaeff","sigaeco"}
Private cModulo  := ""
Private cFile    := ""
Private cBase    := ""
Private cFuncao  := ""

Private cDesGrupo  := "" 
Private cDesItem1  := ""
Private cType      := ""  
Private cNroModulo := ""  


          //MODULO    ,BASE    ,FUNCAO     ,DESCR.MENU            ,DESCR.ITEM        ,TIPO FUNCAO
AADD(aMenu,{"sigaedc","EICA005" ,"EECAC115",""          ,"Exp./Forn./Fabr.","1"}) //incluir menu e item 
AADD(aMenu,{"sigaedc","EDCCE400","EDCRE400",""          ,"Manutencao RE"   ,"1"}) //incluir menu e item  

Begin Sequence
   FOR nI:=1 to len(aMenu)
      cModulo    := aMenu[nI][1] 
      cFile      := cModulo + ".xnu"
      cBase      := aMenu[nI][2] 
      cFuncao    := aMenu[nI][3]  
      cDesGrupo  := aMenu[nI][4] 
      cDesItem1  := aMenu[nI][5] 
      cType      := aMenu[nI][6]   

      NroModulo()
      
      IF !Empty(cDesGrupo)
         lMenu:= .T.  
      ELSE
         lMenu:= .F. 
      ENDIF
      
      If Empty(cBase)
         cTexto += "Atenção: Nenhuma Função Base foi selecionada. O Menu não poderá ser atualizado."+Chr(13)+Chr(10)
         lRet := .F.
         Break
      EndIf  
      hFile := fOpen(cFile,FO_READWRITE+FO_EXCLUSIVE)
      
      IF fError() <> 0
         cTexto += "Aviso: Não foi possível abrir o arquivo de menu."+Chr(13)+Chr(10)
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
      //Verifica se a função que será incluída não existe no menu.
      nPos := At(AllTrim(cFuncao),Upper(cBuffer))
   
     If nPos == 0
      
        hFile2 := FCreate(cFile,0)
        FRename(cFile,cFile+"_OLD.XNU")
   
        nPos1 := At(Alltrim(cBase),Upper(cBuffer))
        
        IF nPos1 = 0
           cTexto += "Aviso: Opcao de funcao:"+cBase+" nao existe"+Chr(13)+Chr(10) 
           LOOP
        ENDIF
        
        IF lMenu
           nPos2 := At('<MENU STATUS="ENABLE">',UPPER(Substr(cBuffer,nPos1,nSize)) )
        ELSE
           nPos2 := At('</MENU>',UPPER(Substr(cBuffer,nPos1,nSize)) )  
        ENDIF
        
        IF nPos2 = 0
           cTexto += "Aviso: Opcao Final nao existe"+Chr(13)+Chr(10) 
           LOOP
        ENDIF
       
        nPos  := nPos1 + nPos2
       
        IF lMenu
           cMenu :=chr(13)+chr(10)+;
           Space(24)+'<Menu Status="Enable">'                                     +ENTER +;
		   Space(24)+'<Title lang="pt">'+cDesGrupo+'</Title>'                     +ENTER +;
		   Space(24)+'<Title lang="es">'+cDesGrupo+'</Title>'                     +ENTER +;
		   Space(24)+'<Title lang="en">'+cDesGrupo+'</Title>'                     +ENTER +;
		   Space(24)+"<MenuItem Status="+CHR(34)+"Enable"+CHR(34)+">"             +ENTER +;
           Space(32)+"<Title lang="+CHR(34)+"pt"+CHR(34)+">"+cDesItem1+"</Title>" +ENTER +;
           Space(32)+"<Title lang="+CHR(34)+"es"+CHR(34)+">"+cDesItem1+"</Title>" +ENTER +;
           Space(32)+"<Title lang="+CHR(34)+"en"+CHR(34)+">"+cDesItem1+"</Title>" +ENTER +;
           Space(32)+"<Function>"+cFuncao+"</Function>"                           +ENTER +;
           Space(32)+"<Type>"+cType+"</Type>"                                     +ENTER +;
           Space(32)+"<Access>xxxxxxxxxx</Access>"                                +ENTER +;
           Space(32)+"<Module>"+cNroModulo+"</Module>"                            +ENTER +;
           Space(32)+"<Owner>0</Owner>"                                           +ENTER +;
           Space(24)+"</MenuItem>"                                                +ENTER +;
           Space(24)+"</Menu>"                                                    +ENTER 
        ELSE  
           cMenu :=chr(13)+chr(10)+;
           Space(24)+"<MenuItem Status="+CHR(34)+"Enable"+CHR(34)+">"             +ENTER +;
           Space(32)+"<Title lang="+CHR(34)+"pt"+CHR(34)+">"+cDesItem1+"</Title>" +ENTER +;
           Space(32)+"<Title lang="+CHR(34)+"es"+CHR(34)+">"+cDesItem1+"</Title>" +ENTER +;
           Space(32)+"<Title lang="+CHR(34)+"en"+CHR(34)+">"+cDesItem1+"</Title>" +ENTER +;
           Space(32)+"<Function>"+cFuncao+"</Function>"                           +ENTER +;
           Space(32)+"<Type>"+cType+"</Type>"                                     +ENTER +;
           Space(32)+"<Access>xxxxxxxxxx</Access>"                                +ENTER +;
           Space(32)+"<Module>"+cNroModulo+"</Module>"                            +ENTER +;
           Space(32)+"<Owner>0</Owner>"                                           +ENTER +;
           Space(24)+"</MenuItem>"                                                +ENTER 
         ENDIF
    
        cBuffer := Substr(cBuffer,1,nPos1+nPos2-2) + cMenu + Substr(cBuffer,nPos1+nPos2-2,nSize)
        
        Fwrite(hFile2,cBuffer,Len(cBuffer))  
        cTexto += "Aviso - Menu: "+cFile+" item:"+cDesGrupo+" Atualizado"+Chr(13)+Chr(10)
   
     Else
        cTexto += "Aviso: A opção selecionada já existe no Menu: "+cFile+" atual"+Chr(13)+Chr(10)
     EndIf
   
     fClose(hFile2)      

   Next
   
   
End Sequence


Return cTexto

/*
Funcao     : NroModulo()
Parametros : Nenhum
Retorno    : Nil
Objetivos  : Seleciona o Número do Módulo.
Autor      : Igor cHiba
Data/Hora  : 01/04/09
Obs.       :
*/          
*-------------------------*
Static Function NroModulo()
*-------------------------*
                         

Do Case
      Case cModulo == aModulos[1] //Exportação
           cNroModulo  := "29"

      Case cModulo == aModulos[2] //Importação
           cNroModulo  := "17"

      Case cModulo == aModulos[3] //Drawback
           cNroModulo  := "50"

      Case cModulo == aModulos[4] //Financiamento
           cNroModulo  := "30"
     
      Case cModulo == aModulos[4] //Contábil 
           cNroModulo  := "31"   
      
 
  
   End Case

Return .T. 

/*
Funcao     : AtuCpoED9()
Parametros : cOpc = Tipo de chamada.
Retorno    : Nil
Objetivos  : Atualizaçao do campo ED9_SEQSIS
Autor      : Jean Victor Rocha
Data/Hora  : 28/04/10
Obs.       :
*/          
*-----------------------------*
Static Function AtuCpoED9(cOpc)
*-----------------------------*
Local aOrd := {}
Local i

Do Case
   Case cOpc == "SAVE"
      SaveOrd({"ED9"})                    
      SX3->(DBSETORDER(2))
      If SX3->(DbSeek("ED9_SEQSIS"))
         If SX3->X3_TIPO == "N"
            aDados := {}
            ED9->(DbGoTop())
            While ED9->(!EOF())
               aAdd(aDados, {ED9->(RECNO()), ED9->ED9_SEQSIS})
               ED9->(DbSkip())
            EndDo
         EndIf
      EndIf                       
      RestOrd(aOrd, .T.)   
   Case cOpc == "LOAD"
      For i:=1 to Len(aDados)
         ED9->(DbGoTo(aDados[i][1]))
         ED9->(RecLock("ED9", .F.))
         ED9->ED9_SEQSIS := AllTrim(STR(aDados[i][2]))
         ED9->(MsUnlock())
      Next i

EndCase      
Return .T.