#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ ALUFIS35 ³ AUTOR ³ Alex Borges(MRC)      ³ DATA ³ 31/07/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Programa Grava na tabela CDL Complemento Exportacao conf.  ³±±
±±³          ³ tabela PCJ gerados pela Pibernat.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ SIGAEIC                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Importacao - PROJETO A008/15 - Chamado 328123              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³18/09/15³Chamado 331032. Acrescentar o nº processo     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUFIS35()

Private lAuto    := IIF(Select("SM0") > 0, .F., .T.) 
Private cEmprIni := "" 
Private aEmpres  := {} 
Private aErros   := {}

//Busca os processos na Pibernat
U_ALUFIS34()
IF lAuto
	CONOUT("INICIO EXECUCAO ALUFIS35 "+ Dtoc(MsDate())+" "+Time()) 
	RpcSetType(03)

	RpcSetEnv("01","01")
	cEmprIni := SM0->M0_CODIGO
EndIf

cQuery := "SELECT DISTINCT PCJ_EMPRE " 
cQuery += "  FROM " + RetSqlName("PCJ") 
cQuery += " WHERE PCJ_LIDO = 'N' "
cQuery += "   AND D_E_L_E_T_ <> '*' "

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),"TRBPCJ",.T.,.T.)
			
dbSelectArea("TRBPCJ")
TRBPCJ->(dbGoTop())
While TRBPCJ->(!Eof())
	Aadd(aEmpres,TRBPCJ->PCJ_EMPRE)
	TRBPCJ->(dbSkip())		
EndDo
TRBPCJ->(dbCloseArea())

IF lAuto
	RpcClearEnv()	
EndIf

//Processa por empresa
For i := 1 To Len(aEmpres)
	AtuCDL(aEmpres[i])
Next i

//Envia email dos erros encontrados
Errormail()

IF lAuto
	CONOUT("FIM EXECUCAO ALUFIS35 "+ Dtoc(MsDate())+" "+Time()) 
EndIf

Return( MBrChgLoop( .F. ) ) 


Static Function AtuCDL(cEmpr)

IF lAuto
	RpcSetEnv(cEmpr,"01") 
EndIf

cQuery1 := "SELECT * " 
cQuery1 += "  FROM " + RetSqlName("PCJ") 
cQuery1 += " WHERE PCJ_LIDO = 'N' "
cQuery1 += "   AND PCJ_EMPRE = '"+cEmpr+"' "
cQuery1 += "   AND D_E_L_E_T_ <> '*' "

cQuery1 := ChangeQuery(cQuery1)
dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery1),"TRBPCJ1",.T.,.T.)
			
