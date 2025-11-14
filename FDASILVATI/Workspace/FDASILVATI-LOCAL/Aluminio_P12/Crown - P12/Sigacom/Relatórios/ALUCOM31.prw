#include "rwmake.ch"
#INCLUDE "TOPCONN.CH"
#INCLUDE "Protheus.ch"
#include "Font.ch"
#include "Ap5Mail.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ ALUCOM31 ³ AUTOR ³ Felipe Geraldo (MRC)  ³ DATA ³ 19/10/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Relatorio de Ocorrencias de Recusa de SC				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ SIGACOM - Relatorios - Especificos - Ocorrencia Recusa SC  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ PROJETO A019/09 - Chamado:  254830						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                    				          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUCOM31()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
titulo   := "Oocorrências Recusa de SC"
cDesc1   := "Esse relatorio imprime as ocorrências de recusas de Solicitacçoes"
cDesc2   := "de Compras conforme os parametros definidos"
cDesc3   := ""
cString  := ""
cPerg    := "Z____COM31"
Cabec1   := "FILIAL                 NUM. SC  DATA DA  DATA DA    SOLICITANTE          APROVADOR            RECUSADO               MOTIVO DA RECUSA"
Cabec2   := "                                RECUSA   APROV SC                                             POR"
wnrel    := "ALUCOM31"
Nomeprog := "ALUCOM31"
Tamanho  := "G" //"M"
aReturn  := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
aOrd     := {}
nLastKey := 0
nTipo    := 0
nCntImpr := 0
Li       := 80
m_pag    := 01

ValidPerg()
Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,Nomeprog,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd)

nLastKey := IIf(LastKey()==27,27,nLastKey)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

nLastKey:=IIf(LastKey()==27,27,nLastKey)

If nLastKey == 27
	Return
Endif

nTipo := Iif(aReturn[4]==1,15,18)

RptStatus({|| RunReport()})

If Select("TRBPC4") > 0
	TRBPC4->(dbCloseArea())
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ RunReport³ Autor ³ Felipe Geraldo        ³ Data ³ 19.10.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime relatorio										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport()

//Variaveis Locais
Local _nQtdRegua := BuscaDados() //Busca dos dados na tabela PC4 para impressao
Local _aRetPSW   := {}
Local _aDados    := {}
Local _cEmpAtu   := SM0->M0_CODIGO
Local _cEmpFil   := ""
Local _cDetMot   := ""
Local _cUserSol  := ""
Local _cAprovad  := ""
Local _cUseRec   := ""
Local _nLinha    := 0
Local _nTamDet   := 150

//Monta a regua de processamento
ProcRegua(_nQtdRegua)

