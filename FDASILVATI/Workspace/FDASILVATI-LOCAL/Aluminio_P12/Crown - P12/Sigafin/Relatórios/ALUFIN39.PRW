#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ALUFIN39 ³ Autor ³ Alex Borges           ³ Data ³ 01/10/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina que exporta em arquivo CSV, Titulos da Fatura a Pagar  ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Chamado 306308	                                    		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista ³  Data  ³Chamado³ Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³       ³                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUFIN39()

If ALLTRIM(SE2->E2_FATURA) <> 'NOTFAT'
	MsgInfo("Este Título não é uma Fatura")
	Return
EndIf

CDIRPAD	 := ""

CCAMINHO := cGetFile(CDIRPAD, "Selecione o diretório para salvar o arquivo CSV...",,,,GETF_RETDIRECTORY+GETF_LOCALHARD+GETF_LOCALFLOPPY+GETF_NETWORKDRIVE)
aCampos := {"E2_FILIAL","E2_PREFIXO","E2_NUM","E2_PARCELA","E2_FORNECE","E2_LOJA","E2_NOMFOR","E2_TIPO","E2_EMISSAO","E2_VENCTO","E2_VALOR","E2_SALDO"}

cNomeRel := CCAMINHO+"ALUFIN39.CSV"

_cQuery := "SELECT E2_FILIAL, E2_PREFIXO, E2_NUM, E2_PARCELA,E2_FORNECE, E2_LOJA, E2_NOMFOR, E2_TIPO, E2_EMISSAO, E2_VENCTO, E2_VALOR, E2_SALDO " 
_cQuery += "  FROM "+ RetSQLName("SE2") 
_cQuery += " WHERE E2_FILIAL = '"+xFilial("SE2")+"' " 
_cQuery += "   AND E2_FATURA = '"+SE2->E2_NUM+"' " 
_cQuery += "   AND E2_TIPOFAT = '"+SE2->E2_TIPO+"' "
_cQuery += "   AND E2_DTFATUR = '"+dTos(SE2->E2_EMISSAO)+"' "
_cQuery += "   AND E2_FATFOR  = '"+SE2->E2_FORNECE+"' "
_cQuery += "   AND E2_FATLOJ  = '"+SE2->E2_LOJA+"' "
_cQuery += "   AND D_E_L_E_T_ <> '*' " 

_cQuery := ChangeQuery(_cQuery)
dbUseArea( .T., "TOPCONN", TcGenQry( ,, _cQuery ), "TMPX", .F., .T. )

nHdl    := fCreate(cNomeRel)
cCabec  := ""

For x :=1 To Len(aCampos)
	DbSelectArea("SX3")
	DbSetOrder(2)
	If dbSeek(aCampos[x])
		cCabec+= ALLTRIM(SX3->X3_TITULO)+";"
    EndIf
Next x	
cCabec += CHR(13)+CHR(10)


If fWrite(nHdl,cCabec,Len(cCabec)) != Len(cCabec)
	If !MsgAlert("Ocorreu um erro na gravacao do arquivo. Continua?","Atencao!")
		Return
	Endif
Else
	Processa({||Export() }, "Gerando Arquivo")
EndIf	


Return

Static Function Export

DbSelectArea("TMPX")
TMPX->(DbGoTop())
While TMPX->(!EOF())

	IncProc( "Exportando dados "+ TMPX->E2_FILIAL+"-"+TMPX->E2_NUM)

	cString := TMPX->E2_FILIAL+";"+ALLTRIM(TMPX->E2_PREFIXO)+";"+ALLTRIM(TMPX->E2_NUM)+";"+ALLTRIM(TMPX->E2_PARCELA)+";"+ALLTRIM(TMPX->E2_FORNECE)+";"+ALLTRIM(TMPX->E2_LOJA)+";"
	cString += ALLTRIM(TMPX->E2_NOMFOR)+";"+ALLTRIM(TMPX->E2_TIPO)+";"+DTOC(STOD(TMPX->E2_EMISSAO))+";"+DTOC(STOD(TMPX->E2_VENCTO))+";"
	cString += Transform(TMPX->E2_VALOR,PesqPict("SE2","E2_VALOR"))+";"+Transform(TMPX->E2_SALDO,PesqPict("SE2","E2_SALDO"))+";"+CHR(13)+CHR(10)
	
	If fWrite(nHdl,cString,Len(cString)) != Len(cString)
		If !MsgAlert("Ocorreu um erro na gravacao do arquivo. Continua?","Atencao!")
			Exit
		Endif
   	Endif
   	TMPX->(dbSkip())
EndDo	                
fClose(nHdl)
TMPX->(dbCloseArea())

If ! ApOleClient( 'MsExcel' )
	MsgAlert('Falha ao Abrir Excel') //
	Return
EndIf
IncProc( "Abrindo Planilha...")		
_oExcelApp := MsExcel():New()
_oExcelApp:WorkBooks:Open( cNomeRel) // Abre uma planilha
_oExcelApp:SetVisible(.T.)

Return 

