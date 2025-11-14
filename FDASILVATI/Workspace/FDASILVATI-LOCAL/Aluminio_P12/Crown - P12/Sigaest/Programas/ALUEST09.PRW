#include "Protheus.ch"                               

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ALUEST09 ³ Autor ³ Luis Alberto          ³ Data ³ 14/10/2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para gerar etiquetas ref. as notas de remessa para    ³±±
±±³          ³ on site originarias de armazem externo.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ALUEST09                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Depto. Comercial                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges   ³28/06/17³ Chamado 362811. Ajuste layout Protheus 12       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±  
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUEST09()

Local _cFiltraNF
Local _aCores := {}

PRIVATE _aIndexNF	:= {}
PRIVATE _bFilNFBrw := {|| Nil}
PRIVATE _cXFiltraNF

PRIVATE aRotina := {{OemToAnsi("Pesquisar"),"AxPesqui",   0 , 1},;              //"Pesquisar"
				   	{OemToAnsi("Consulta Etiqueta"),"u_EST09Etiq",  0 , 2},; //"Consulta nota fiscal"
				   	{OemToAnsi("Incluir Etiqueta"),"u_EST09Etiq",  0 , 3},;     //"Incluir etiqueta"
					{OemToAnsi("Excluir Etiqueta"),"u_EST09Etiq",  0 , 4},;      //"Excluir etiqueta"
					{OemToAnsi("Legenda"),"u_EST09Leg",  0 , 5}}                //"Legenda"

PRIVATE _cCadastro := OemToAnsi("Gravacao de etiqueta on site originarias de armazem externo") 
PRIVATE _cCodOnS := " "

_cPerg   := "ALUEST09"
AJUSTASX1()
If pergunte(_cPerg,.T.)
	_cAlias  := GetArea()
    _cCodOns := MV_PAR01
    
	dbSelectArea("SF2")
	dbSetOrder(1)
	 If mv_par02 = 1 //Mostra todas as notas de remessa para on site originarias de armazem externo.
		_cFiltraNF := 'F2_FILIAL=="'+xFilial("SF2")+'"' + ' .And. F2_A_DEPF $ "E/T" ' +' .and. F2_CLIENTE =="'+SUBSTR(_cCodOnS,1,6)+'" .And. F2_LOJA =="'+SUBSTR(_cCodOnS,7,2)+'"'
    Elseif mv_par02 = 2 //Mostra somente as notas ainda nao recebidas no dep.on site (em transito)
		_cFiltraNF := 'F2_FILIAL=="'+xFilial("SF2")+'"' + ' .And. F2_A_DEPF == "T" ' +' .and. F2_CLIENTE =="'+SUBSTR(_cCodOnS,1,6)+'" .And. F2_LOJA =="'+SUBSTR(_cCodOnS,7,2)+'"'
    Endif

	_bFilNFBrw := {|| FilBrowse("SF2",@_aIndexNF,@_cFiltraNF) }
	Eval(_bFilNFBrw)
		
	   Aadd(_aCores,{"F2_A_DEPF == 'E'",'BR_VERMELHO'}) //Nota fiscal originaria de armazem externo já recebido no deposito on site
	   Aadd(_aCores,{"F2_A_DEPF == 'T'",'BR_VERDE'})  //Nota fiscal originaria de armazem externo em transito
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Endereca a funcao de BROWSE                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	mBrowse( 6, 1,22,75,"SF2",,,,,,_aCores)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Finaliza o uso da funcao FilBrowse e retorna os indices padroes.       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
	EndFilBrw("SF2",_aIndexNF)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Restaura a condicao de Entrada                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SF2")
	dbSetOrder(1)
	dbClearFilter()
	
	RestArea(_cAlias)
Endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³EST09Etiq ³ Rev.  ³Luis Alberto           ³ Data ³ 14.10.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Programa para gravacao das etiquetas                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Alias do Arquivo                                     ³±±
±±³          ³ExpN2: Numero do Registro                                   ³±±
±±³          ³ExpN3: Opcao                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function EST09Etiq(cAlias,nReg,_nOpcx)

Local _aCampos	:= {}
Local _aAltera	:= {}
Local _aEntid	:= {}

Local _cArq	
Local cValid

Local _nOpca			:= 0
Local _nCont

Local _oGetDb
Local _oFnt
Local _oTpSald
Local _oQtdTot
Local _cNota
Local _sSerie

Private _oDlg
Private aTela		:= {}
Private aGets		:= {}
Private aHeader	:= {}
Private _nTotLataN 	:= 0 //Total latas nota fiscal
Private _nTotLataP	:= 0 //Total latas pallet
Private _nTotPalN 	:= 0 //Total pallets nota fiscal
Private _nTotPalP	:= 0 //Total pallets etiqueta
Private _oTotLataN 
Private _oTotLataP                      
Private _oTotPalN 
Private _oTotPalP                      
Private _cCodPro  := " "

