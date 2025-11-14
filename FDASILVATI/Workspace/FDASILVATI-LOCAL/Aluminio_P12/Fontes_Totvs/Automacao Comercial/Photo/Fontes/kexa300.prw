#include "rwmake.ch"          // incluido pelo assistente de conversao do AP5 IDE em 18/07/00
#include "kexa300.ch"  
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Kexa300  ³ Autor ³ Marcos Quebralha      ³ Data ³ 21/08/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cadastro de Consorcio                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alteracao³ Fabio - 17/02/03                                           ³±±
±±³          ³ * Nao gravar os campos: E1_PORTADO, E1_AGEDEP e E1_CONTA   ³±±
±±³          ³ para permitir a baixa do titulo pelo FINA040               ³±±
±±³          ³ * Colocar o campo E1_SITUACA = "0" assim como o padrao     ³±±
±±³          ³ para permitir a baixa do titulo pelo FINA040               ³±±
±±³          ³ * Colocar o campo E1_FILORIG=cFilial,E1_FLUXO="S",         ³±±
±±³          ³ E1_OCORREN="01" para manter o conceito do padrao           ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXA300()        // incluido pelo assistente de conversao do AP5 IDE em 18/07/00

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aArea 		:= GetArea()
Local nDias    	:= 0
Local dDataVcto	:= dDatabase
Local cDiaFix  	:= space(2)
Local dDiasPra 	:= space(2)
Local nKoJuros   	:= 0			// TI1469 - PAULO FELIX - 07/10/00 - JUROS DIARIOS POR ATRASO
Local nOp      	:= 0
Local nMoeda      := 1

Private nKoValor 	:= 0
Private nParcel  	:= 0
Private nOpcoes	:= 1
Private aOpcoes	:= {STR001,STR002,STR003}       //Semanal,Quinzenal,Mensal
Private cNomeCli	:= space(40)
Private cNReduz	:= space(40)
Private cLoja    	:= space(02)
Private cCodCli  	:= SPACE(6)
Private cDiaFixo  := Space(2)
Private cDiaspra  := Space(2)
Private cDiaFix2  := Space(2)
Private cNaturez  := GetMv("MV_NATCONS")		//Busca natureza para os titulos de consorcio
Private oDlg

//
// Criacao da Interface
//
@ 201,037 TO 488,577 DIALOG oDlg TITLE STR004                                     // "Consorcio"

@ 005,003 TO 035,262 TITLE STR014                                                 // " Informacoes Gerais "
@ 037,003 TO 074,262 TITLE STR015                                                 // " Dados do Consorcio "
@ 076,003 TO 119,262 TITLE STR016                                                 // " Dados para o agendamento "

@ 013,007 SAY STR017 SIZE 230,08 // "Atraves desta rotina, pode ser gerado agendamento de titulos de consorcio em um periodo "
@ 025,007 SAY STR018 SIZE 230,08 // "pre-determinado. Digite os dados abaixo e clique OK para confirmar."

@ 047,007 SAY STR005    SIZE  50,08 // "Cliente:"
@ 047,048 GET cCodCli   PICTURE "@!" F3 "SA1" VALID VerCli() SIZE  45,10
@ 047,095 GET cLoja     PICTURE "@!" VALID VerLoj() SIZE  15,10
@ 047,112 GET cNomeCli  WHEN .F.     SIZE 147,10

@ 061,007 SAY STR009    SIZE  62,08 // "Data Vencimento Inicial"
@ 060,073 GET dDataVcto PICTURE "99/99/99"    VALID (dDataVcto>=dDataBase) SIZE  44,10

@ 061,125 SAY STR007    SIZE  53,08 // "Valor das parcelas"
@ 060,182 GET nKoValor  PICTURE PesqPict("SE1","E1_VALOR",14,nMoeda) VALID nKoValor > 0 SIZE  76,10  //"@E 99,999,999.99" 

If cPaisLoc <> "BRA"		//Chile e Mexico
	@ 080,007 SAY STR026   SIZE  50,08 
	@ 080,080 GET nMoeda    Picture "@E 9" Valid (nMoeda >=1 .And. nMoeda <= 5) 	SIZE  22,10