dbSelectArea("TRBPCJ1")
TRBPCJ1->(dbGoTop())
While TRBPCJ1->(!Eof())
	
	//Identifica a Nota Fiscal de saida
	dbSelectArea("SF2")			
	dbSetOrder(1)
	If dbSeek(TRBPCJ1->PCJ_FIL+TRBPCJ1->PCJ_NF+TRBPCJ1->PCJ_SERIE)	
	    //Busca o item da NF
	    dbSelectArea("SD2")			
		dbSetOrder(3)
		If dbSeek(SF2->F2_FILIAL+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA+TRBPCJ1->PCJ_PROD)    
		    //Verifica se existe um complemento de exportação preenchido
			dbSelectArea("CDL")			
			dbSetOrder(1)
			If !dbSeek(SF2->F2_FILIAL+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA)
				If CDL->(Reclock("CDL",.T.))
					CDL->CDL_FILIAL  = SF2->F2_FILIAL
					CDL->CDL_DOC     = SF2->F2_DOC
					CDL->CDL_SERIE   = SF2->F2_SERIE
					CDL->CDL_ESPEC   = SF2->F2_ESPECIE
					CDL->CDL_CLIENT  = SF2->F2_CLIENTE
					CDL->CDL_LOJA    = SF2->F2_LOJA
					CDL->CDL_ITEMNF  = SD2->D2_ITEM
					CDL->CDL_PRODNF	 = TRBPCJ1->PCJ_PROD
					CDL->CDL_INDDOC	 = TRBPCJ1->PCJ_TPDOC
					CDL->CDL_NUMDE	 = STRTRAN(STRTRAN(TRBPCJ1->PCJ_REGDEC,"/",""),"-","")
					CDL->CDL_DTDE	 = STOD(TRBPCJ1->PCJ_DTDE)
					CDL->CDL_NATEXP	 = TRBPCJ1->PCJ_NATEXP
					CDL->CDL_NRREG	 = STRTRAN(STRTRAN(TRBPCJ1->PCJ_NRREG,"/",""),"-","")
					CDL->CDL_DTREG	 = STOD(TRBPCJ1->PCJ_DTREG)
					CDL->CDL_CHCEMB	 = TRBPCJ1->PCJ_CHCEMB
					CDL->CDL_DTCHC	 = STOD(TRBPCJ1->PCJ_DTCHC)
					CDL->CDL_DTAVB	 = STOD(TRBPCJ1->PCJ_DTAVB)
					CDL->CDL_TPCHC	 = TRBPCJ1->PCJ_TPCHC
					CDL->CDL_PAIS	 = TRBPCJ1->PCJ_PAIS
					CDL->(MsUnLock())	
				EndIf	
			Else
				If CDL->(Reclock("CDL",.F.))
					CDL->CDL_INDDOC	 = TRBPCJ1->PCJ_TPDOC
					CDL->CDL_NUMDE	 = STRTRAN(STRTRAN(TRBPCJ1->PCJ_REGDEC,"/",""),"-","")
					CDL->CDL_DTDE	 = STOD(TRBPCJ1->PCJ_DTDE)
					CDL->CDL_NATEXP	 = TRBPCJ1->PCJ_NATEXP
					CDL->CDL_NRREG	 = STRTRAN(STRTRAN(TRBPCJ1->PCJ_NRREG,"/",""),"-","")
					CDL->CDL_DTREG	 = STOD(TRBPCJ1->PCJ_DTREG)
					CDL->CDL_CHCEMB	 = TRBPCJ1->PCJ_CHCEMB
					CDL->CDL_DTCHC	 = STOD(TRBPCJ1->PCJ_DTCHC)
					CDL->CDL_DTAVB	 = STOD(TRBPCJ1->PCJ_DTAVB)
					CDL->CDL_TPCHC	 = TRBPCJ1->PCJ_TPCHC
					CDL->CDL_PAIS	 = TRBPCJ1->PCJ_PAIS
					CDL->(MsUnLock())		
				EndIf
			EndIf
			
		Else
			Aadd(aErros,"Não encontrado o produto '"+Alltrim(TRBPCJ1->PCJ_PROD)+"' da NF '"+Alltrim(TRBPCJ1->PCJ_EMPRE)+"/"+Alltrim(TRBPCJ1->PCJ_FIL)+"-"+Alltrim(TRBPCJ1->PCJ_NF)+"-"+TRBPCJ1->PCJ_SERIE+"' do processo Pibernat '"+Alltrim(TRBPCJ1->PCJ_PROCPB)+"'.")
		EndIf
	Else
		//Aadd(aErros,"Não encontrado a NF '"+Alltrim(TRBPCJ1->PCJ_EMPRE)+"/"+Alltrim(TRBPCJ1->PCJ_FIL)+"-"+Alltrim(TRBPCJ1->PCJ_NF)+"-"+TRBPCJ1->PCJ_SERIE+"' do processo Pibernat '"+Alltrim(TRBPCJ1->PCJ_PROCPB)+"'.")// Alex Borges - 18/09/15 - Chamado 331032
		Aadd(aErros,"Não encontrado a NF '"+Alltrim(TRBPCJ1->PCJ_EMPRE)+"/"+Alltrim(TRBPCJ1->PCJ_FIL)+"-"+Alltrim(TRBPCJ1->PCJ_NF)+"-"+TRBPCJ1->PCJ_SERIE+"' do processo Pibernat '"+Alltrim(TRBPCJ1->PCJ_PROCPB)+"' ref. ao processo '"+Alltrim(TRBPCJ1->PCJ_REFEXP)+"'.")
	EndIf
	
	//Atualiza registro como LIDO
	dbSelectArea("PCJ")
	DbGoTo(TRBPCJ1->R_E_C_N_O_)
	If PCJ->(Reclock("PCJ",.F.))
		PCJ->PCJ_LIDO = 'S'
		PCJ->(MsUnLock())
	EndIf
	
	TRBPCJ1->(dbSkip())	
EndDo
TRBPCJ1->(dbCloseArea())

RpcClearEnv()

Return  


Static Function Errormail

Local _cEOL     := CHR(13)+CHR(10)	 
Local _cHora	:= Time()
Local _cMensag  := ""
Local _cDestina := ""
Local _dData	:= Date()

RpcSetType(03)
RpcSetEnv("01","01")

_cDestina := Alltrim(Getmv("CE_MAILPIB"))
_cMensag := "Foram encontrados os seguintes erros durante a atualização dos dados da Pibernat X Protheus: <br><br>"

For _nI:=1 To Len(aErros)
	_cMensag += aErros[_nI] + "<br>"
Next
_cMensag += "<br>"
_cMensag += "Favor Verificar com a Pibernat. <br><br>"
_cMensag += "--------------------------------------------------------------------------------------------------------<br>"
_cMensag += "Data: " + DtoC(_dData) + " Hora: " + _cHora + _cEOL + "<br>"
_cMensag += "Mensagem gerada automaticamente pelo Gerenciador de Mensagens do Protheus <br>"
_cMensag += "--------------------------------------------------------------------------------------------------------<br>"

If Len(aErros) > 0
	U_EnviaEml(_cDestina,_cDestina,"Erros - Integração PibernatXProtheus",_cMensag,"",.T.)
EndIf

RpcClearEnv()

Return