Private	_nQtdFal := CriaVar("PB5_QTDFAL") // Quantidade Faltantes
Private	_nQtdQrm := Criavar("PB5_QTDQRM") // Quantidade QRM
Private	_nQtdAma := CriaVar("PB5_QTDAMA") // Quantidade Amassadas
Private _nQtdSal := CriaVar("PB5_SALDO")
Private _nQtdOri := CriaVar("PB5_QTDORI")
Private _nQtdMin := CriaVar("PB5_QTDORI")

dbSelectArea("SX3")
dbsetOrder(2)
dbSetOrder(1)

dbSelectArea("SF2")
_cNota   := SF2->F2_DOC
_cSerie  := SF2->F2_SERIE

If _nOpcx = 3 .and. SF2->F2_A_DEPF =='E'
   Alert("Nota fiscal já recebida")
   Return
Elseif _nOpcx = 4 .and. SF2->F2_A_DEPF =='T'
   Alert("Nota fiscal em transito.Etiquetas não podem ser excluidas.")
   Return
Endif

_aCampos := U_ALU09Head(@_aAltera,_nOpcx)
U_ALU09Cria(_aCampos,@_cArq)
U_ALU09Carr(_nOpcX,_cCodOns,_cNota,_cSerie)

//Localiza o produto da nota
dbSelectArea("SD2")
dbsetorder(3) // D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD
Dbseek(xfilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE)
//Tes que define se trata de uma operacao de remessa para on site originaria de um armazem externo
_cTESONSI := GetMv("CE_TESONSI")  
_cDescPro := " "
While !eof()  .and. xfilial("SD2")+SD2->D2_DOC+SD2->D2_SERIE == SF2->F2_FILIAL+SF2->F2_DOC+SF2->F2_SERIE
   If SD2->D2_TES $ _cTESONSI
      _cCodPro := SD2->D2_COD
      _cDescPro := SUBSTR(GetAdvFVal("SB1","B1_DESC",XFILIAL("SB1")+SD2->D2_COD,1," "),1,100)
      _nQtdPall := GetAdvFVal("SB5","B5_QPA",XFILIAL("SB5")+SD2->D2_COD,1,0)
	  _nTotLataN:=SD2->D2_QUANT  
      _nQtdOri  :=SD2->D2_QUANT                           
      If _nQtdPall>0
		  _nTotPalN  :=Round(SD2->D2_QUANT  / _nQtdPall,0)
      Endif
      If _nOpcx ==3 //Inclusao 
	      _nQtdFal  := 0
    	  _nQtdAma  := 0
	      _nQtdQRM  := 0
      Else
          dbselectarea("PB5")
          dbsetorder(2)
          dbseek(xfilial("PB5")+_cCodOns+SF2->F2_DOC+SF2->F2_SERIE)
	      _nQtdFal  := PB5->PB5_QTDFAL
    	  _nQtdAma  := PB5->PB5_QTDAMA
	      _nQtdQRM  := PB5->PB5_QTDQRM
      Endif
	  _nQtdSal  := _nQtdOri - _nQtdFal - _nQtdAma - _nQtdQRM 
      exit
   Endif
   dbskip()
Enddo


