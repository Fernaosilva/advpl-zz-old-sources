#INCLUDE "rwmake.ch"
#Include "KEXA060.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXA060   º Autor ³ Ronaldo Ricardo    º Data ³  29/08/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Consulta de envelopes com demonstracao de cabecalho e itensº±±
±±º          ³                                                            º±±
±±ºAlteracao ³ Kelly Christine - 05/09/00                                 º±±
±±º          ³ Ordenacao do Historico do Produto por  Ordem  de  Execucao º±±
±±º          ³ (Cadastro)                                                 º±±
±±º          ³                                                            º±±
±±ºAlteracao ³ Kelly Christine - 02/10/00                                 º±±
±±º          ³ Atualizacao dos indices, conforme alteracoes ocorridas  no º±±
±±º          ³ SINDEX, para amarrar o Envelope+Cod.Cliente+Loj.Cliente.   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK	                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
function KEXA060()

Local aFixe

Private aRotina	:= {{ STR0001, "AxPesqui"   , 0 , 1},;   //Pesquisa
   					     { STR0002, "Cstenv"   , 0 , 2}}	 //Consulta
   					     
Private cCadastro := STR0003  	//Consulta de Envelopes

If Len(TamSX3("PA1_DESCRI")) # 0
	aFixe         := { { STR0035,"PA1_ENVELO  " },;	  
							     { STR0031,"PA1_FLGSTA  " },;	  
							     { STR0043,"PA1_DESCRI  " },;  
						        { STR0036,"PA1_NOMCLI  " },;	  
                          { STR0037,"PA1_TELCLI  " },;	  
                          { STR0038,"PA1_DTAPRE  " },;     
                          { STR0039,"PA1_DTAINC  " } } 
Else
	aFixe         := { { STR0035,"PA1_ENVELO  " },;	  
							     { STR0031,"PA1_FLGSTA  " },;	  
						        { STR0036,"PA1_NOMCLI  " },;	  
                          { STR0037,"PA1_TELCLI  " },;	  
                          { STR0038,"PA1_DTAPRE  " },;     
                          { STR0039,"PA1_DTAINC  " } } 
EndIf

DbSelectArea("PA1")
DbSetOrder(1)
DbSeek(xFilial("PA1"))

mBrowse( 6, 1,22,75,"PA1",aFixe )

return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CstEnv    º Autor ³ Ronaldo Ricardo    º Data ³  29/08/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Tela de consulta                                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                                                   
Function CstEnv()

Local aAreaSA1
Local nMoedaPict  := Iif(Type("nMoedaCor")=="N",nMoedaCor,1)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
setprvt("dDatInc,dDatPre,cRespon,cCodcli,cLojaCli,cTEl,cNome,cEnvelope,nSinal,cSts")
SetPrvt("cVendCap,cNomCap,cMotCanc,cLoja,cNumGuia,cPresta,nValPrec,nValVend")
SetPrvt("nValDif,cVendVen,cNomVen,cNomPres,dDatSai,nTotal,cObs,mObs,cNumFat,cFatura,cLote")

Private nSavRec	 := RecNo()
Private cArqTrab   := ""
Private cArqTrab1  := ""
Private aCampos    := {}
Private aCampos1   := {}
Private aStru      := {}
Private aStru1     := {}
Private cFiltro ,cTrabPA5,dIndexPA5
Private nOpc       := 0
Private lFaturado  := .F.
Private nDecs       := MSDecimais( 1 ) // Atender localizacoes
Private lObsEnv   := GetMV("MV_KOBSENV",,.F.)
Private cObsEnv

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a entrada de dados do arquivo					           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dDatInc   := CTOD("")
dDatPre   := CTOD("")
cRespon   := Space(40)
cCodCli   := Space(15)
cLojaCli  := Space(2)
cTel      := Space(15)
cNome     := Space(40)
cEnvelope := space(10)
nSinal    := 0
cSts      := space(20)
cObs      := Space(2)
mObs      := ""
cLote     := Space(6)

dDatSai   := CTOD("")
cVendCap  := Space(6)
cNomCap   := Space(40)
cMotCanc  := Space(2)
cLoja     := Space(2)
cNumGuia  := Space(6)
cPresta   := Space(9)
cNomPres  := Space(40)
nValPrec  := 0
nValVend  := 0
nValDif   := 0
cVendVen  := Space(6)
cNomVen   := Space(40)
nTotal    := 0
cNumFat   := ""	
cFatura   := ""	
cObsEnv    := Space(100)

