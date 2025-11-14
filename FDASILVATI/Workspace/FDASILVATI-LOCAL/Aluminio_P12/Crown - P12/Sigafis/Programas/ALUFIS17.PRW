#include "rwmake.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ALUFIS17 ³ Autor ³ Luis Alberto          ³ Data ³ 21.03.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua backup das tabelas utilizadas no SPED PIS COFINS    ³±±
±±³          ³ Chamado 240.296                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFIS                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ALUFIS17()

_cPerg   := "ALUFIS17"
_fCriaSx1()
_nOpca := 0

	If Substr(SM0->M0_CGC,1,8)='33174335' 
		If SM0->M0_CODIGO ='01' .and. SM0->M0_CODFIL <>'02'
			alert("Para a CEMA, processar na filial Cabreuva ")
			Return
		Endif
	Endif
	
IF pergunte(_cPerg,.t.)
	
	
	
	_oDlg := oSend( MSDialog(), "New", 5, 10, 15, 63,"Backup das Tabelas utilizadas no SPED PIS COFINS",,,.F.,,,,,GetWndDefault(),.F.,,,.F.)
	@ 20,18  SAY "Essa rotina tem a funcao de realizar backup das tabelas utilizadas"
	@ 30,18  SAY "no SPED PIS COFINS, no periodo de: "+dtoc(mv_par01) +" a "+dtoc(mv_par02)+" na pasta c:\bkpfis"
	@ 40,18  SAY "Necessario criar a pasta c:\bkpfis\aluminio\ antes de processar o programa"
	@ 50,18  SAY "ATENCAO: CASO SEJA EXECUTADO O BACKUP MAIS DE UMA VEZ NA"
	@ 60,18  SAY "MESMA DATABASE, OS ARQUIVOS SERAO SOBREPOSTOS!!!"
	
	bOk     := {||_nOpcA := 1, oSend(_oDlg, "End")}
	bCancel := {||_nOpcA := 0, oSend(_oDlg, "End")}
	bInit   := {|| EnchoiceBar(_oDlg, bOk, bCancel) }
	
	oSend( _oDlg, "Activate",,,,.T.,,, bInit )
	
ENDIF

If _nOpca == 0
	Return
EndIf

MsAguarde({|| BkpFIS() },"Aguarde","Este processamento poderá levar alguns minutos...")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³  BKPFIS  ³ Autor ³ Luis Alberto          ³ Data ³ 21.03.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua backup das tabelas em DBF                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamado pela funcao ALUFIS17()    		                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFIS                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function BKPFIS()