DEFINE MSDIALOG _oDlg TITLE OemToAnsi("Recebimento etiquetas") From 9,0 To 40,120 OF oMainWnd    //32,80
// Alex Borges - 28/06/17
	DEFINE FONT _oFnt	NAME "Arial" Size 10,15

	@ 30, 007  	SAY OemToAnsi("Nota Fiscal: "+_cNota) PIXEL				
	
	@ 30, 090 	Say OemToAnsi("Serie: "+_cSerie) PIXEL  			//"Descricao: "

	@ 30, 120  	SAY OemToAnsi("Produto: "+_cCodPro+"-"+_cDescPro) PIXEL				

	@ 40, 007  	SAY OemToAnsi("Qtde Faltante: ") PIXEL				
	@ 40, 047	MSGET _nQtdFal Picture "@E 999,999.999"  VALID _fCalcSal() SIZE 070,08 When (_nOpcx == 3) OF _oDlg PIXEL

	@ 40, 130  	SAY OemToAnsi("Qtde Amassada: ") PIXEL				
	@ 40, 170	MSGET _nQtdAma Picture "@E 999,999.999"  VALID _fCalcSal() SIZE 070,08 When (_nOpcx == 3) OF _oDlg PIXEL

	@ 40, 250  	SAY OemToAnsi("Qtde QRM: ") PIXEL				
	@ 40, 290	MSGET _nQtdQRM Picture "@E 999,999.999"  VALID _fCalcSal() SIZE 070,08 When (_nOpcx == 3) OF _oDlg PIXEL

	@ 40, 370  	SAY OemToAnsi("Saldo: ") PIXEL				
	@ 40, 390	SAY _nQtdSal Picture "@E 999,999.999" SIZE 070,08  OF _oDlg PIXEL FONT _oFnt COLOR CLR_HBLUE

	_oGetDB := 	MSGetDB():New(056, 005, 130, 315, _nOpcx,"U_ALU09LOK()",;
				"U_ALU09TOk(_nOpcx)", ,.t.,_aAltera,,.t.,,"TRAB",,,,,,,IIF(_nOpcx=3,"U_ALU09DEL()",))

	@149,010	 	SAY OemToAnsi("Qtde Latas Nota") PIXEL	
	@149,050	 	SAY _oTotLataN VAR _nTotLataN Picture "999.999" OF _oDlg PIXEL FONT _oFnt COLOR CLR_HBLUE
	@149,150		SAY OemToAnsi("Qtde Latas Etiquetas") PIXEL	
	@149,200		SAY _oTotLataP VAR _nTotLataP Picture "999.999" OF _oDlg PIXEL FONT _oFnt COLOR CLR_HBLUE

	@159,010	 	SAY OemToAnsi("Qtde Pallets Nota") PIXEL	
	@159,050	 	SAY _oTotPalN VAR _nTotPalN Picture "999" OF _oDlg PIXEL FONT _oFnt COLOR CLR_HBLUE
	@159,150		SAY OemToAnsi("Qtde Pallets Etiquetas") PIXEL	
	@159,200		SAY _oTotPalP VAR _nTotPalP Picture "999" OF _oDlg PIXEL FONT _oFnt COLOR CLR_HBLUE
	@142,005 TO 170,315 LABEL OemToAnsi("Total") OF _oDlg PIXEL COLOR CLR_RED		// Totais Rateados

	ACTIVATE MSDIALOG _oDlg ON INIT EnchoiceBar(_oDlg,;
				{||_nOpca:=1,if(U_ALU09TOK(_nOpcx),_oDlg:End(),_nOpca := 0)},;
				{||_nOpca:=2,_oDlg:End()}) VALID _nOpca != 0 CENTERED

IF _nOpcA == 1
	Begin Transaction
		U_ALU09Grava(_cNota,_cSerie,_nOpcx,_nQTdfal,_nQtdAma,_nQtdQRM)
        _nOpca:=0
	End Transaction	
ENDIF
dbSelectArea(cAlias)

DbSelectArea( "TRAB" )
DbCloseArea()
If Select("_cArq") = 0
	FErase(_cArq+GetDBExtension())
EndIf

dbSelectArea("PB5")
dbSetOrder(1)

dbSelectArea("SF2")
dbSetOrder(1)

Return _nOpca

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ALU09Head ³ Autor ³ Alberto               ³ Data ³ 14.10.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta aHeader                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aCampos                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ALU09HEAD(aAltera)                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = Matriz com campos alteraveis                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function ALU09HEAD(_aAltera,_nOpcx)

Local _aSaveArea:= GetArea()
Local _aFora		:= {"PB5_NFORI","PB5_SERORI","PB5_DTORI"} 
Local _aCampos	:= {}

PRIVATE _nUsado := 0

// Montagem da matriz aHeader									
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("PB5")
While !EOF() .And. (x3_arquivo == "PB5")
	If 	x3Uso(x3_usado) .and. cNivel >= x3_nivel
		If Ascan(_aFora,Trim(X3_CAMPO)) <= 0
			_nUsado++
//			If Alltrim(x3_campo) $ "PB5_QTDORI"
//				AADD(aHeader,{ TRIM(X3Titulo()), x3_campo, x3_picture,;
//								x3_tamanho, x3_decimal, x3_valid,;
//								x3_usado, x3_tipo, , x3_context } )
//            ENDIF
			If Alltrim(x3_campo) $ "PB5_CODETI"
				AADD(aHeader,{ TRIM(X3Titulo()),;
									x3_campo,;
									x3_picture,;
								    x3_tamanho,;
								    x3_decimal,;
								    "U_ALU09VALID()",; //x3_validr
								    x3_usado,;
								    x3_tipo, ,;
								    x3_context,;
								    x3_cbox,;
								    x3_relacao,.t.," ", } )
            ENDIF
            If _nOpcx = 3 //Inclusao
				If Alltrim(x3_campo) $ "PB5_CODETI"
					Aadd(_aAltera,Trim(X3_CAMPO))
				EndIf
            Endif
		EndIF
	EndIF
	aAdd( _aCampos, { SX3->X3_CAMPO, SX3->X3_TIPO, SX3->X3_TAMANHO,;
						 SX3->X3_DECIMAL,X3_VALID,X3_USADO,X3_TIPO,, } )
	dbSkip()