dbSelectArea("TRBPC4")
TRBPC4->(dbGoTop())
While TRBPC4->(!Eof())

	//Incrementa a regua
	IncProc("Aguarde a Impressão do Relatório...")
	
	//Zera os campos
	_cEmpFil  := TRBPC4->PC4_FILIAL + "-" + Alltrim(Posicione("SM0",1,_cEmpAtu + TRBPC4->PC4_FILIAL , "M0_FILIAL"))
	_cUserSol := ""
	_cAprovad := ""
	_cUseRec  := ""
	_cDetMot  := ""
	
	//Busca o nome do usuario solicitante
	PSWOrder(1)
	If PSWSeek(TRBPC4->PC4_CODSOL,.T.)
		_aRetPSW := PSWRet(1)
		If Len(_aRetPSW) > 0
			_cUserSol := Alltrim(_aRetPSW[1,2])
		EndIf
	EndIf
	
	//Busca o nome do usuario que recusou a SC
	PSWOrder(1)
	If PSWSeek(TRBPC4->PC4_USEREC,.T.)
		_aRetPSW := PSWRet(1)
		If Len(_aRetPSW) > 0
			_cUseRec := Alltrim(_aRetPSW[1,2])
		EndIf
	EndIf
	
	//Aprovador da SC
	_cAprovad := Iif(!Empty(TRBPC4->PC4_APROSC),Alltrim(TRBPC4->PC4_APROSC),"*Não Liberada*")
	
	//Posiciona registro na PC4
	dbSelectArea("PC4")
	dbSetOrder(1)
	dbGoTo(TRBPC4->NROREC)
	
	//Proxima Pagina
	If Li > 58
        Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		Li := 9
	EndIf
	
	//Impressao
	@ Li,000 PSay Alltrim(_cEmpFil)               //FILIAL 
	@ Li,023 PSay TRBPC4->PC4_NUMSC               //NRO SC
	@ Li,032 PSay STOD(TRBPC4->PC4_DTRECU)        //DATA RECUSA SC
	@ Li,041 PSay STOD(TRBPC4->PC4_DTAPSC)        //DATA APROVACAO SC
	@ Li,052 PSay Alltrim(Substr(_cUserSol,1,20)) //SOLICITANTE DA SC
	@ Li,073 PSay Alltrim(Substr(_cAprovad,1,20)) //APROVADOR DA SC
	@ Li,094 PSay Alltrim(Substr(_cUseRec,1,20))  //QUEM RECUSOU A SC
	@ Li,117 PSay Alltrim(TRBPC4->PC4_DESCMO)     //MOTIVO DA RECUSA DA SC

	//Le o campo Memo
	_nLinha  := MLCount(PC4->PC4_DETMOT,_nTamDet)
	_cDetMot := Memoline(PC4->PC4_DETMOT,_nTamDet,1)

	//Impressao do campo Memo
	If !Empty(_cDetMot)
	
		//Incrementa linha
		Li++
		
		//Verifica se deve ir para proxima pagina
		If Li > 58
	   	    Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			Li := 9
		EndIf
		
		//Imprime primeira linha do campo memo
		@ Li,000 PSAY "Detalhes da Recusa: " + Alltrim(_cDetMot)
	
		//Proximas linhas do campo memo
		For _nI := 2 To _nLinha
		
			//Le a proxima linha do campo memo
			_cDetMot := Memoline(PC4->PC4_DETMOT,_nTamDet,_nI)
			Li++
		
			//Verifica se deve ir para proxima pagina
			If Li > 58
	    	    Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
				Li := 9
			EndIf
			
			//Imprime a proxima linha do campo memo
		  	@ Li,020 PSAY Alltrim(_cDetMot)
			
		Next _nI
    
    EndIf
    
    //Grava informacoes no array para gerar o Excel
    If MV_PAR10 = 1
	   	Aadd( _aDados , { Alltrim(_cEmpFil) , TRBPC4->PC4_NUMSC , STOD(TRBPC4->PC4_DTRECU) , STOD(TRBPC4->PC4_DTAPSC) , Alltrim(_cUserSol) , Alltrim(_cAprovad) ,; 
					      Alltrim(_cUseRec) , Alltrim(TRBPC4->PC4_DESCMO) , Alltrim(PC4->PC4_DETMOT) })
	EndIf
    
	//Incrementa linha
	Li := Li + 2
	
	//Proximo registro
	dbSelectArea("TRBPC4")
	TRBPC4->(dbSkip())

End

//Se gera Excel
If MV_PAR10 = 1
	GeraExcel(_aDados)
EndIf

Set Device to Screen

If aReturn[5] == 1
	Set Printer To
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³BuscaDados³ Autor ³ Felipe Geraldo        ³ Data ³ 19.10.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Busca os dados na tabela PC4								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function BuscaDados()

//Variaveis Locais 
Local _nRet   := 0
Local _cQuery := ""
Local _cEol   := CHR(13)+CHR(10)

If Select("TRBPC4") > 0
	TRBPC4->(dbCloseArea())
EndIf
_cQuery := " SELECT PC4.*,PC4.R_E_C_N_O_ NROREC FROM " + RetSqlName("PC4") + " PC4" + _cEol
_cQuery += " WHERE PC4.D_E_L_E_T_ = ' ' " + _cEol
_cQuery += "  AND PC4_FILIAL >= '" + MV_PAR01 + "'" + _cEol
_cQuery += "  AND PC4_FILIAL <= '" + MV_PAR02 + "'" + _cEol
_cQuery += "  AND PC4_NUMSC  >= '" + MV_PAR03 + "'" + _cEol
_cQuery += "  AND PC4_NUMSC  <= '" + MV_PAR04 + "'" + _cEol
_cQuery += "  AND PC4_DTRECU >= '" + DtoS(MV_PAR05) + "'" + _cEol
_cQuery += "  AND PC4_DTRECU <= '" + DtoS(MV_PAR06) + "'" + _cEol
_cQuery += "  AND PC4_DTAPSC >= '" + DtoS(MV_PAR07) + "'" + _cEol
_cQuery += "  AND PC4_DTAPSC <= '" + DtoS(MV_PAR08) + "'" + _cEol
If !Empty(MV_PAR09)
	_cQuery += " AND PC4_USEREC = '" + MV_PAR09 + "'" + _cEol