dbGoTo(nSavRec)

dDatInc   := PA1->PA1_DTAINC
dDatPre   := PA1->PA1_DTAPRE
cRespon   := PA1->PA1_RESPON
cLoja     := xFilial("PA1")
cVendCap  := PA1->PA1_VEND
cCodcli   := PA1->PA1_CODCLI
cLojaCli  := PA1->PA1_LOJA
cTel      := PA1->PA1_TELCLI
cNome     := PA1->PA1_NOMCLI
cEnvelope := PA1->PA1_ENVELO
nSinal    := PA1->PA1_SINAL
cSts      := Status(PA1->PA1_FLGSTA)
cMotCanc  := PA1->PA1_CODMOT
cObs      := PA1->PA1_OBS
If Len(TamSX3("PA1_NUMLOT")) # 0
	cLote		 := PA1->PA1_NUMLOT
EndIf

//Busca observacao do servico que devera ser executado no envelope
If lObsEnv
	cObsEnv    := PA1->PA1_OBSENV
EndIf

cNomCap   := NomeVend(cVendCap) //Busca Nome do Vendedor da Captacao

Guia(cEnvelope)    					//Busca dados da Guia de Remessa

Fatura()       						//Busca Dados do Faturamento

cNomVen   := NomeVend(cVendVen) //Busca Nome do Vendedor da Venda

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta arquivo temporario dos produtos do Envelope				  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aStru,{"PRODUTO"   ,"C",15,0})
AADD(aStru,{"QUANTIDADE","N",14,2})
AADD(aStru,{"UNITARIO"  ,"N",14,2})
AADD(aStru,{"TOTAL"     ,"N",14,2})

cArqTrab := CriaTrab(aStru,.T.)
dbUseArea(.T.,,cArqTrab,"TRB",.T.,.F.)

dbSelectArea("PA2")
dbSetOrder(1) //  FILIAL+ENVELOPE+CLIENTE+LOJA+ITEM 

If dbSeek(xFilial("PA2")+cEnvelope+cCodCli+cLojaCli)
   While !Eof() .and. xFilial("PA2") == PA2->PA2_FILIAL .and. PA2->PA2_ENVELO == cEnvelope .And.;
         (PA2_CLIENT+PA2_LOJA) == cCodCli+cLojaCli
         dbSelectArea("TRB")
         Reclock("TRB",.T.)
         TRB->PRODUTO    := ALLTRIM(PA2->PA2_PRODUT)
         TRB->QUANTIDADE := PA2->PA2_QUANT
         TRB->UNITARIO   := PA2->PA2_VRUNIT
         TRB->TOTAL      := PA2->PA2_VRUNIT * PA2->PA2_QUANT
         nValPrec         := nValPrec + TRB->TOTAL
         MsUnLock()
         dbSelectArea("PA2")
         dbSkip()
   EndDo
Else
   MsgAlert(OemToAnsi(STR0004),OemToAnsi(STR0000))
EndIf        //"Nao existem produtos para este Envelope!","Atencao!"

AADD(aCampos,{"PRODUTO"   ,STR0005})    						  //Produto
AADD(aCampos,{"QUANTIDADE",STR0006,"@E 999,999,999.99"}) //Quantidade
AADD(aCampos,{"UNITARIO"  ,STR0007,PesqPict("PA2","PA2_VRUNIT",14,nMoedaPict)}) //Valor Unitario  //"@E 999,999,999.99"
AADD(aCampos,{"TOTAL"     ,STR0008,PesqPict("PA2","PA2_VRUNIT",14,nMoedaPict)}) //Total  //"@E 999,999,999.99"
TRB->(DbGoTop())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem da tela de consulta do Envelope							  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 71,20 To 524,782  Dialog mkwdlg Title OemToAnsi(STR0003)  //"Consulta de Envelopes"
@ 6,2   To 62,374   Object Quadro1
@ 63,2  To 142,374
@ 145,2 To 205,374

@ 14,5    Say OemToAnsi(STR0009) Size 50,8 Object txtDatIni //Data Captacao:
@ 14,97   Say OemToAnsi(STR0010) Size 33,8  	//Responsavel:
@ 14,276  Say OemToAnsi(STR0011) Size 33,8		//Loja:

@ 29,5    Say OemToAnsi(STR0012) Size 50,8 Object txtDatPre //Data Prevista:
@ 29,97   Say OemToAnsi(STR0013) Size 19,8		//Cliente:
@ 29,276  Say OemToAnsi(STR0014) Size 22,8		//Telefone:             	

@ 46,5    Say OemToAnsi(STR0015) Size 33,8		//Envelope:
@ 46,97   Say OemToAnsi(STR0016) Size 50,8		//Vend. Captacao:
@ 46,276  Say OemToAnsi(STR0017) Size 50,8		//Motivo Cancel.:

@ 75,5    Say OemToAnsi(STR0018) Size 50,8		//Numero da Guia:
@ 75,97   Say OemToAnsi(STR0019) Size 50,8		//Lugar de Envio:
@ 75,276  Say OemToAnsi(STR0020) Size 40,8		//SITUACAO:

@ 92,5    Say OemToAnsi(STR0021) Size 50,8		//Sinal:
@ 92,97   Say OemToAnsi(STR0022) Size 37,8		//Valor Precif.:
@ 92,190  Say OemToAnsi(STR0023) Size 37,8     //Valor Venda:
@ 92,276  Say OemToAnsi(STR0024) Size 37,8		//Valor Dif.:

If cPaisLoc == "SAL"
	@ 109,5   Say OemToAnsi(STR0044) Size 50,8		//Docto De Salida:
Else
	@ 109,5   Say OemToAnsi(STR0025) Size 50,8		//Fatura:
EndIf	
@ 109,97  Say OemToAnsi(STR0026) Size 50,8		//Data Saida:
@ 109,190 Say OemToAnsi(STR0027) Size 34,8		//Vend. Venda:

@ 126,5   Say OemToAnsi(STR0040) Size 50,8		//Lote

@ 13,52   Get dDatInc  When .F. VALID(NaoVazio()) Picture "@E 99/99/99" Size 44,10
@ 13,145  Get cRespon  When .F. Size 129,10
@ 13,318  Get cLoja    When .F. Size 28,10

@ 28,52   Get dDatPre When .F. VALID(NaoVazio())  Picture "@E 99/99/99" Size 44,10
@ 28,145  Get cCodCli When .F. Picture "@!" Size 23,10
@ 28,170  Get cNome   When .F. Size 103,10
@ 28,318  Get cTel    When .F. Size 49,10

@ 46,52   Get cEnvelope When .F. Picture "@E 9999999999" Size 44,10
@ 46,145  Get cVendCap  When .F. Picture "@!" Size 23,10
@ 46,170  Get cNomCap   When .F. Size 103,10
@ 46,318  Get cMotCanc  When .F. Size 28,10 
If !Empty(cMotCanc)
	@ 46,346 Button STR0028  Size 20,10 ACTION Motivo()  //Motivo
EndIf

@ 73,52   Get cNumGuia When .F. Size 44,10
@ 73,145  Get cPresta  When .F. Picture "@!" Size 25,10
@ 73,173  Get cNomPres When .F. Size 101,10
@ 73,305  Get cSts     When .F. Size 65,10   

If lFaturado	//Se o Envelope foi vendido, calcula diferenca da venda com a precificacao
	If cPaisLoc <> "BRA"		//Chile - Mexico - Venezuela
		nValPrec := Round(nValPrec,nDecs)	
	EndIf
	
   aAreaSA1 := GetArea()
   DbSelectArea("SA1")
   DbSetOrder(1)
   DbSeek(xFilial("SA1")+cCodcli+cLojaCli)
	If Upper(Alltrim(GETMV("MV_IMFISC"))) $ "D|E" .And. !Upper(Alltrim(SA1->A1_FATBAT)) $ "S"
		nValDif := nValPrec - nValVend - nSinal	
	Else
		nValDif := nValPrec - nValVend
	EndIf
	RestArea(aAreaSA1)
	
EndIf
@ 90,52  Get nSinal   When .F. Picture PesqPict("PA1","PA1_SINAL",14,nMoedaPict) Size 44,10  //"@E 999,999,999.99" 
@ 90,145 Get nValPrec When .F. Picture PesqPict("PA1","PA1_SINAL",14,nMoedaPict) Size 44,10  //"@E 999,999,999.99" 
@ 90,230 Get nValVend When .F. Picture PesqPict("PA1","PA1_SINAL",14,nMoedaPict) Size 44,10  //"@E 999,999,999.99" 
@ 90,318 Get nValDif  When .F. Picture PesqPict("PA1","PA1_SINAL",14,nMoedaPict) Size 44,10  //"@E 999,999,999.99" 
                                                   