EndDO

Aadd(_aCampos,{"PB5_FLAG","L",1,0})

RestArea(_aSaveArea)

Return _aCampos
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ALU09Cria ³ Autor ³ Alberto               ³ Data ³ 14.10.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria arquivo temporario para GetDb                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ALU09Cria(aCampos,cArq)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = Matriz com campos a serem criados no TMP           ³±±
±±³          ³ ExpC1 = Nome do arquivo                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function ALU09Cria(_aCampos,_cArq)

Local _cChave 
Local _aSaveArea := GetArea()

_cChave 	:= "PB5_CODETI"
_cArq		:= CriaTrab(_aCampos,.t.)

dbUseArea(.t.,,_cArq,"TRAB",.f.,.f.)

RestArea(_aSaveArea)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ALU09Carr ³ Autor ³ Alberto               ³ Data ³ 14.10.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Carrega dados para GetDB                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ALU09Carr(_nOpcx)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Opcao do Menu                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function ALU09Carr(_nOpcx,_cCodOns,_cNota,_cSerie)

Local _aSaveArea:= GetArea()
Local _cAlias	:= "PB5"
Local _nPos
Local _nCont
Local _cOldFiltro:=""
If _nOpcx != 3						// Visualizacao / Alteracao / Exclusao
	_cOldFiltro:=PB5->(DBFILTER())
	dbSelectArea("PB5")
	dbClearFilter()
	dbSetOrder(2) // PB5_CODONS+PB5_NFORI+PB5_SERORI
 	If dbSeek(xFilial("PB5")+_cCodOns+_cNota+_cSerie)
		While !Eof() .And. PB5->PB5_FILIAL == xFilial("PB5") .And.;
			PB5->PB5_CODONS== _cCodoNs .and. PB5->PB5_NFORI == _cNota .and. PB5->PB5_SERORI = _cSerie
			dbSelectArea("TRAB")
			dbAppend()
			For _nCont := 1 To Len(aHeader)
				_nPos := FieldPos(aHeader[_nCont][2])
				If (aHeader[_nCont][08] <> "M" .And. aHeader[_nCont][10] <> "V" )
					FieldPut(_nPos,(_cAlias)->(FieldGet(FieldPos(aHeader[_nCont][2]))))
				EndIf
			Next _nCont
			TRAB->PB5_FLAG := .F.
			_nTotLataP += PB5->PB5_QTDORI 
		    _nQtdPall := GetAdvFVal("SB5","B5_QPA",XFILIAL("SB5")+PB5->PB5_CODPRO,1,0)
            If _nQtdPall >0
				_nTotPalP  += Round(PB5->PB5_QTDORI  / _nQtdPall,0)
            Endif
			dbSelectArea("PB5")
			dbSkip()
		EndDo
	EndIf
	dbSelectArea("PB5")
	Set Filter to &(_cOldFiltro)
Else
	dbSelectArea("TRAB")
//	dbAppend()
	For _nCont := 1 To Len(aHeader)
		If (aHeader[_nCont][08] <> "M" .And. aHeader[_nCont][10] <> "V" )
			_nPos := FieldPos(aHeader[_nCont][2])
			FieldPut(_nPos,CriaVar(aHeader[_nCont][2],.T.))
		EndIf
	Next _nCont
	TRAB->PB5_FLAG 	:= .F.
EndIf

dbSelectArea("TRAB")
dbGoTop()

RestArea(_aSaveArea)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ALU09LOK  ³ Autor ³ Alberto               ³ Data ³ 14.10.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Linha da Getdados -> Linha OK                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ALU09Lok()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T./.F.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function ALU09LOK(_nOpcx)

Local _lRet := .T.

If _nOpcx = 3 .OR. INCLUI // Inclusao
	If !TRAB->PB5_FLAG
		If Empty(TRAB->PB5_CODETI) 
	        Alert("Preencher o campo Cod.Etiqueta")
			_lRet := .F.
		EndIf	
	    //Verificar se a etiqueta existe na tabela TRAB(Tabela temporaria inclusao etiquetas)
	    Dbselectarea("TRAB")
   		_nRecTrab:= recno() 
	   	_nCodeti := TRAB->PB5_CODETI
    	dbgotop()
	   	While !eof()
		    If TRAB->PB5_CODETI ==_nCodeti .and. _nRecTrab <> recno() .AND. !TRAB->PB5_FLAG
   			    Alert("Etiqueta invalida.Etiqueta "+TRAB->PB5_CODETI+" já incluida no recebimento da nota")
				_lRet := .F.
			    dbgoto(_nRecTrab)
		    Endif
    	    dbskip()
	    Enddo
    	dbgoto(_nRecTrab)
	EndIf