EndIf

@ 090,007 SAY STR008    SIZE  72,08 // Numero de parcelas a gerar:
@ 090,080 GET nParcel   Picture "@E 99"       VALID nParcel > 0  SIZE  22,10

@ 102,007 SAY STR020    SIZE  72,08 // Juro Mensal
@ 102,080 GET nKoJuros  Picture "@E 99.99"    VALID nKoJuros >= 0  SIZE  22,10

//@ 085,150 SAY STR010    SIZE  99,09 // Periodicidade para geracao dos titulos
@ 080,150 SAY STR010    SIZE  99,09 // Periodicidade para geracao dos titulos
@ 093,190 RADIO aOpcoes VAR nOpcoes

@ 122,188 BMPBUTTON TYPE 1 ACTION (nOp := 1,IIF(Valtela(),oDlg:End(),nOp := 0))
@ 122,230 BMPBUTTON TYPE 2 ACTION (nOp := 0,oDlg:End())

ACTIVATE DIALOG oDlg CENTERED

IF nOp >  0
   Processa({|| GeraArq(cCodCli,nKoValor,nParcel,cLoja,cNomeCli,cNReduz,nDias,dDataVcto,cDiaFix,dDiaspra,nKoJuros, nOpcoes,nMoeda)})
ENDIF

RestArea(aArea)

Return
**********************************************************
//
// Executa a gravacao dos titulos a receber para o cliente de consorcio
//
STATIC FUNCTION GeraArq(cCodCli, nKoValor, nParcel, cLoja, cNomeCli, cNReduz, ;
                       nDias, dDataVcto, cDiaFix, dDiaspra, nKoJuros, nList,nMoeda)
                       
LOCAL nFor, nGerado
LOCAL cParcAtu
LOCAL lCxEstrang
LOCAL nDecs
  
IF nList == 1
   nDias := 7
ELSEIF nList == 2
   nDias := 14
//ELSEIF nList == 3
//	nDias := 30
END

nGerado  := GetSx8Num("SE1","E1_NUM")
cParcAtu := GetMv("MV_1DUP")		//"A" 

ProcRegua(nParcel)