@ 108,52  Get cFatura  When .F. Size 44,10
@ 108,145 Get dDatSai  When .F. VALID(NaoVazio()) Picture "@E 99/99/99" Size 44,10
@ 108,230 Get cVendVen When .F. Picture "@!" Size 23,10
@ 108,255 Get cNomVen  When .F. Size 108,10 

@ 126,52  Get cLote When .F. Size 30,10

//Exibe a observacao do servico que devera ser executado no envelope
If lObsEnv
	@ 126,85 Say OemToAnsi(STR0045) Size 15,8		//"Obs:"
	@ 126,100 Get cObsEnv When .F. Size 270,20
EndIf

@ 207,40  Button OemToAnsi(STR0029) Size 40,18 Action Histor() 		//Historico
@ 209,292 BmpButton Type 1 Action Close(mkwdlg)

@ 145,2 TO 205,374 BROWSE "TRB" FIELDS aCampos 

Activate Dialog mkwdlg

//Apaga arquivo temporario dos produtos do Envelope
ApagTemp()

//RetIndex("PA1")		//retirado para nao voltar ao primeiro registro quando sair da consulta
RetIndex("PA2")
RetIndex("PA5")
RetIndex("PC6")
RetIndex("PA3")
RetIndex("PA4")
RetIndex("SF2")
RetIndex("SD2")
RetIndex("SA3")

DbSelectArea("PA1")
//DbSetOrder(1)
//DbSeek(xFilial("PA1"))		//retirado para nao voltar ao primeiro registro quando sair da consulta

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Guia      º Autor ³ Ronaldo Ricardo    º Data ³  30/08/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Busca dados da Guia													  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Guia(cEnvelope)

//Local cEnvelope
Local aArea     := GetArea()

DbSelectArea("PA4")
DbSetOrder(2) // FILIAL+ENVELOPE+CLIENTE+LOJA+GUIA
If DbSeek(xFilial("PA4")+cEnvelope+cCodCli+cLojaCli)
   cNumGuia := PA4->PA4_GUIA
   DbSelectArea("PA3")
   DbSetOrder(1) // FILIAL+GUIA
   If DbSeek(xFilial("PA3")+PA4->PA4_GUIA)
		//Se tipo da guia igual a Devolucao busca o codigo e nome do cliente      
   	If PA3->PA3_TIPO == "D"
   		DbSelectArea("SA1")
   		DbsetOrder(1)
   		If DbSeek(xFilial("SA1")+PA3->PA3_PRESTA+PA3->PA3_LOJA)
	      	cPresta  := SA1->A1_COD+"/"+SA1->A1_LOJA
	      	cNomPres := SA1->A1_NOME   		
   		EndIf
   	Else	//caso contrario busca o codigo e nome do fornecedor
	      DbSelectArea("SA2")
	      DbSetOrder(1)
		   If DbSeek(XFilial("SA2")+PA3->PA3_PRESTA+PA3->PA3_LOJA)
	      	cPresta  := SA2->A2_COD+"/"+SA2->A2_LOJA
	      	cNomPres := SA2->A2_NOME
		   EndIf
		EndIf   
	EndIf   
EndIf

RestArea(aArea)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NomeVend  º Autor ³ Ronaldo Ricardo    º Data ³  30/08/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Busca nome do vendedor												  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function NomeVend(cVend)   

//Local cVend
Local aArea    := GetArea()
Local cNomeVend

DbSelectArea("SA3")
DbSetOrder(1)
If DbSeek( xFilial("SA3")+cVend )
   cNomeVend := SA3->A3_NOME
EndIf

RestArea(aArea)

Return(cNomeVend)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Fatura    º Autor ³ Ronaldo Ricardo    º Data ³  31/08/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Busca dados do Faturamento do Envelope					   	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Fatura()

Local aArea := GetArea(), aAreaPA2 := {}
Local cPrxNF, cPrxSerie, cCliNF, cLojNF
Local cNotaPA2, cNotaSD2 
Local cSinaPro     := AllTrim(GETMV("MV_SINAPRO"))									// Codigo referente ao produto SINAL