Elseif _nOpcx = 4 // Exclusao
        _cStatus := GetAdvFVal("PB5","PB5_STATUS",XFILIAL("PB5")+_cCodOnS+TRAB->PB5_CODETI,1," ")
		If _cStatus <>'E' // Se a etiqueta nao estiver com o status de estoque nao pode ser excluida
    	    Alert("Etiqueta "+TRAB->PB5_CODETI+" nao pode ser excluida pois não está com o status 'ESTOQUE'")
			_lRet := .F.
		EndIf
Endif
	
Return _lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ALU09TOK  ³ Autor ³ Alberto               ³ Data ³ 14.10.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Getdados -> TUDO OK                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function ALU09TOk(_nOpcx)

Local _aSaveArea := GetArea()
Local _lRet  	:= .T.
Local _nTotQtd	:= 0 
Local _aTamQtd	:= TAMSX3("PB5_QTDORI")
Local _nDecQtd	:= _aTamQtd[2]

dbSelectArea("TRAB")
dbGotop()
_nQtdMin :=0

While !Eof()
	If !TRAB->PB5_FLAG
        If _nQTdMin = 0
           _nQtdMin := GetAdvFVal("CB0","CB0_QTDE",XFILIAL("CB0")+TRAB->PB5_CODETI,1,0)
        Endif
		If !U_ALU09LOK(_nOpcx)
			_lRet := .F.
			Exit
		EndiF
   EndIf
   dbSkip()
EndDo

_nTotLataN	:= Round(_nTotLataN,3)
_nTotLataP	:= Round(_nTotLataP,3)
_nTotQtd	:= Round(_nTotQtd,_nDecQtd)

If _nOpcx = 3 // Inclusao
	If _lRet
		IF (_nTotLataN <> _nTotLataP )
	        Alert("Qtde de lata da nota diferente da qtde de latas das etiquetas digitadas.")
			_lRet := .F.
		EndIF
		
	If _lRet
		If _nTotPalN	<> _nTotPalP
	        Alert("Qtde de pallets da nota diferente da qtde de pallets das etiquetas digitadas.")
			_lRet := .F.
		EndIf	
	EndIf
	EndIf
	
	If _lRet
		_nQtdInf := 0
		_nQtdSal := _nQtdOri - _nQtdFal - _nQtdAma - _nQtdQRM 
		
		If _nQtdSal < 0
			MsgStop("Saldo "+Str(_nQtdSal,12,3)+" Não pode ser negativo!!!","Atenção!!!","Atenção!!!")
			_lRet:=.F.
		EndIf
		
		_nQtdInf := _nQtdFal + _nQtdAma + _nQtdQRM
		
		If _nQtdInf > _nQtdMin
			MsgStop("Faltantes/Amassadas/Qrm "+Str(_nQtdInf,12,3)+" Não pode ser superior ao menor Pallet!!!","Atenção!!!","Atenção!!!")
			_lRet:=.F.
		endif
		
	Endif	
Endif
RestArea(_aSaveArea)

Return _lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ALU09Del   ³ Autor ³ Alberto              ³ Data ³ 14/10/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Altera valores totais quando deleta linha                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ALU09Del()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Generico                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function ALU09Del()

Local _aSaveArea := GetArea()
Local _nReg
Local _cCampoET := "TRAB->(PB5_CODETI)"

If INCLUI //.Or. ALTERA
	_nTotLataP := 0
	dbSelectArea("TRAB")
	_nReg := Recno()
	dbGoTop()
	While !Eof()   
		If !TRAB->PB5_FLAG
			If !Empty(&_cCampoET)
			    _nQtdEtq := GetAdvFVal("CB0","CB0_QTDE",XFILIAL("CB0")+TRAB->PB5_CODETI,1,0)
				_nTotLataP += _nQtdEtq
			    _nQtdPall := GetAdvFVal("SB5","B5_QPA",XFILIAL("SB5")+CB0->CB0_CODPRO,1,0)
    	        If _nQtdPall >0
					_nTotPalP  :=  Round(_nTotLataP / _nQtdPall,0)
	            Endif
			EndIf	
		EndIf
		dbSkip()
	EndDo	
	dbGoto(_nReg)

	If TRAB->PB5_FLAG		// Registro deletado -> eh o contrario pois pressionou <DEL> e o arquivo ainda esta com Flag trocado
		If !Empty(&_cCampoET)
		    _nQtdEtq := GetAdvFVal("CB0","CB0_QTDE",XFILIAL("CB0")+TRAB->PB5_CODETI,1,0)
			_nTotLataP += _nQtdEtq
		    _nQtdPall := GetAdvFVal("SB5","B5_QPA",XFILIAL("SB5")+CB0->CB0_CODPRO,1,0)
            If _nQtdPall >0
				_nTotPalP  := Round(_nTotLataP  / _nQtdPall,0)
            Endif
		EndIf	
	Else
		If !Empty(&_cCampoET)
		    _nQtdEtq := GetAdvFVal("CB0","CB0_QTDE",XFILIAL("CB0")+TRAB->PB5_CODETI,1,0)
			_nTotLataP -= _nQtdEtq
		    _nQtdPall := GetAdvFVal("SB5","B5_QPA",XFILIAL("SB5")+CB0->CB0_CODPRO,1,0)
            If _nQtdPall >0
				_nTotPalP  := Round(_nTotLataP  / _nQtdPall,0)
            Endif
		EndIf	
	EndIf