For nFor := 1 to nParcel

	lCxEstrang := .F.			
	If cPaisLoc <> "BRA" .And. nMoeda > 1			//Chile e Mexico
		lCxEstrang := .T.
		VerifCaixa(nMoeda,xNumCaixa())
	EndIf
	
	nDecs := MsDecimais(nMoeda)	

   IncProc(STR013)                       //Gerando titulos
   
	cParcAtu := If(nFor>1,MaParcela(cParcAtu),IIF(Empty(cParcAtu),"A",cParcAtu))
	
   dbSelectArea("SE1")
   Reclock("SE1",.T.)    
	SE1->E1_FILIAL   := xFilial("SE1")
   SE1->E1_PREFIXO  := "CON"
   SE1->E1_NUM      := nGerado
   SE1->E1_PARCELA  := cParcAtu
   
   // Deixar estas informacoes em branco, assim como o padrao faz
   // para permitir a baixa pelo FINA040
   	//   SE1->E1_PORTADOR := xNumCaixa()
	  	//If !lCxEstrang
		//	SE1->E1_AGEDEP  := "."
		//Else
		//	SE1->E1_AGEDEP  := GetMV("MV_SIMB"+AllTrim(Str(nMoeda)))
		//EndIf	
	   //SE1->E1_CONTA    := "."
   SE1->E1_VENCTO   := DataValida(dDataVcto)
   SE1->E1_VENCREA  := DataValida(dDataVcto)
   SE1->E1_VENCORI  := DataValida(dDataVcto)
   SE1->E1_EMISSAO  := dDataBase
   SE1->E1_EMIS1    := dDataBase
   SE1->E1_CLIENTE  := cCodCli
   SE1->E1_NOMCLI   := cNReduz
   SE1->E1_LOJA     := cLoja
   SE1->E1_TIPO     := "DP"
   SE1->E1_SITUACAO := "0" // " "
   SE1->E1_MOEDA    := nMoeda
   SE1->E1_ORIGEM   := "FINA040"
   SE1->E1_NATUREZA := cNaturez			//"CONSORCIO"
   SE1->E1_FATURA   := nGerado
   If cPaisLoc <> "BRA"    //Chile e Mexico
	   SE1->E1_SALDO		:= Round(IIF(nFor == nParcel, (nKoValor - (ROUND((nKoValor/nParcel), nDecs) * (nParcel - 1))), ROUND((nKoValor/nParcel), nDecs)),nDecs)
	   SE1->E1_VALOR 		:= Round(IIF(nFor == nParcel, (nKoValor - (ROUND((nKoValor/nParcel), nDecs) * (nParcel - 1))), ROUND((nKoValor/nParcel), nDecs)),nDecs)
	   SE1->E1_VLRREAL  	:= Round(IIF(nFor == nParcel, (nKoValor - (ROUND((nKoValor/nParcel), nDecs) * (nParcel - 1))), ROUND((nKoValor/nParcel), nDecs)),nDecs)
	   SE1->E1_VLCRUZ   	:= Round(xMoeda(IIF(nFor == nParcel, (nKoValor - (ROUND((nKoValor/nParcel), nDecs) * (nParcel - 1))), ROUND((nKoValor/nParcel), nDecs)),nMoeda,1,SE1->E1_EMISSAO,nDecs+1),nDecs)
	   SE1->E1_PORCJUR  	:= ROUND((nKoJuros/30), nDecs)
   Else		//Brasil
	   SE1->E1_SALDO    := IIF(nFor == nParcel, (nKoValor - (ROUND((nKoValor/nParcel), 2) * (nParcel - 1))), ROUND((nKoValor/nParcel), 2))
	   SE1->E1_VALOR    := IIF(nFor == nParcel, (nKoValor - (ROUND((nKoValor/nParcel), 2) * (nParcel - 1))), ROUND((nKoValor/nParcel), 2))
	   SE1->E1_VLRREAL  := IIF(nFor == nParcel, (nKoValor - (ROUND((nKoValor/nParcel), 2) * (nParcel - 1))), ROUND((nKoValor/nParcel), 2))
	   SE1->E1_VLCRUZ   := IIF(nFor == nParcel, (nKoValor - (ROUND((nKoValor/nParcel), 2) * (nParcel - 1))), ROUND((nKoValor/nParcel), 2))
	   SE1->E1_PORCJUR  := ROUND((nKoJuros/30), 2)
	Endif   
	SE1->E1_STATUS      :=Iif(SE1->E1_SALDO>0.01,"A","B")
   // Fabio Fongaro 17/02/03
	SE1->E1_FILORIG     := cFilAnt // Informar a filial atual
	SE1->E1_FLUXO       := "S"
	SE1->E1_OCORREN     := "01"

   MsUnLock()
   ConfirmSx8()
   
   //Grava a natureza no SED se nao existir
   //LJ010Naturez()  RAFAEL
   
   //Atualiza saldo das duplicatas do cliente
   AtuSldCli(SE1->E1_CLIENTE,SE1->E1_LOJA,SE1->E1_VALOR)
   
   IF nList == 3 // Mensal
      dDataVcto := OutroMes(dDataVcto,1)
   ELSE
      dDataVcto:= dDataVcto + ndias
   ENDIF
	nGerado	:= IIF(cParcAtu == "Z", GetSx8Num("SE1","E1_NUM"), nGerado)
//   cParcAtu := IIF(cParcAtu == "Z", "A", CHR(ASC(cParcAtu)+1))
   
Next

Return
*********************************************
//
// Verifica se existe o cliente
//
Static Function VerCli()

If cCodCli == "999999"
	If cPaisLoc == "SAL" 	//Troca o nome do cliente para Efectivo somente para El Salvador
	   MsgAlert(STR027)
	Else
	   MsgAlert(If(cPaisLoc<>"GUA",STR023,STR028)) // Guatemala - Consumidor Final / Outros - Cliente Standar
	EndIf
   Return(.f.)