DbSelectArea("PA2")
aAreaPA2 := GetArea()
DbSetOrder(1) // FILIAL+ENVELOPE+CLIENTE+LOJA+ITEM
If DbSeek(xFilial("PA2")+cEnvelope+cCodCli+cLojaCli)   		//Busca Numero e Serie da Nota Fiscal

	//Guarda o numero da nota fiscal	do PA2
	cNumFat   := PA2->PA2_NOTA+PA2->PA2_SERIE
	cFatura   := PA2->PA2_NOTA+"-"+PA2->PA2_SERIE
	cNotaPA2  := PA2->PA2_NOTA+PA2->PA2_SERIE
	
	While !Eof() .And. PA2->PA2_FILIAL == xFilial("PA2") .And. PA2->PA2_ENVELO == cEnvelope .And.;
		PA2->PA2_CLIENT == cCodCli .And. PA2->PA2_LOJA == cLojaCli
	
		//Se o primeiro item foi exluido da venda ainda nao tem numero da nota PA2, entao
		//o trecho abaixo verifica dentro do loop se o proximo item do PA2 possui Nota Fiscal
		If Empty(cNumFat)
			cNumFat   := PA2->PA2_NOTA+PA2->PA2_SERIE
			cFatura   := PA2->PA2_NOTA+"-"+PA2->PA2_SERIE
			cNotaPA2  := PA2->PA2_NOTA+PA2->PA2_SERIE			
		EndIf
		
		//Marca que este Envelope foi Faturado para calcular diferenca 
		//entre a Precificacao e a Venda
		If !Empty(cNumFat)
			lFaturado := .T.
		EndIf
				
		//Para nao haver duplicidade no acumula do valor de venda e necessario verificar se a nota do PA2
		//e diferente da nota SD2
		If cNotaPA2 <> cNotaSD2
			//Acumula Valor da Venda
			DbSelectArea("SD2")
//			DbSetOrder(11) // FILIAL+ENVELOPE+CLIENTE ENVELOPE+LOJA ENVELOPE+NOTA+SERIE
			DbOrderNickName("KEXSD23")
			If DbSeek(xFilial("SD2")+cEnvelope+cCodCli+cLojaCli+PA2->PA2_NOTA+PA2->PA2_SERIE)
				While !Eof() .And. SD2->D2_FILIAL == xFilial("SD2") .And. ;
					SD2->D2_ENVELO == cEnvelope .And. SD2->D2_CLIENV == cCodCli .And. SD2->D2_LOJENV == cLojaCli .And. ;
					SD2->D2_DOC+SD2->D2_SERIE == PA2->PA2_NOTA+PA2->PA2_SERIE
					
					If Empty(cVendVen)
						cVendVen := SD2->D2_VEND1
					EndIf

					If Alltrim(SD2->D2_COD) == Alltrim(cSinaPro) .And. SD2->D2_TOTAL < 0
						DbSelectArea("SD2")
						DbSkip()
						Loop
					EndIf
										
					nValVend  := nValVend + SD2->D2_TOTAL
					cNotaSD2  := SD2->D2_DOC+SD2->D2_SERIE
					DbSelectArea("SD2")
					DbSkip()
					
				End
			EndIf
		EndIf
		
		DbSelectArea("PA2")
		DbSkip()
		
		//Guarda numero da nova nota do PA2
		cNotaPA2  := PA2->PA2_NOTA+PA2->PA2_SERIE
		
	End
EndIf

RestArea(aAreaPA2)

//Busca Data de Emissao e Vendedor
If Empty(cNumFat)
	cNumFat := CriaVar("F2_DOC")+CriaVar("F2_SERIE")
EndIf
DbSelectArea("SF2")
DbSetOrder(1)
If DbSeek(xFilial("SF2")+cNumFat)				
	dDatSai   := SF2->F2_EMISSAO
//	cVendVen  := SF2->F2_VEND1
EndIf

RestArea(aArea)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Histor    º Autor ³ Ronaldo Ricardo    º Data ³  31/08/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Busca historico dos Envelope  									  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Histor()