EndIf	

_oTotLataP:Refresh()
_oTotPalP:Refresh()

RestArea(_aSaveArea)

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ALU09Grav ³ Autor ³ Alberto               ³ Data ³ 14.10.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava registros                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ALU09Grava(_cNota,_nOpcx)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Numero do Rateio                                   ³±±
±±³          ³ ExpC2 = Descricao do Rateio                                ³±±
±±³          ³ ExpN1 = Numero da Opcao no Menu                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
USER Function ALU09Grava(_cNota,_cSerie,_nOpcx,_nQtdFal,_nQtdAma,_nQtdQRM)

Local _aSaveArea := GetArea()
Local _nCont
Local lDelSEQ1 := .F.

//Atualiza o status da nota fiscal de remessa
dbSelectarea("SF2")
dbSetorder(1) //F2_DOC+F2_SERIE
If (dbseek(xfilial("SF2")+_cNota+_cSerie))
	RecLock( "SF2", .F. )
	If _nOpcx == 3    //Inclusao
		SF2->F2_A_DEPF	:= "E"  
    Elseif _nOpcx == 4 //Exclusao
		SF2->F2_A_DEPF	:= "T"  
    Endif
	MsUnLock()
Endif

dbSelectArea("TRAB") 
dbgotop()
While !Eof() 
	If !TRAB->PB5_FLAG
		If _nOpcx == 3
            dbSelectarea("CB0")
            dbSetorder(1)
            dbseek(xfilial("CB0")+TRAB->PB5_CODETI)

			_cIdentb6:=""
			DbSelectArea("SD2")
			DbsetOrder(3)
			DbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA)
			While !Eof() .and.( xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA)=;
					(SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA)
					If SD2->D2_COD=CB0->CB0_CODPRO
						_cIdentb6:=SD2->D2_IDENTB6
						Exit
					Endif
					DbSelectArea("SD2")
					DbSkip()
			End

			dbSelectArea("PB5")
			dbSetOrder(1)   //PB5_CODONS+PB5_CODETI
			If !(dbSeek(xFilial("PB5")+_cCodOnS+TRAB->PB5_CODETI))
				RecLock( "PB5", .t. )
				PB5->PB5_FILIAL		:= xFilial()
				PB5->PB5_CODONS		:= _cCodOns
				PB5->PB5_NFORI		:= _cNota
				PB5->PB5_SERORI   	:= _cSerie
				PB5->PB5_CODETI		:= TRAB->PB5_CODETI
				PB5->PB5_CODPRO     := CB0->CB0_CODPRO
				PB5->PB5_HRORI      := SF2->F2_HORA
				PB5->PB5_DTORI	    := SF2->F2_EMISSAO
				PB5->PB5_QTDORI	    := CB0->CB0_QTDE
                PB5->PB5_QTDFAL     :=_nQtdFal
                PB5->PB5_QTDAMA     :=_nQtdAma
                PB5->PB5_QTDQRM     :=_nQtdQrm
				PB5->PB5_SALDO	    := CB0->CB0_QTDE -_nQtdFal - _nQtdAma - _nQtdQrm
                PB5->PB5_QTDSUC     :=_nQtdQrm+_nQtdAma +_nQtdFal
				PB5->PB5_NFORI	    := SF2->F2_DOC
				PB5->PB5_SERORI     := SF2->F2_SERIE
				PB5->PB5_USUARI     := Substr(cUsuario,7,15)
				PB5->PB5_STATUS	    := "E"
				PB5->PB5_ORIGEM     :=  "E" //I=Deposito interno da Crown  E=Armazem externo
				PB5->PB5_IDENTB  :=  _cIdentb6
				MsUnLock()

                 IF _nQtdFal<>0    
                    //TRANFERE QUANTIDADE FALTANTES
			         u_fAtuPB6(PB5->PB5_CODONS,PB5->PB5_CODETI,PB5->PB5_CODPRO,_nQtdFal,"E","S","FALTANTES",PB5->PB5_NFORI,"SUC","01")		
		         Endif
                 IF  _nQtdAma <> 0
                     //TRANFERE QUANTIDADE AMASSADAS
			         u_fAtuPB6(PB5->PB5_CODONS,PB5->PB5_CODETI,PB5->PB5_CODPRO,_nQtdAma,"E","S","AMASSADAS",PB5->PB5_NFORI,"SUC","02")		
                 Endif
                 If _nQtdQrm >0
                    //TRANFERE QUANTIDADE QRM      
		            u_fAtuPB6(PB5->PB5_CODONS,PB5->PB5_CODETI,PB5->PB5_CODPRO,_nQtdQrm,"E","S","TRANSF P/QRM",PB5->PB5_NFORI,"SUC","03") 		
                 Endif
                 _nQtdQrm:= 0  // Quantidade QRM
                 _nQtdAma := 0  // Quantidade Amassadas
                 _nQtdFal := 0  // Quantidade Faltantes       
				 u_fAtuPB6(PB5->PB5_CODONS,PB5->PB5_CODETI,PB5->PB5_CODPRO,PB5->PB5_QTDORI,"T","E","NOTA",PB5->PB5_NFORI,"NOT")
			Endif
        Endif
	EndIf
	If _nOpcx == 4 //Se for exclusao
			dbSelectArea("PB5")
			dbSetOrder(1)
			If dbSeek(xFilial("PB5")+_cCodOnS+TRAB->PB5_CODETI)
        		  DbSelectArea("PB6")
		          DbSetOrder(1)
        		  DbSeek(xFilial("PB6") + PB5->PB5_CODONS + PB5->PB5_CODETI)
		          Do While !Eof() .and. PB6_FILIAL == XFILIAL("PB6") .AND. PB6->PB6_CODONS == PB5->PB5_CODONS .AND. PB6->PB6_CODETI == PB5->PB5_CODETI 
                	 PB6->(RecLock("PB6",.F.))
		             PB6->(DbDelete())
        		     PB6->(MsUnLock())
        		     DbSelectArea("PB6")
		             DbSkip()
		          Enddo

				RecLock("PB5",.F.,.T.)
				dbDelete()
				MsUnlOCK()
			EndIf
	EndIf
	dbSelectArea("TRAB")
	dbSkip()