Local _cEmp  := SM0->M0_CODIGO
Local _cFil  := SM0->M0_CODFIL
Local _nDir  := MakeDir("C:\BKPFIS\ALUMINIO\" + _cEmp +  "\" + DTOS(ddatabase) + "\")  //DirRemove("<PATH>")
Local _cPath := "C:\BKPFIS\ALUMINIO\" + _cEmp +  "\" + DTOS(ddatabase) + "\"
Local _cUser := Alltrim(cUserName)
Local _aCadastros:={}

If _nDir <> 0
	If !MsgYesNo("Ja existe um backup realizado nessa data. Deseja sobrepor ?" ,"AVISO")
		Return nil
	EndIf
EndIf

If mv_par03 =1  // PIS COFINS
	AAdd(_aCadastros, {'SD1'})
	AAdd(_aCadastros, {'SF1'})
	AAdd(_aCadastros, {'SD2'})
	AAdd(_aCadastros, {'SF2'})
	AAdd(_aCadastros, {'SF3'})
	AAdd(_aCadastros, {'SFT'})
//	AAdd(_aCadastros, {'SA1'})
	AAdd(_aCadastros, {'SA2'})
	AAdd(_aCadastros, {'SA4'})
	AAdd(_aCadastros, {'SAH'})
	AAdd(_aCadastros, {'SF4'})
	AAdd(_aCadastros, {'SE4'})
	AAdd(_aCadastros, {'SED'})
	AAdd(_aCadastros, {'SB1'})
	AAdd(_aCadastros, {'SBM'})
	AAdd(_aCadastros, {'SN1'})
	AAdd(_aCadastros, {'SN3'})
	AAdd(_aCadastros, {'SW2'})
	AAdd(_aCadastros, {'SW3'})
	AAdd(_aCadastros, {'SW6'})
	AAdd(_aCadastros, {'SW7'})
	AAdd(_aCadastros, {'SW8'})
	AAdd(_aCadastros, {'SW9'})
	AAdd(_aCadastros, {'SWN'})
	AAdd(_aCadastros, {'SE1'})
	AAdd(_aCadastros, {'SE2'})
	AAdd(_aCadastros, {'SE5'})
	AAdd(_aCadastros, {'CDA'})
	AAdd(_aCadastros, {'SF9'})
	AAdd(_aCadastros, {'SFA'})
	AAdd(_aCadastros, {'CDH'})
	AAdd(_aCadastros, {'CDP'})
	AAdd(_aCadastros, {'SEH'})
	AAdd(_aCadastros, {'SEI'})
	AAdd(_aCadastros, {'SYD'})
Else  //FCONT
	AAdd(_aCadastros, {'CT1'})
	AAdd(_aCadastros, {'CT2'})
Endif	

DBSelectArea("SX2")
DbSetOrder(1)
For _nI:=1 to Len(_aCadastros)
	
	DBSelectArea("SX2")
	DbSetOrder(1)
	DbSeek(_aCadastros[_nI,1])
	
	_cArqDes := _cPath + ALLTRIM(SX2->X2_ARQUIVO) + '.dbf'
	
	_cQuery  := "SELECT * "
	If mv_par03=1 //Tabelas PIS COFINS
		If SUBSTR(SX2->X2_CHAVE,1,3) ='SD1'
			_cQuery  += "FROM " + SX2->X2_ARQUIVO + " WHERE " +  " D_E_L_E_T_ <> '*' "
			_cQuery  += " AND D1_DTDIGIT BETWEEN '" + DTOS(MV_PAR01) + "' AND '" + DTOS(MV_PAR02) + "'"
		ElseIf SUBSTR(SX2->X2_CHAVE,1,3) ='SD2'
			_cQuery  += "FROM " + SX2->X2_ARQUIVO + " WHERE " +  " D_E_L_E_T_ <> '*' "
			_cQuery  += " AND D2_EMISSAO BETWEEN '" + DTOS(MV_PAR01) + "' AND '" + DTOS(MV_PAR02) + "'"
		ElseIf SUBSTR(SX2->X2_CHAVE,1,3) ='SF1'
			_cQuery  += "FROM " + SX2->X2_ARQUIVO + " WHERE " +  " D_E_L_E_T_ <> '*' "
			_cQuery  += " AND F1_DTDIGIT BETWEEN '" + DTOS(MV_PAR01) + "' AND '" + DTOS(MV_PAR02) + "'"+" AND F1_ESPECIE <>'5aVIA' "
		ElseIf SUBSTR(SX2->X2_CHAVE,1,3) ='SF2'
			_cQuery  += "FROM " + SX2->X2_ARQUIVO + " WHERE " +  " D_E_L_E_T_ <> '*' "
			_cQuery  += " AND F2_EMISSAO BETWEEN '" + DTOS(MV_PAR01) + "' AND '" + DTOS(MV_PAR02) + "'"
		ElseIf SUBSTR(SX2->X2_CHAVE,1,3) ='SF3'
			_cQuery  += "FROM " + SX2->X2_ARQUIVO + " WHERE " +  " D_E_L_E_T_ <> '*' "
			_cQuery  += " AND F3_ENTRADA BETWEEN '" + DTOS(MV_PAR01) + "' AND '" + DTOS(MV_PAR02) + "' AND F3_OBSERV='NF CANCELADA' "+" AND F3_ESPECIE <>'5aVIA' "
		ElseIf SUBSTR(SX2->X2_CHAVE,1,3) ='SFT'
			_cQuery  += "FROM " + SX2->X2_ARQUIVO + " WHERE " +  " D_E_L_E_T_ <> '*' "
			_cQuery  += " AND FT_ENTRADA BETWEEN '" + DTOS(MV_PAR01) + "' AND '" + DTOS(MV_PAR02) + "' AND FT_OBSERV='NF CANCELADA'"
		ElseIf SUBSTR(SX2->X2_CHAVE,1,3) ='SE1'
			_cQuery  += "FROM " + SX2->X2_ARQUIVO + " WHERE " +  " D_E_L_E_T_ <> '*' "
			_cQuery  += " AND E1_EMISSAO BETWEEN '" + DTOS(MV_PAR01) + "' AND '" + DTOS(MV_PAR02) + "'"
		ElseIf SUBSTR(SX2->X2_CHAVE,1,3) ='SE2'
			_cQuery  += "FROM " + SX2->X2_ARQUIVO + " WHERE " +  " D_E_L_E_T_ <> '*' "
			_cQuery  += " AND E2_EMIS1 BETWEEN '" + DTOS(MV_PAR01) + "' AND '" + DTOS(MV_PAR02) + "'"
		ElseIf SUBSTR(SX2->X2_CHAVE,1,3) ='SE5'
			_cQuery  += "FROM " + SX2->X2_ARQUIVO + " WHERE " +  " D_E_L_E_T_ <> '*' "
			_cQuery  += " AND E5_DATA BETWEEN '" + DTOS(MV_PAR01) + "' AND '" + DTOS(MV_PAR02) + "'"
    	Else
			_cQuery  += "FROM " + SX2->X2_ARQUIVO + " WHERE " +  " D_E_L_E_T_ <> '*' "
		Endif
	Else  //Tabelas FCONT
		If SUBSTR(SX2->X2_CHAVE,1,3) ='CT2'
			_cQuery  += "FROM " + SX2->X2_ARQUIVO + " WHERE " +  " D_E_L_E_T_ <> '*' "
			_cQuery  += " AND CT2_DATA BETWEEN '" + DTOS(MV_PAR01) + "' AND '" + DTOS(MV_PAR02) + "'"
    	Else
			_cQuery  += "FROM " + SX2->X2_ARQUIVO + " WHERE " +  " D_E_L_E_T_ <> '*' "
		Endif
	Endif
	_cQuery  := ChangeQuery(_cQuery)
	DBUseArea(.T., "TOPCONN", TCGENQRY(,,_cQuery), "TCQ", .F.)
	DBSelectArea(SUBSTR(SX2->X2_ARQUIVO,1,3))
	
	_aStruct := dbStruct()
	_cArqOri := Criatrab(Nil,.F.)
	MsCreate(_cArqOri, dbStruct(), 'DBFCDXADS')
	DBUseArea(.T., "DBFCDXADS",_cArqOri,"TRB",.t.,.f.)
	
	DbSelectArea("TCQ")
	DbGotop()
	While !Eof()
		
		If mv_par03=1 //Tabelas PIS COFINS
    	    If  SUBSTR(SX2->X2_CHAVE,1,3) ='SD1'
        	    If  TCQ->D1_FILIAL ='02'
	        	    _cEspecie := GetAdvFVal("SF1","F1_ESPECIE",XFILIAL("SF1")+TCQ->D1_DOC+TCQ->D1_SERIE+TCQ->D1_FORNECE+TCQ->D1_LOJA,1,"")
    	        	If _cEspecie = '5aVIA'
						DbSelectArea("TCQ")
						dbskip()
						Loop
    		        Endif
    			Endif 
	        Endif
	    Endif
		RecLock("TRB",.T.)
		
		For _n := 1 to Len(_aStruct)
			
			_TrbCampo := _aStruct[_n,1]
			_TcqCampo := "TCQ->" + _aStruct[_n,1]
			
			If _aStruct[_n,2] <> "D"
				TRB->&_TrbCampo := &_TcqCampo
			Else
				_dStruct := CTOD(SUBSTR(&_TcqCampo,7,2) + "/" + SUBSTR(&_TcqCampo,5,2) + "/" + SUBSTR(&_TcqCampo,1,4))
				TRB->&_TrbCampo := _dStruct
			EndIf
			
		Next
		
		MsUnlock()
		
		DbSelectArea("TCQ")
		DbSkip()
		
	End
	
	DBSelectArea("TRB")
	DBGotop()
	
	__CopyFile(Alltrim(_cArqOri)+'.dbf',_cArqDes)
	
	DbSelectArea("TCQ")
	DbCloseArea()
	DbSelectArea("TRB")
	DbCloseArea()
	
	Ferase(_cArqOri+".DBF")         // Elimina arquivos de Trabalho
	Ferase(_cArqOri+OrdBagExt())    // Elimina arquivos de Trabalho
	
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo texto e atuliaza com o nome do usuario ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Private _cArqTxt := _cPath + "BKPFIS.TXT"
Private _nHdl    := fCreate(_cArqTxt)
Private _cEOL    := "CHR(13)+CHR(10)"

If Empty(_cEOL)
	_cEOL := CHR(13)+CHR(10)
Else
	_cEOL := Trim(_cEOL)
	_cEOL := &_cEOL
Endif

_cCpo	:= _cUser
_cCpo	+=	_cEol

fWrite(_nHdl,_cCpo,Len(_cCpo))
fClose(_nHdl)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FCRIASX1  ºAutor  ³ALBERTO             º Data ³  27/01/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function _fCriaSx1()
	Local	lRet		:=	.T.
	Local	aHelpPor	:=	{}
	Local	aHelpEng	:=	{}
	Local	aHelpSpa	:=	{}
	Aadd (aHelpPor, "Informar o periodo inicial")	
    PutSx1(_cPerg,"01","Periodo de ?"     ,"","","MV_CH1","D",8,0,0,"G","","","","","MV_PAR01","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)	
	aHelpPor	:=	{}
	aHelpEng	:=	{}
	aHelpSpa	:=	{}
	Aadd (aHelpPor, "Informar o periodo final  ")	
	Aadd (aHelpPor, "")	                               
	PutSx1(_cPerg,"02","Periodo ate ?","","","MV_CH2","D",8,0,0,"G","","","","","MV_PAR02","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
    PutSx1(_cPerg,"03","Tabelas     ?","","","mv_ch3","N",01,0,0,"C","","   ","","","mv_par03","PIS COFINS","","","","FCONT","","","","","","","","","","","",{"",""},{},{})

Return