Local aArea := GetArea()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta arquivo temporario do historico do Envelope				  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aStru1 	:= {}
aCampos1 := {}
AADD(aStru1,{"DATAHIS" ,"D",08,0})
AADD(aStru1,{"SITUACAO","C",20,0})
AADD(aStru1,{"RESPON"  ,"C",30,0})
AADD(aStru1,{"NUMREG"  ,"C",10,0})
If Len(TamSX3("PA5_HORA")) # 0
	AADD(aStru1,{"HORA"  ,"C",TamSX3("PA5_HORA")[1],0})
EndIf

cArqTrab1 := CriaTrab(aStru1,.T.)
dbUseArea(.T.,,cArqTrab1,"TRB1",.T.,.F.)

dbSelectArea("PA5")
dbSetOrder(1) // FILIAL+ENVELOPE+CLIENTE+LOJA+DATA

If dbSeek(xFilial("PA5")+cEnvelope+cCodCli+cLojaCli)
   While !Eof() .and. xFilial("PA5") == PA5->PA5_FILIAL  .and. PA5->PA5_ENVELO == cEnvelope .AND.;
         (PA5->PA5_CLIENT+PA5->PA5_LOJA) == cCodCli+cLojaCli 
         cNumReg := Recno()
         
         dbSelectArea("TRB1")
         Reclock("TRB1",.T.)
         TRB1->DATAHIS     := PA5->PA5_DATA
         TRB1->SITUACAO    := Status(PA5->PA5_STATUS)
         TRB1->RESPON      := PA5->PA5_RESPON
         TRB1->NUMREG      := Alltrim(STRZERO(cNumReg,10))
			If Len(TamSX3("PA5_HORA")) # 0         
	         TRB1->HORA			 := PA5->PA5_HORA
         EndIf
         MsUnLock()
         dbSelectArea("PA5")
         dbSkip()
   EndDo
EndIf 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ordena os Historicos por Ordem de Execucao (Cadastro)        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB1")
cChave  := "DTOS(DATAHIS)+NUMREG"
cArqInd := CriaTrab(Nil,.F.)
IndRegua("TRB1",cArqInd,cChave,,,STR0042)

AADD(aCampos1,{"DATAHIS"    ,STR0030})    			//"Data"
AADD(aCampos1,{"SITUACAO"   ,STR0031}) 			   //"Situacao"
AADD(aCampos1,{"RESPON"     ,STR0032})				//"Responsavel"
If Len(TamSX3("PA5_HORA")) # 0
	AADD(aCampos1,{"HORA"     ,STR0041})				//"Hora"
EndIf
TRB1->(DbGoTop())

@ 364,310 TO 520,782  Dialog mkwdlg_1 Title OemToAnsi(STR0029)  		//Historico
@ 6,7 To 62,230

@ 65,147 BmpButton Type 1 Action Close(mkwdlg_1)

@ 6,7 TO 62,230 BROWSE "TRB1" FIELDS aCampos1 

Activate Dialog mkwdlg_1

//Apaga o arquivo temporario de Historico
TRB1->( dbCloseArea() )
Ferase(cArqTrab1+".DBF")

RestArea(aArea)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ApagTemp  º Autor ³ Ronaldo Ricardo    º Data ³  31/08/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Apaga arquivo temporario (TRB)							   	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ApagTemp()

TRB->(dbCloseArea())
Ferase(cArqTrab+".DBF")

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Motivo    º Autor ³ Ronaldo Ricardo    º Data ³  31/08/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Monta Memo do Motivo do Cancelamento							  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Motivo()

Local aArea := GetArea()

@ 263,500 To 519,782 Dialog mkwdlg_2 Title OemToAnsi(STR0034) 	//Motivo do Cancelamento

mObs := MSMM(PA1->PA1_OBS,60)

@ 6,2 GET  mObs MEMO When .F. SIZE 137,100  

@ 113,55 BmpButton Type 1 Action Close(mkwdlg_2)

Activate Dialog mkwdlg_2

mObs := ""

RestArea(aArea)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Status    º Autor ³ Ronaldo Ricardo    º Data ³  01/09/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Busca Descricao do Status do Envelope							  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Status(cStatus)

//Local cStatus
Local cDescricao := ""
Local aArea := GetArea()

DbSelectArea("PC6")
DbSetOrder(1)
If DbSeek(xFilial("PC6")+Upper(cStatus))
   cDescricao := PC6->PC6_DESCRI
EndIf

RestArea(aArea)

Return(cDescricao)