Enddo

RestArea(_aSaveArea)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ALU09VALID³ Autor ³ Alberto               ³ Data ³ 14.10.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Getdados -> TUDO OK                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function ALU09VALID()

Local _aSaveArea := GetArea()
Local _lRet := .T.

If !TRAB->PB5_FLAG

    //Verificar se a etiqueta existe na tabela TRAB(Tabela temporaria inclusao etiquetas)
/*/
    If _lRet
	    Dbselectarea("TRAB")
    	_nRecTrab:= recno()
	    dbgotop()
    	While !eof()
		    If TRAB->PB5_CODETI ==M->PB5_CODETI
    		    Alert("Etiqueta invalida.Etiqueta já incluida no recebimento da nota")
				_lRet := .F.
			    dbgoto(_nRecTrab)
		    Endif
	        dbskip()
	    Enddo
	    dbgoto(_nRecTrab)
    Endif
/*/    
	If Empty(M->PB5_CODETI) .and. _lRet
        Alert("Preencher o campo Cod.Etiqueta")
		_lRet := .F.
    Else
       Dbselectarea("CB0")
       Dbsetorder(1)
       Dbseek(xfilial("CB0")+M->PB5_CODETI)
       If !found()
	        Alert("Etiqueta inválida.Etiqueta não existe no cadastro de etiquetas(CB0)")
			_lRet := .F.
       Else
            If CB0->CB0_CODPRO <> _cCodPro
                _cMsg:="Etiqueta inválida.Produto da etiqueta é diferente do produto da nota."+chr(13);
                      +"Produto da nota: "+_cCodPro+chr(13);
                      +"Produto da etiqueta: " +CB0->CB0_CODPRO
		        Alert(_cMsg)
				_lRet := .F.
            Else
                If Empty(CB0->CB0_NFSAI) 
	                _cMsg:="Etiqueta inválida.Etiqueta não foi enviada originalmente"+chr(13);
    	                  +"para um armazem externo. "
		    	    Alert(_cMsg)
					_lRet := .F.
                Else                 
                    //Verifica se a nota de saida da etiqueta se refere a uma remessa para almoxarifado externo.
					dbSelectArea("SD2")
					dbsetorder(3) // D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD
					Dbseek(xfilial("SD2")+CB0->CB0_NFSAI+CB0->CB0_SERIES)
                    _lRemessa :=.f.
					While !eof()  .and. SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE == xfilial("SD2")+CB0->CB0_NFSAI+CB0->CB0_SERIES
					   If ALLTRIM(SD2->D2_CF) $ "5905" .and.;     // CFOP REMESSA PARA DEPOSITO FECHADO OU ARMAZEM GERAL
					      SD2->D2_COD =_cCodpro 
                          _lRemessa := .t. 
					      exit
					   Endif
					   dbskip()
					Enddo
                    If !_lRemessa //
		                _cMsg:="Etiqueta inválida.Etiqueta não foi enviada originalmente"+chr(13);
    		                  +"para um armazem externo. "
			    	    Alert(_cMsg)
						_lRet := .F.
                    Else
					    //Verificar se a etiqueta existe na tabela PB5(Etiquetas on site)
					    Dbselectarea("PB5")
					    Dbsetorder(1) // PB5_CODONS+PB5_CODETI+PB5_CODPRO
					    Dbseek(xfilial("PB5")+_cCodOns+M->PB5_CODETI)
					    If found()
					        Alert("Etiqueta invalida.Etiqueta já incluida no depósito on site")
							_lRet := .F.
                        Else 
						    //Verificar se a etiqueta existe na tabela TRAB(Tabela temporaria inclusao etiquetas)