EndIf
_cQuery += " ORDER BY PC4_FILIAL , PC4_NUMSC " + _cEol
_cQuery := ChangeQuery(_cQuery)
MemoWrite("\SYSTEM\QUERY\ALUCOM31.SQL",_cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"TRBPC4",.T.,.T.)

dbSelectArea("TRBPC4")
TRBPC4->(dbGoTop())
dbEval( {|| _nRet++ }) 
TRBPC4->(dbGoTop())

Return _nRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³GeraExcel ³ Autor ³ Felipe Geraldo        ³ Data ³ 22.10.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exporta dados para MSExcel								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GeraExcel(_aDados)

//Variaveis locais
Local _aCabec := {}

//Valida se MSExcel esta instalado
If !ApOleClient("MSExcel")
   	MsgAlert("Microsoft Excel não instalado!")
	Return Nil
EndIf
	
//Monta o cabecalho
_aCabec := { "Emp/Filial" , "Nro. SC" , "Data Recusa" , "Data Aprovação" , "Solicitante" , "Aprovador" , "Recusado Por" , "Motivo da Recusa" , "Detalhes da Recusa" }
	
//Abre MSExcel com os dados
DlgToExcel({ { "ARRAY" , , _aCabec , _aDados } }) 

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³VALIDPERG ³ Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica as perguntas incluindo-as caso nao existam		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Generico                                              	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ValidPerg()

//Variaveis Locais
Local _aArea := GetArea()
Local _aRegs := {}

aAdd(_aRegs,{cPerg,"01","Da Filial"       ,"","","MV_CH1","C",2,0,0,"G","","MV_PAR01","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{cPerg,"02","Ate Filial"      ,"","","MV_CH2","C",2,0,0,"G","","MV_PAR02","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{cPerg,"03","Da SC"           ,"","","MV_CH3","C",6,0,0,"G","","MV_PAR03","","","","","","","","","","","","","","","","","","","","","","","","","SC1","","","","",""})
aAdd(_aRegs,{cPerg,"04","Ate SC"          ,"","","MV_CH4","C",6,0,0,"G","","MV_PAR04","","","","","","","","","","","","","","","","","","","","","","","","","SC1","","","","",""})
aAdd(_aRegs,{cPerg,"05","Da Dt Recusa"    ,"","","MV_CH5","D",8,0,0,"G","","MV_PAR05","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{cPerg,"06","Ate Dt Recusa"   ,"","","MV_CH6","D",8,0,0,"G","","MV_PAR06","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{cPerg,"07","Da Dt Aprovacao" ,"","","MV_CH7","D",8,0,0,"G","","MV_PAR07","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{cPerg,"08","Ate Dt Aprovacao","","","MV_CH8","D",8,0,0,"G","","MV_PAR08","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{cPerg,"09","Recusado Por"    ,"","","MV_CH9","C",6,0,0,"G","","MV_PAR09","","","","","","","","","","","","","","","","","","","","","","","","","USR","","","","",""})
aAdd(_aRegs,{cPerg,"10","Exporta Excel?"  ,"","","MV_CHA","N",1,0,0,"C","","MV_PAR10","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","","","","","",""})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualizacao do SX1 com os parametros criados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX1")
dbSetorder(1)
For _i:=1 to Len(_aRegs)
	If !DbSeek(cPerg + _aRegs[_i,2] )
		RecLock("SX1",.t.)
		For _j := 1 to FCount()
			If _j <= Len(_aRegs[_i])
				FieldPut( _j, _aRegs[_i,_j] )
			Endif
		Next
		MsUnlock()
	Endif
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Retorna ambiente original³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(_aArea)

Return()