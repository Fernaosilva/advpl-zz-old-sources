#INCLUDE 'PROTHEUS.CH' 
#INCLUDE 'GPEC010.CH'  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GPEC010  ³ Autor ³ Priscila - RH         ³ Data ³ 03/07/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pesquisa de Funcionarios.				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPEC010()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Gustavo|08/12/06³Melhor³ Inclusao da funcao MenuDef() para        ³±±  
±±³    	       ³--------³------| versao 9.12                              |±±
±±³Pedro Eloy  ³01/10/07³126907³ Ajuste para tratar o filtro por filial.  ³±±
±±³Pedro Eloy  ³01/10/07³133811³ Mesmo item acima - Ajuste no filtro.     ³±±
±±³Pedro Eloy  ³17/12/07³137641³ Ajuste na rotina do filtro para CHKRH.   ³±±
±±³Pedro Eloy  ³18/01/08³137641³ Reaberto para ajustar o botao filtro TOP.³±±
±±³Pedro Eloy  ³21/01/08³138428³ Ajuste da pesquisa ordem CPF, M.vinculos.³±±
±±³Leandro Dr. |16/01/09³000446³ Ajuste na mBrowse e e filBrowse.         ³±±
±±³Leandro Dr. |11/02/09³003132³ Incluido botao FILTRAR tambem para TOP.  ³±±±±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄ¿±±
±±³Jonatas     |02/09/09³0175862009³ Alterado tratamento para unificacao de   ³±±
±±³            |        ³          ³ filtro em ambientes DBF/TOP; Utilizacao  ³±±
±±³            |        ³          ³ do filtro de controle de acesso agregado ³±±
±±³            |        ³          ³ ao filtro do usuario; Filtro no browse   ³±±
±±³            |        ³          ³ p/ visualizacao apenas dos registros aas ³±±
±±³            |        ³          ³ filiais que o usuario tem acesso.        ³±±
±±³Luis Ricardo³16/10/12³26206/2012³Incluido tratamento para var lItemClVl p/ ³±±
±±³Cinalli	   ³		³Ch:TFYGWD ³nao gerar error log na visualizacao das	  ³±±
±±³			   ³		³		   ³Contribuicoes Sindicais. 				  ³±±
±±|Gustavo M.  |19/09/13|TGWAX7    |Ajuste no MV_ITMCLVL para nao obrigar	  ³±±
±±|            |        |          |preenchimento de ambos valores (Cont="3") ³±±
±±|M. Silveira |09/12/13|TIAMZH    |Ajuste na atribuicao do aRotina para nao  ³±±
±±|            |        |          |restringir a gpLegend aos acessos/usuario.³±±
±±|Mariana M.  |08/01/16|TUCUS3    |Ajuste na funçao GpPesquisa a variavel 	  ³±±
±±|            |        |          |nPosAscan para que nao tenha o conteudo   ³±±
±±|            |        |          |igual a 0 (zero) e nao gere error.log	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GPEC010

Local aArea		:= GetArea()
Local aAreaSRA	:= SRA->( GetArea() )
Local cSvFilAnt	:= cFilAnt

Private cFiltraRh  := ""		//Variavel para filtro
Private bFiltraBrw := {|| Nil}		//Variavel para Filtro
Private aIndexSRA  := {}		//Variavel Para Filtro
Private aRotina    := MenuDef() // ajuste para versao 9.12 - chamada da funcao MenuDef() que contem aRotina

Private lItemClVl := SuperGetMv( "MV_ITMCLVL", .F., "2" ) $ "13"

Private cCadastro := STR0008										//"Pesquisa Funcionario"

AcertHlp()

dbSelectArea("SRA")
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa o filtro utilizando a funcao FilBrowse                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFiltraRh 	:= CHKRH("GPEC010","SRA","1")
cFiltraRh	:= If( !Empty(cFiltraRh), "((" + cFiltraRh + "))", cFiltraRh ) // Foram colocados dois ')' p/ identificar o controle de acesso automatico do sistema
bFiltraBrw 	:= {|| FilBrowse("SRA",@aIndexSRA,@cFiltraRH)}
Eval(bFiltraBrw)

mBrowse( 6, 1,22,75,"SRA",,,,,,fCriaCor(),,,,,.T.)
cFilAnt 	:= cSvFilAnt

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Deleta o filtro utilizando a funcao FilBrowse                     	   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
EndFilBrw("SRA",aIndexSra)

SRA->( dbCloseArea() )

RestArea( aAreaSRA )
RestArea( aArea )

Return( NIL )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Pesq260ConºAutor  ³Priscila - RH       º Data ³  03/07/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³APRESENTA A FICHA DE REGISTRO DO FUNCIONARIO                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function Pesq260Con( cAlias , nReg , nOpc )

Local cSvFilAnt := cFilAnt

Private aDicio  := {}          
Private aDicioT := {}			//Array contendo os campos do SX3
Private aDicioW	:= {} 			//Array auxiliar do aDicioT
Private aDicioA	:= {} 			//Array auxiliar do aAgrup
Private aAgrup	:= {}			//Array contendo os agrupamentos cadastrados no GPEFICHA
Private nAgrup	:= 01
Private nCampo	:= 0