EndIF   

IF cCodCli == LEFT(GetMv("MV_ORCLIPD"),6)
	Return(.F.)
ENDIF

DbSelectarea("SA1")
DbSetorder(1)
If !ExistCpo("SA1")   
   Return(.F.)
Endif

dbSeek(xfilial()+cCodCli)
cLoja     := SA1->A1_LOJA
cNomecli  := SA1->A1_NOME
cNreduz   := SA1->A1_NREDUZ
cDiaFixo  := SA1->A1_DIAFIXO
cDiaspra  := SA1->A1_DIASPRA
cDiaFix2  := SA1->A1_DIAFIX2

/*   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desabilitado porque nao e possivel aplicar os dias fixo ou dias prazo,³
//³ por causa da periodicidade da geracao dos titulos de consorcio, que   ³
//³ pode ser semanal, quinzenal e mensal.											  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

// Se o calculo for por dia fixo, fixo 2 ou dias prazo
If cDiaFixo <> Space(2) .Or. cDiaFix2 <> Space(2) .Or. cDiasPra <> Space(2)   
	If Val(cDiaFixo) # 0 .Or. Val(cDiaFix2) # 0
		If Val(cDiaFixo) >= Day(dDataBase)
			dDatavcto:= CtoD(StrZero(VAL(cDiaFixo),2)+SubStr(DtoC(dDataBase),3,6))
		ElseIf Val(cDiaFix2) >= Day(dDataBase)
			dDatavcto:= CtoD(StrZero(VAL(cDiaFix2),2)+SubStr(DtoC(dDataBase),3,6))
		Else			
			dDatavcto:= CtoD(StrZero(VAL(cDiaFixo),2)+SubStr(DtoC(LastDay(dDataBase)+1),3,6))
		EndIf
	ElseIf Val(cDiasPra) # 0
		dDatavcto:= Datavalida(dDatabase+Val(cDiaspra),.T.)	
	EndIf	
EndIf	
*/

Return(.T.)
***************************
Static Function VerLoj()

Local aArea := GetArea()

DbSelectArea("SA1")
DbSetOrder(1)
If !ExistCpo("SA1",cCodCli+cLoja)
	RestArea(aArea)
	Return(.F.)	
Endif

dbSeek(xfilial()+cCodCli+cLoja)
cNomecli  := SA1->A1_NOME
cNreduz   := SA1->A1_NREDUZ
cDiaFixo  := SA1->A1_DIAFIXO
cDiaspra  := SA1->A1_DIASPRA
cDiaFix2  := SA1->A1_DIAFIX2

Return(.T.)
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Kexa300  ³ Autor ³ Marcos Quebralha      ³ Data ³ 21/08/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cadastro de Consorcio                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico KODAK                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ValTela()

Local aArea := GetArea()

If nKoValor <= 0
	MsgAlert(OemToAnsi(STR024),OemToAnsi(STR000))     //"Valor invalido !"  ###  "ATENCAO"
	RestArea(aArea)
	Return(.F.)	
EndIf

If nParcel <= 0
	MsgAlert(OemToAnsi(STR025),OemToAnsi(STR000))		//"Parcela invalida !"  ###  "ATENCAO"
	RestArea(aArea)
	Return(.F.)	
Endif

RestArea(aArea)

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OutroMes  ºAutor  ³Fabio Fongaro       º Data ³  02/17/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³A partir de uma data, devolve os proximos, n meses          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION OutroMes(_dData,_nX)
       LOCAL _nDia := DAY(_dData)
       LOCAL _nMes := MONTH(_dData)
       LOCAL _nAno := YEAR(_dData)
       LOCAL _cAux := 0
       
       // Calcula o proximo mes
       _nMes += _nX
       WHILE _nMes > 12
             _nAno ++
             _nMes -= 12
       ENDDO
       _cAux    := STRZERO(_nDia,2)+"/"+STRZERO(_nMes,2)+"/"+STRZERO(_nAno,4)
       _dResult := CTOD(_cAux)
RETURN _dResult