/*/
						    Dbselectarea("TRAB")
					    	_nRecTrab:= recno()
						    dbgotop()
					    	While !eof()
							    If TRAB->PB5_CODETI ==M->PB5_CODETI
					    		    Alert("Etiqueta invalida.Etiqueta já incluida no recebimento da nota")
									_lRet := .F.
								    dbgoto(_nRecTrab)
							    Endif
						        dbskip()
						    Enddo
						    dbgoto(_nRecTrab)
/*/						    If _lRet
//					            M->PB5_QTDORI := CB0->CB0_QTDE 

							    Dbselectarea("TRAB")
						    	_nRecTrab:= recno()
							    dbgotop()
               	                _nTotLataP :=0
                   	            _nTotPalP  :=0
						    	While !eof()
									IF !TRAB->PB5_FLAG
						    	        _nQtdEtq  := GetAdvFVal("CB0","CB0_QTDE",XFILIAL("CB0")+TRAB->PB5_CODETI,1,0)
									    _nQtdPall := GetAdvFVal("SB5","B5_QPA",XFILIAL("SB5")+CB0->CB0_CODPRO,1,0)
										_nTotLataP += CB0->CB0_QTDE 
							            If _nQtdPall >0
											_nTotPalP  += Round(CB0->CB0_QTDE  / _nQtdPall,0)
							            Endif
								    Endif
							        dbskip()
							    Enddo
//								_nTotLataP += CB0->CB0_QTDE 
//							    _nQtdPall := GetAdvFVal("SB5","B5_QPA",XFILIAL("SB5")+CB0->CB0_CODPRO,1,0)
//					            If _nQtdPall >0
//									_nTotPalP  += Round(CB0->CB0_QTDE  / _nQtdPall,0)
//					            Endif
                            Endif 
					    Endif
                    Endif 
                Endif
            Endif
       Endif 
	EndIf	
EndIf

_oTotLataN:Refresh()
_oTotLataP:Refresh()
_oTotPalP:Refresh()
	
RestArea(_aSaveArea)
Return _lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSX1  ³ Autor ³Luis Alberto           ³ Data ³ 14/10/2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Inclui Perguntas no SX1                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX1 ()

PutSx1(_cPerg,"01","Codigo on site"      ,"","","MV_CH1","C",08,0,0,"G","","PBA","","","MV_PAR01","","","","","","","","","","","","","","","","",{},{},{})
PutSx1(_cPerg,"02","Status Nota fiscal Remessa","","","mv_chb","N",01,0,0,"C","","   ","","","mv_par02","Todas","","","","Nao recebidas","","","","","","","","","","","",{"",""},{},{})


Return (.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³EST09LEG   ³ Autor ³Luis Alberto           ³ Data ³ 14/10/2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Legenda                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function EST09LEG()

BrwLegenda("Nota Fiscal","legenda",{{"BR_VERDE","NOTA FISCAL EM TRANSITO"},;
{'BR_VERMELHO',"NOTA FISCAL RECEBIDA"}})   

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ _fCalcula  ºAutor  ³Alberto             º Data ³  14/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Função para Calcular o saldo atual da tela de Controle        º±±
±±º          ³de Latas                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Crown                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function _fCalcSal()

Local _lRet    :=.T.
Local _nQtdInf := 0

_nQtdSal := _nQtdOri - _nQtdFal - _nQtdAma - _nQtdQRM 

If _nQtdSal < 0
	
	MsgStop("Saldo "+Str(_nQtdSal,12,3)+" Não pode ser negativo!!!","Atenção!!!","Atenção!!!")
	
	_lRet:=.F.
	
EndIf

_oDlg:Refresh()

Return(_lRet)