SX3->( dbSetOrder(1) )
SX3->( dbSeek("SRA") )
While SX3->( !Eof() .And. X3_ARQUIVO = 'SRA' )
	uCampo := SX3->X3_CAMPO
	IF ( Alltrim(uCampo) $ 'RA_FOTO' )
		SX3->( dbSkip() )
		Loop
	EndIF
	++nCampo
	SX3->( Aadd(aDicioT,X3Titulo()+Space(14)+CHR(179)+"["+If(X3USO(x3_usado),"X"," ")+"]"+Space(5)+X3_CAMPO+Space(3)+STRZERO(X3_tamanho,3)+STRZERO(X3_DECIMAL,2)+ strzero(nAgrup,2)+ Strzero(nCampo,3) ) )
	SX3->( dbSkip() )
End While

//--Funcao Para atualizar a configuracao da ficha
Gpea260FhcConf()

cFilAnt := SRA->RA_FILIAL

IF ( nOpc == 5 )
	gp260Con( cAlias , nReg , nOpc )
EndIF

cFilAnt := cSvFilAnt

Return( NIL )
                      
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MyBuildExprºAutor  ³Priscila - RH       º Data ³  04/07/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Apresenta Filtro dos Campos do Arquivo e monta novo Browse   º±±
±±º          ³de acordo com o filtro montado pelo usuario.                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP8                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function MyBuildExpr()

Local cKeyCond		:= ""
Local cSRAFilter	:= ""
Local i, nCount		:= 0

dbSelectArea("SRA")
cSRAFilter := SRA->( dbFilter() )
dbClearFilter()

// Elimina o filtro do controle de acesso por usuario, p/ que na edicao do filtro
// o usuario nao visualize essa restricao.
If !Empty(cFiltraRh)
	If ( nPos := At( ".And." + cFiltraRh, cSRAFilter ) ) > 0
		cSRAFilter := Stuff( cSRAFilter , nPos , Len(".And." + cFiltraRh) , "" )
	ElseIf ( nPos := At( cFiltraRh, cSRAFilter ) ) > 0
		cSRAFilter := Stuff( cSRAFilter , nPos , Len(cFiltraRh) , "" )
	EndIf
EndIf

Set Filter To &(cSRAFilter)

cKeyCond := BuildExpr( NIL , NIL )

If !Empty(cKeyCond)
	If  Left(cKeyCond,1) # "(" .Or. Right(cKeyCond,1) # ")"
		cKeyCond := "(" + cKeyCond + ")"
	Else
		nElem	:= Len(cKeyCond)	
	
		If nElem > 0
			For i := 1 To nElem
	
				If Substr(cKeyCond,i,1) == "("
					nCount++
				ElseIf Substr(cKeyCond,i,1) == ")"
					nCount--
				EndIf
				
				If nCount == 0 .And. i # nElem
					cKeyCond := "(" + cKeyCond + ")"
					Exit
				EndIf
			Next
		EndIf
	EndIf
EndIf

dbClearFilter()

// Reestabelece filtro agregado ao controle de acesso por usuario.
IF !Empty(cKeyCond)
	Set Filter To &( cKeyCond + If( !Empty(cFiltraRh), ".And." + cFiltraRh, "" ) )
Else
	If !Empty(cFiltraRh)
		Set Filter To &(cFiltraRh)
	Endif
EndIF

dbSelectArea("SRA")
dbGoTop()

// Quando o filtro retorna "0" registros, restauramos o filtro do controle de acesso de usuario(caso haja).
If Bof() .And. Eof()
	Help(" ",1,"GPEC010FIL")
	Set Filter To &(cFiltraRh)
	dbGoTop()
EndIf

Return
	
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³GpPesquisa³ Autor ³Priscila - RH  	    ³ Data ³16/07/03  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pesquisas genericas										  ³±±
±±³			 ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ AxPesquisa()												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GpPesquisa()
Local oPesquisa, oCbx, cOrd, oBigGet, oDlg
Local nSavReg, cAlias, ni
Local cCpofil, dCampo
Local cIndice, nReg
Local cFil    := ""
Local nMax    := 1
Local nOrd    := 1
Local lSeek   := .F.
Local nChave  := 1
Local aLista  := {}
Local bSav12  := SetKey(VK_F12)
Local cPesquisa := Space(40)
Local oCombo	:= NIL
Local lEncontrou := .F.
Local aAllLista
Local oDetail
Local aTemp		:= {}
Local aMyOrd	:= {}
Local aScroll	:= {}
Local nPosAscan	:= 1
Local aComboOrd	:= {}

Private aOrd     := {}
Private aPesqVar := {}

cAlias := Alias()
DbSelectArea(cAlias)
cCpofil := PrefixoCpo(cAlias)+"_FILIAL"
nSavReg := Recno()

If nSavReg!=Recno()
	DbGoTo(nSavReg)
Endif

nOrd := 1

If !(cAlias $ "SX6/SX9/SX7")
  	PesqOrdem(cAlias,@aMyOrd) //---Funcao pesquisa a ordem de busca---///
		If ( ValType(aMyOrd[1]) != 'A' )
	
		aTemp	:= AClone(aMyOrd)
		aMyOrd	:= {}
		
		For nI := 1 To Len(aTemp)
			Aadd( aMyOrd, { nI, aTemp [nI] } )	
		Next
	EndIf
EndIf

cOrd := aOrd[1][1]
cPesquisa:=SPACE(40)

For nI := 1 To Len(aOrd)
	Aadd(aComboOrd,OemToAnsi(aOrd[nI][1]) )
Next

DEFINE MSDIALOG oDlg FROM 00,00 TO 100,490 PIXEL TITLE OemToAnsi(STR0008) //"Pesquisa"

@05,05 COMBOBOX oCBX VAR cOrd ITEMS aComboOrd SIZE 206,36 PIXEL OF oDlg FONT oDlg:oFont

@22,05 MSGET oBigGet VAR cPesquisa SIZE 206,10 PIXEL

DEFINE SBUTTON FROM 05,215 TYPE 1 OF oDlg ENABLE ACTION (lSeek := .T.,oDlg:End())

DEFINE SBUTTON FROM 20,215 TYPE 2 OF oDlg ENABLE ACTION oDlg:End()


ACTIVATE MSDIALOG oDlg CENTERED

If ( lSeek )
	
	nPosAscan	:=  aScan( aOrd , { |x| Alltrim(x[1]) == Alltrim(cOrd) } )

	cPesquisa := (UPPER(ALLTRIM(cPesquisa)))
	nReg := Recno()
	DbSetOrder( RetOrder(cAlias,aOrd[nPosAscan][2] ) )
	SRA->(dbSeek(cPesquisa),.T.)
	
EndIf

If bFiltraBrw != Nil
	Eval(bFiltraBrw)
EndIf

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PesqOrdem ºAutor  ³Priscila - RH       º Data ³  11/07/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Adiciona os Indices sem Filial para a Ordem de Pesquisa.	  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function PesqOrdem(cAlias,aOrdAXPesq)
Local cTexto:="", cField, lPut := .f.
Local aChave
Local lPut1 := .F.

IF PCOUNT() == 0
	cAlias := Alias()
Endif
aOrdAXPesq := {}
cField := PrefixoCpo(cAlias)+"_FILIAL"
dbSelectArea("SIX")
dbSeek(cAlias)                                 
While INDICE == cAlias .and. !Eof()
	cTexto := Capital(SixDescricao())
	aChave := StrTokArr(SIX->CHAVE,"+")
	lPut1  := (Upper(AllTrim(aChave[1])) == cField)		//verifica se filial e primeiro campo da chave
	If !lPut1 	   
		lPut := .T.
		AADD(aOrd,{cTexto,SIX->CHAVE}) 
    	AADD(aOrdAXPesq,lPut)
	Endif                          
	dbSkip()
End
dbSelectArea(cAlias)
Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ fVisuFun ºAutor  ³Emerson             º Data ³  18/05/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Posiciona filial para visualizar funcionario (integridade)  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fVisuFun(cAlias,nReg,nOpc)
Local cFilAux := cFilAnt

cFilAnt := SRA->RA_FILIAL
AxVisual( cAlias, nReg, nOpc )
cFilAnt := cFilAux

Return   

/*                       	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ MenuDef		³Autor³  Luiz Gustavo     ³ Data ³08/12/2006³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Isola opcoes de menu para que as opcoes da rotina possam    ³
³          ³ser lidas pelas bibliotecas Framework da Versao 9.12 .      ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEC010                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/   

Static Function MenuDef()

PRIVATE aRotina := {	{ STR0004 		 ,"MyBuildExpr"	, 0 , 1},;  //"Filtrar"  
						{ STR0005 		 ,"GpPesquisa"	, 0 , 1},;  //"Pesquisar"
						{ STR0006		 ,"fVisuFun"	, 0 , 2},;  //"Visualizacao"
						{ STR0009		 ,"gpLegend"	, 0 , 5},;  //"Legenda"
						{ STR0007		 ,"Pesq260Con"	, 0 , 4}}   //"Ficha"
		
Return aRotina

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AcertHlp	 ³ Autor ³ Jonatas A. t. Alves  ³ Data ³ 03/09/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Atualizacao do Help do filtro de usuario da rotina.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GPEA010                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AcertHlp()

Local aSaveArea := GetArea()   
Local lUpDate	:= .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualizar o Help.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}

AADD(aHelpPor,"Não há funcionários para exibição que ")
AADD(aHelpPor,"atendam ao filtro especificado."       )   

PutSX1Help("P"+"GPEC010FIL",aHelpPor,aHelpEng,aHelpSpa,lUpDate)

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}

AADD(aHelpPor,"Será efetuada limpeza do filtro.      ")
AADD(aHelpPor,"Realize novo filtro para pesquisa.    ")   

PutSX1Help("S"+"GPEC010FIL",aHelpPor,aHelpEng,aHelpSpa,lUpDate)

RestArea(aSaveArea)

Return Nil
