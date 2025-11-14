#include "tbiconn.ch"
#INCLUDE "ACADEF.CH"
#Include "Protheus.ch"
#Include "AcaxFun.ch"   

#define __PERFIES	1
#define __PERBOLSA	2
#define __VLFIES	3
#define __VLBOLSA	4
#define __LIQBRU	5
#define __CONVEN	6
                     
Static aPrefixo    
Static aFiltros			:= {}									//Array com o conteudo de todos os filtros utilizados na visibilidade
Static aSegmentos		:= {}									//Array com os segmentos selecionados pelo usuário
Static aSegManute       := {}									//Array com todos os segmentos onde o usuário possui acesso de manutenção mesmo os nao marcados no login
Static aSegManMov       := {}									//Array com todos os segmentos onde o usuário possui acesso de manutenção ou movimentação mesmo os nao marcados no login
Static lJAHOutCur 		:= JAH->( FieldPos("JAH_OUTCUR") ) > 0	//Verifica se o cliente utiliza o controle de cursos compartilhados
Static lSubTurma		:= .T.
Static nTamJASITEM 	    := TamSX3("JAS_ITEM")[1]
Static lJARVer			:= JAR->( FieldPos("JAR_VERSAO") ) > 0
Static lNaoCic			:= JAH->( FieldPos("JAH_MANCIC") ) > 0 
Static lJBOOutCur       := JBO->( FieldPos("JBO_OUTCUR") ) > 0 	//Verifica se o cliente utiliza o controle de cursos compartilhados
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³			                                                              ³±±
±±³ 		     ROTINAS GENERICAS USADAS PELO SISTEMA ACADEMICO          ³±±
±±³			                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±³			                                                              ³±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ACAMemory   ³ Autor ³ Marco Aurelio       ³ Data ³ 11/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria variaveis M-> para uso na Enchoice()					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACAMemory(cAlias,cCampos)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias  = Alias do arquivo                                 ³±±
±±³          ³ cCampos = Campos que deverao ser considerados para geracao ³±±
±±³          ³           de variaveis de memoria                          ³±±
±±³          ³ aMemos  = Array de campos memo a serem inicializados       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³Enchoice												  	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAMemory(cAlias,cCampos)
Local 	nInd  		:= 0  // Indexador de laco For/Next
Local 	cMemo 		:= "" // Auxiliar para criacao da variavel de memoria referente ao campo MEMO
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso o parametro "cCampos" nao for passado serao considerados ³
//³todos os campos da tabela									 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCampos := Iif(ValType(cCampos)== "U","", cCampos)

SX3->(DbSetOrder(1))
SX3->(MsSeek(cAlias))

If ! fValSx3JAE()
	Aviso( STR0095, STR0220, { STR0203 } ) // "Atenção"## "Execute o compatibilizador U_UPDGE45" ## "OK"
	lResultACA := .F.
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Varre o SX3 para criacao das variaveis de memoria ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While ! SX3->(Eof()) .And. SX3->x3_arquivo == cAlias
	
	If (Empty(cCampos) ) .or. (!Empty(cCampos) .or. Trim(SX3->X3_CAMPO)$cCampos)
		
		If SX3->X3_CONTEXT = "V" 	// Campo virtual
			If ! Empty(SX3->X3_RELACAO)
				_SetOwnerPrvt(Trim(SX3->X3_CAMPO), &(AllTrim(SX3->X3_RELACAO)))
			Else
				_SetOwnerPrvt(Trim(SX3->X3_CAMPO), CriaVar(Trim(SX3->X3_CAMPO)))
			Endif
		Else
			If INCLUI
				_SetOwnerPrvt(Trim(SX3->X3_CAMPO), CriaVar(Trim(SX3->X3_CAMPO)))
			Else
				_SetOwnerPrvt(Trim(SX3->X3_CAMPO), (cAlias)->&(Trim(SX3->X3_CAMPO)))
			EndIf
		Endif
		
	EndIf
	
	SX3->(DbSkip())
	
EndDo



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializa variaveis para campos Memos Virtuais³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Type("aMemos") == "A"
	
	For nInd := 1 To Len(aMemos)
		cMemo := aMemos[nInd][2]
		
		If ExistIni(cMemo)
			&cMemo := InitPad(SX3->X3_RELACAO)
		Else
			&cMemo := ""
		EndIf
	Next
	
EndIf

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Cep       ºAutor  ³Andre Veiga         º Data ³  15/11/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica a validade do CEP                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ExpU1 := AcaCep( ExpC1[, ExpN1] )                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ExpU1 - Retorno da funcao                                   º±±
±±º          ³        Se ExpN1 == 0 (ou nao for enviado)                  º±±
±±º          ³           Retorno Logico. Indica se existe ou nao o CEP    º±±
±±º          ³        Se ExpN1 == 1  --> Retorna o endereco               º±±
±±º          ³        Se ExpN1 == 2  --> Retorna o Bairro                 º±±
±±º          ³        Se ExpN1 == 3  --> Retorna a Cidade                 º±±
±±º          ³        Se ExpN1 == 4  --> Retorna o Estado                 º±±
±±º          ³        Se ExpN1 == 5  --> Retorna um array contendo:       º±±
±±º          ³              ExpU1[1] - Endereco                           º±±
±±º          ³              ExpU1[2] - Bairro                             º±±
±±º          ³              ExpU1[3] - Cidade                             º±±
±±º          ³              ExpU1[4] - Estado                             º±±
±±º          ³                                                            º±±
±±º          ³ExpC1 - CEP                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Cep ( cCep, uOption, lWeb, cNumero )
Local uRet
Local cErro     := ""
Local cProc := ProcName(3)

Default lWeb    := .F.
Default uOption := 0
Default cNumero := ""

DbSelectArea("SX3")
DbSetOrder(2)

If dbSeek("JA2_CEP   ")
	if alltrim(SX3->X3_F3) == "JC2_CT" .and. !lWeb 
		cChave := cCep + iif(alltrim(JC2->JC2_LOGRAD) != '' .and. cProc == 'GETF3RETFWGET',JC2->JC2_LOGRAD,'')
	else
		cChave := cCep
	endif             
endif

dbSelectArea("JC2")
dbSetOrder(1)  
JC2->(dbGoTop())
dbSeek(xFilial("JC2")+cChave)
If uOption == 0
	If !lWeb
		uRet := Found()
		If !uRet			
			dbSeek(xFilial("JC2"))  // Posiciona no inicio da tabela JC2.
		Endif
	Else
		cErro:= STR0024  // "Cep Nao Cadastrado"
	EndIf
ElseIf uOption == 1
	uRet := JC2->JC2_LOGRAD
ElseIf uOption == 2
	uRet := JC2->JC2_BAIRRO
ElseIf uOption == 3
	uRet := JC2->JC2_CIDADE
ElseIf uOption == 4
	uRet := JC2->JC2_ESTADO
ElseIf uOption == 5
	uRet := { JC2->JC2_LOGRAD, JC2->JC2_BAIRRO, JC2->JC2_CIDADE, JC2->JC2_ESTADO,cErro }
ElseIf uOption == 6
	
	if !JC2->( eof() )
		
		if !lWeb
			
			cNumero := &(ReadVar())
			
			if JC2->JC2_LADO == "1"
				if ( !Empty( cNumero ) .and. Mod( Val( cNumero ), 2 ) == 1 )
					Aviso( STR0032, STR0033, {"Ok"} )
				endif
			elseif JC2->JC2_LADO == "2"
				if ( !Empty( cNumero ) .and. Mod( Val( cNumero ), 2 ) == 0 )
					Aviso( STR0034, STR0035, {"Ok"} )
				endif
			endif
			       		
			if !Empty( JC2->JC2_NUMINI ) .and. !Empty( JC2->JC2_NUMFIM ) .and. ( Val(cNumero) < Val(JC2->JC2_NUMINI) .or. Val(cNumero) > Val(JC2->JC2_NUMFIM) )
				Aviso( STR0036, STR0037, {"Ok"},, STR0038 )
			endif
		else
			
			if JC2->JC2_LADO == "1"
				if ( !Empty( cNumero ) .and. Mod( Val( cNumero ), 2 ) == 1 )
					uRet := {  STR0033  }
					Return uRet
				endif
			elseif JC2->JC2_LADO == "2"
				if ( !Empty( cNumero ) .and. Mod( Val( cNumero ), 2 ) == 0 )
					uRet := { STR0035 }
					Return uRet
				endif
			endif
			
			if !Empty( JC2->JC2_NUMINI ) .and. !Empty( JC2->JC2_NUMFIM ) .and. ( Val(cNumero) < Val(JC2->JC2_NUMINI) .or. Val(cNumero) > Val(JC2->JC2_NUMFIM) )
				uRet := { STR0037 }
				Return uRet
			endif
			
		endif
		
	endif
	
	
	if !lWeb
		uRet := .T.
	else
		uRet := {}
	endif
	
Endif

Return uRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ACTotHora ³ Autor ³ Marco Aurelio         ³ Data ³ 01/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcula o Total de Horas entre um determinado periodo      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpC1 : Total de Horas                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ dDtIni   : Data Inicial                                    ³±±
±±³          ³ cHrIni   : Hora Inicial                                    ³±±
±±³          ³ dDtFim   : Data Final                                      ³±±
±±³          ³ cHrFim   : Hora Final                                      ³±±
±±³          ³ lMinutos : Determina se considera minutos no retorno       ³±±
±±³          ³ cPicture : Picture para conteudo de retorno                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACTotHora(dDtIni,cHrIni,dDtFim,cHrFim,lMinutos,cPicture)
Local nHoras   := Val(SubStr(cHrFim,1,2)) - Val(SubStr(cHrIni,1,2))
Local nMinutos := Val(SubStr(cHrFim,4,2)) - Val(SubStr(cHrIni,4,2))
Local nDias    := dDtFim - dDtIni
Local cRetorno := ""
Local nTamDias := 0

cPicture := If(cPicture==Nil,"999D 99:99",cPicture)
nTamDias := At("D",cPicture)-1

If ( nMinutos < 0 )
	nHoras--
	nMinutos += 60
EndIf
If ( nHoras < 0 )
	nDias --
	nHoras += 24
EndIf

If nTamDias < 0
	cRetorno += StrZero((nDias*24)+nHoras,nTamDias)
Else
	cRetorno += StrZero(nDias,nTamDias)
	cRetorno += StrZero(nHoras,2)
EndIf

If lMinutos
	cRetorno += StrZero(nMinutos,2)
EndIf

cRetorno := TransForm(Val(cRetorno),cPicture)

If ( nDias < 0 )
	cRetorno := ""
EndIf

Return cRetorno

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACScriptReq ³ Autor ³ Gustavo Henrique   ³ Data ³ 27/01/02   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Busca os dados gravados no script do Requerimento            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Codigo do Requerimento                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAC                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACScriptReq( cNumReq )
Local aArea := JBH->( GetArea() )
Local aRet := {}

JBH->( dbSetOrder( 1 ) )
If JBH->( dbSeek( xFilial( "JBH" ) + cNumReq ) )
	aRet := ACSepara( MSMM( JBH->JBH_MEMO2 ) )
EndIf

JBH->( RestArea(aArea) )

Return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACFazReserva³ Autor ³ Gustavo Henrique           ³ Data ³ 23/01/02   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera uma reserva no curso, serie e turma informado              		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPX1 - Codigo do curso ou o numero do campo correspondente no script|±±
±±³          ³ EXPX2 - Periodo Letivo ou o numero do campo correspondente no script.|±±
±±³          ³ EXPX3 - Turma ou o numero do campo no script.        				|±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAC                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACFazReserva( xCurso, xPerLet, xHabilitacao, xTurma )

Local lRet		:= .T.
Local cCurso	:= ""
Local cPerLet	:= ""
Local cHabilitacao := ""
Local cTurma	:= ""

// Se os parametros forem numericos, correspondem a ordem do campo no script
If ValType( xCurso ) == "N"
	cCurso := Eval( { || &( "M->JBH_SCP" + StrZero( nCurso , 2 ) ) } )
Else
	cCurso := xCurso
EndIf

If ValType( xPerLet ) == "N"
	cPerLet := Eval( { || &( "M->JBH_SCP" + StrZero( nPerLet, 2 ) ) } )
Else
	cPerLet := xPerLet
EndIf

If ValType( xHabilitacao ) == "N"
	cHabilitacao := Eval( { || &( "M->JBH_SCP" + StrZero( nHabilitacao, 2 ) ) } )
Else
	cHabilitacao := xHabilitacao
EndIf

If ValType( xTurma ) == "N"
	cTurma := If( nTurma == NIL, "", Eval( { || &( "M->JBH_SCP" + StrZero( nTurma, 2 ) ) } ) )
Else
	cTurma := xTurma
EndIf

// Faz a reserva no curso e periodo letivo
lRet := ACTemVaga( cCurso, cPerLet, cHabilitacao, @cTurma, M->JBH_NUM )

If lRet
	
	Begin Transaction
	
	// Faz reserva no curso
	AcaVerJAR( cCurso, cPerLet, cHabilitacao, 1 )
	
	// Faz reserva na turma
	AcaVerJBO( cCurso, cPerLet, cHabilitacao, cTurma, 1 )                
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Reserva vaga nas disciplinas do curso e periodo letivo selecionado ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JAS->( dbSetOrder( 1 ) )
	JAS->( dbSeek( xFilial( "JAS" ) + cCurso + cPerLet + cHabilitacao) )
	
	Do While JAS->( ! EoF() .and. JAS_CODCUR + JAS_PERLET + JAS->JAS_HABILI == cCurso + cPerLet + cHabilitacao)
		
		JBL->( dbSetOrder(3) )
		JBL->( dbSeek( xFilial( "JBL" ) + JAS->( JAS_CODCUR + JAS_PERLET + JAS_HABILI + cTurma + JAS_CODDIS ) ) )
		
		While JBL->( ! EoF() .and. JBL_FILIAL + JBL_CODCUR + JBL_PERLET + JBL->JBL_HABILI + JBL_TURMA + JBL_CODDIS ==;
			xFilial( "JBL" ) + JAS->( JAS_CODCUR + JAS_PERLET + JAS_HABILI + cTurma + JAS_CODDIS ) )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Efetiva reserva da disciplina na sala de aula para disciplina que   ³
			//³ exija controle de vagas. JAE_CONVAG == "1".							³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JBL->(AcaVerJCE(	JBL_CODCUR, JBL_PERLET, JBL_HABILI, JBL_TURMA, JBL_CODDIS,;
			JBL_CODLOC, JBL_CODPRE, JBL_ANDAR, JBL_CODSAL, JBL_DIASEM, JBL_HORA1, JBL_HORA2,1 ) )
			
			JBL->( dbSkip() )
			
		EndDo
		
		JAS->( dbSkip() )
		
	EndDo
	
	// Cria registro da reserva na tabela JBM.
	RecLock( "JBM", .T. )
	
	JBM->JBM_FILIAL := xFilial( "JBM" )
	JBM->JBM_NUM    := GetSX8Num( "JBM", "JBM_NUM" )
	JBM->JBM_TIPO   := M->JBH_TIPSOL
	JBM->JBM_CODIDE := M->JBH_CODIDE
	JBM->JBM_DATA   := dDataBase
	JBM->JBM_CURSO  := cCurso
	JBM->JBM_PERLET := cPerLet
	JBM->JBM_HABILI := cHabilitacao
	JBM->JBM_TURMA  := cTurma
	JBM->JBM_NUMREQ := M->JBH_NUM
	
	MsUnlock()
	
	ConfirmSX8()
	
	End Transaction
	
EndIf

Return( lRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACExecRegra1³ Autor ³ Gustavo Henrique   ³ Data ³ 25/01/02   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Executa a Regra 1 da Solicitacao do Requerimento             ³±±
±±³          | campo JBF_REGRA1.                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Numero do Requerimento.                              ³±±
±±³          ³ ExpL2 : Se esta sendo chamada da rotina de Solicitacao de    ³±±
±±³          ³         Requerimentos.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAC/FINA070                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACExecRegra1( cNumReq, lReq )

Local cAlias
Local lOk
Local lJbiOK   := .F.

Default lReq := .F.

lOk		  := .T.	// Execucao da Regra inicial OK
cAlias    := Alias()

// Verifica se existe o requerimento gravado no titulo
dbSelectArea( "JBH" )
dbSetOrder( 1 )		// JBH_FILIAL + JBH_NUM
If dbSeek( xFilial( "JBH" ) + cNumReq )
	
	// Verifica se deve executar a Regra 1 (JBF_REGRA1)
	dbSelectArea( "JBF" )
	dbSetOrder( 1 )		// JBF_FILIAL + JBF_COD + JBF_VERSAO
	dbSeek( xFilial( "JBF" ) + JBH->( JBH_TIPO + JBH_VERSAO ) )
	
	If ! Empty( JBF->JBF_REGRA1 )
		// Executa a Regra inicial do Requerimento
		lOk := Eval( &( "{ ||" + JBF->JBF_REGRA1 + "}" ) )
		If ! lOk
			If ( JBF->JBF_VALOR == 0 .and. Empty( JBF->JBF_REGVAL ) )
				// A primeira regra do requerimento deste titulo nao foi executada. Selecione a opcao
				// "Alterar" e confirme novamente.
				Help("",1,"ACAXFUN_09")
			Else
				// A primeira regra do requerimento deste titulo nao foi executada. Refaca a baixa do titulo.
				Help("",1,"ACAXFUN_07")
			EndIf
		EndIf
	EndIf
	
	// Se ocorreu tudo certo na execussao da regra inicial ou o
	// requerimento nao tem regra inicial, grava os dados de inicio do fluxo
	If lOk
		
		// Grava a data e hora que o primeiro do fluxo da requerimento
		// e o aluno foram informados
		RecLock( "JBH", .F. )
		JBH->JBH_HRINIC := Time()
		JBH->JBH_DTINIC := dDataBase
		If JBH->JBH_STATUS == "7"
			JBH->JBH_STATUS := "3"
		EndIf
		JBH->( MsUnlock() )
		
		// Atualiza data e hora de inicio do primeiro departamento do fluxo
		JBI->( dbSetOrder( 1 ) )
		JBI->( dbSeek( xFilial( "JBI" ) + JBH->JBH_NUM ) )
		
		if RecLock( "JBI", .F. )
			JBI->JBI_DTENT := iif( Empty(dDatabase), date(), dDatabase )
			JBI->JBI_HRENT := Time()
			JBI->( MsUnlock() )
			lJbiOK := .T.
		endif
		
		if lJbiOK
			// Envia e-mail para o primeiro funcionario do fluxo.
			ACMsgFunc( "01" )
		else
			AcaLog( "JBILOG.log", DtoC( dDataBase ) + ' - ' + Time() + 'Erro na gravação da JBI - [ '+alltrim( JBH->JBH_NUM )+' ] .' )
		endif
	else
		AcaLog( "JBILOG.log", DtoC( dDataBase ) + ' - ' + Time() + 'Erro na execucao do requerimento N - [ '+alltrim( JBH->JBH_NUM )+' ] .' )
	EndIf
	
EndIf

dbSelectArea( cAlias )

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACTransfere ³ Autor ³ Gustavo Henrique   ³ Data ³ 27/01/02   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Chama da funcao que processa a transferencia                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 : Numero da posicao do curso no script                 ³±±
±±³          ³ ExpN2 : Numero da posicao do periodo no script      			³±±
±±³          ³ ExpN3 : Numero da posicao da habilitacao no script           ³±±
±±³          ³ ExpN4 : Numero da posicao da turma no script      			³±±
±±³          ³ ExpL1 : Indica se eh transferencia de veterano    			³±±
±±³          ³ ExpN5 : Numero da posicao do tipo de transferencia no script ³±±
±±³          ³ ExpN6 : Numero da posicao do RA de permuta no script         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAC                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACTransfere( nCurso, nPerLet, nHabilitacao, nTurma, nCurOri, nPerOri, nHabOri, nTurOri, lTemGrade, nTpTrans, nRAPer, nPermuta, nSubTurOri, nSubTur, nFildes, lRetRepr, lVetera )

Local lRet

default lRetRepr := .f.   
Default lVetera  := .T.

Processa( { ||	lRet := ACTraProc( nCurso, nPerLet, nHabilitacao, nTurma, nCurOri, nPerOri, nHabOri, nTurOri, lTemGrade, nTpTrans, nRAPer, nPermuta, nSubTurOri, nSubTur, nFildes, lRetRepr, lVetera ) } )


Return( lRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACTraProc   ³ Autor ³ Gustavo Henrique   ³ Data ³ 27/01/02   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Faz transferencia de curso, turma ou unidade.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 : Numero da posicao do curso de destino no script      ³±±
±±³          ³ ExpN2 : Numero da posicao do periodo de destino no script    ³±±
±±³          ³ ExpN3 : Numero da posicao da habilitacao de destino no script³±±
±±³          ³ ExpN4 : Numero da posicao da turma de destino no script   	³±±
±±³          ³ ExpN5 : Numero da posicao do curso de origem no script       ³±±
±±³          ³ ExpN6 : Numero da posicao do periodo de origem no script     ³±±
±±³          ³ ExpN7 : Numero da posicao da habilitacao de origem no script ³±±
±±³          ³ ExpN8 : Numero da posicao da turma de origem no script   	³±±
±±³          ³ ExpL1 : Indica se eh transferencia de veterano    			³±±
±±³          ³ ExpN9 : Numero da posicao do tipo de transferencia no script ³±±
±±³          ³ ExpN10 : Numero da posicao do RA de permuta no script        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAC                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACTraProc( nCurso, nPerLet, nHabilitacao, nTurma, nCurOri, nPerOri, nHabOri, nTurOri, lTemGrade, nTpTrans, nRAPer, nPermuta, nSubTurOri, nSubTur, nFildes, lRetRepr, lVetera )

Local cBoleto						// Meses que foram gerados boletos
Local cDia			 				// 1o. dia de pagamento do boleto (maximo de desconto)
Local cGerado          			    // Posicao do JBE_BOLETO para o mes atual
Local cCurso						// Codigo do curso
Local cPerLet						// Codigo do periodo letivo
Local cHabilitacao				    // Codigo da Habilitacao
Local cTurma						// Turma do curso e periodo letivo
Local cCurOri						// Codigo do curso de origem
Local cPerOri						// Codigo do periodo letivo de origem
Local cHabOri						// Codigo da Habilitacao de origem
Local cTurOri						// Turma do curso de origem
Local cRAPer						// RA de permuta de turma
Local cNumReq 						// Codigo da solicitacao do requerimento
Local cTipo	  						// Tipo de curso do aluno, 1=Regular;2=Somente Dependencia;3=Regular-Acao Judicial
Local nDiscip
Local nInd
Local nPerUlt
Local aDiscip
Local aArea		:= GetArea()
Local aDados	:= {}
Local lRet		:= .T.
Local lAchouJCO	:= .T.
Local cPer2, cTur2, cTur3
Local cSituacao := ""
Local cKitMat   := ""
Local dDtENC    := ctod("")
Local dDColac   := ctod("")
Local nRecno := 0
Local lPermuta	:= .F.
Local nRecJC7
Local cDisJblDpl	:= ""
Local nQtdBol   := 0

Local lTransFil := .F.

Local cFilJCS   := xFilial("JCS")
Local cFilJBH   := xFilial("JBH")
Local cFilJBE   := xFilial("JBE")
Local cFilJAR   := xFilial("JAR")
Local cFilJC7   := xFilial("JC7")
Local cFilJAS   := xFilial("JAS")
Local cFilJBL   := xFilial("JBL")
Local cFilJCO   := xFilial("JCO")
Local cFilJC7Uso := ""
Local lSubTurma := .F.
Local cSubTurOri
Local cSubTur
Local lAchouST   := .F. 
Local cQuery	 := ""
Local cArqTrb 	 := CriaTrab(,.F.)
Local cFilAnt    := ""
Local cSolicOri  := ""
Local cNumRqOri  := ""
Local nRecJBH 	 := 0
Local cSeekJC7   := ""
Local cDisEqv	 :=""
Local cSitDis    := ""
Local lExistJI6  := TCCanOpen(RetSqlName("JI6"))
Local cAnolet	 := ""
Local cPeriod	 := ""                                                            
Local nA		 := 0
Local nB         := 0
Local lAprovado  := .t.
Local lReprovado := .t. 
Local cPerLetAux := ""
Local cTurAux    := ""
Local cHabiliAux := ""
Local cTurDest 	 := ""
Local cHabDest   := ""
Local cAlias     := GetNextAlias()
Local aTurmas    := {}
Local nMedFim    := 0  
Local lMV_ACDPMX := getNewPar('MV_ACDPMX',.F.)
Local lMV_ACSTAG := getNewPar('MV_ACSTAG',.F.)
Local lCancelDis := .T.
Local lMsmCuPad  := .F.
Local aJBECurDes := {}
Local cJBE_Seq 	 := ""

Private aSituacAnt := {}

Default lTemGrade	:= .T.
Default nTurma		:= 0
Default nRAPer		:= 0
Default nTpTrans    := 0
Default nPermuta	:= 0
Default nSubTurOri  := 0
Default nSubTur     := 0   
Default nFildes     := 0 
Default lRetRepr    := .f.
Default lVetera  	:= .T.

//-- Se existe ou nao subturma
lSubTurma := JBE->( FieldPos("JBE_SUBTUR") ) > 0

ProcRegua( 7 )

// Soh executa se o requerimento nao foi indeferido
If JBH->JBH_STATUS # "2"
	
	cNumReq := JBH->JBH_NUM
	cSolic := Iif( ! Empty( cRAPer ), cRAPer, Left( JBH->JBH_CODIDE, TamSX3( "JBE_NUMRA" )[1] ) )

	//Requerimento - Transferencia de filiais
	if JBH->(FieldPos("JBH_NUMANT")) > 0
		cFilAnt 	:= Substr(JBH->JBH_NUMANT, 1, 2)
		cNumRqOri 	:= Substr(JBH->JBH_NUMANT, 3, TamSX3( "JBE_CODCUR" )[1])
	else
		cFilAnt 	:= ""
		cNumRqOri 	:= cNumReq
	endif
	
	// Retorna um vetor com os conteudos dos campos do script
	//na ordem que foi configurada no tipo do requerimento
	aRet := ACScriptReq( cNumReq )
	cFildes		:= Iif(nFildes <> 0, aRet[ nFildes ], "  ")
	lTransFil 	:= !Empty(cFildes)
	If lTransFil
		lSubTurma := nSubTurOri <> 0
	EndIF
	
	If lTransFil //Se for transferencia de filial
		//Guarda o recno da JBH na filial de destino
		nRecJBH := JBH->( Recno() )
		//Busca o codigo do solicitante do requerimento na filial de origem
		cSolicOri := Posicione("JBH", 1, cFilAnt+cNumRqOri, "JBH_CODIDE")
		cSolicOri := Left( cSolicOri, TamSX3( "JBE_NUMRA" )[1] )
		//Volta a posicionar a JBH no registro da filial de destino
		JBH->( dbGoTo( nRecJBH ) )
	else
		cSolicOri := cSolic
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se transferencia outra filial muda a filial das tabelas do curso destino  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if lTransFil
		//cFildes	  := aRet[ nFildes ]
		cFilJCS   := cFildes
		cFilJBH   := cFildes
		cFilJBE   := cFildes
		cFilJAR   := cFildes
		cFilJC7   := cFildes
		cFilJAS   := cFildes
		cFilJBL   := cFildes
		cFilJCO   := cFildes
	endif	
	
	lPermuta := !Empty( nPermuta ) .and. aRet[nPermuta] == "2"
	
	cCurOri	:= aRet[ nCurOri ]
	cPerOri := aRet[ nPerOri ]
	cHabOri := aRet[ nHabOri ]
	cTurOri := aRet[ nTurOri ]
	cRAPer  := JBH->JBH_CODIDE
	cRAPer  := substr(cRAPer,1,15)
	
	If lTemGrade
		
		JCS->( dbSetOrder(1) )		// JCS_FILIAL+JCS_NUMREQ
		JCS->( dbSeek(xFilial("JCS")+cNumReq) )
		
		cCurso  := JCS->JCS_CURSO
		cPerLet := JCS->JCS_SERIE
		cHabilitacao := JCS->JCS_HABILI
		cTurma  := JCS->JCS_TURMA
		if lSubTurma
			if lTransFil //Requerimento - Transferencia de filial
				cSubTurOri 	:= Posicione("JBE",1,cFilAnt + cSolicOri + cCurOri + cPerOri + cHabOri +cTurOri, "JBE_SUBTUR" )
			else
				cSubTurOri 	:= Posicione("JBE",1,xFilial("JBE") + cSolic + cCurOri + cPerOri + cHabOri +cTurOri, "JBE_SUBTUR" )
			endif
			cSubTurOri := PADR(cSubTurOri, TamSX3("JBE_SUBTUR")[1])
			if JCS->( FieldPos("JCS_SUBTUR") ) > 0
				cSubTur 	:= JCS->JCS_SUBTUR
			endif
		endif
		
	Else
	
		if lSubTurma
			If nSubTurOri <> 0
				cSubTurOri := aRet[ nSubTurOri ]
			Else
				if lTransFil //Requerimento - Transferencia de filial
					cSubTurOri 	:= Posicione("JBE",1,cFilAnt + cSolicOri + cCurOri + cPerOri + cHabOri +cTurOri, "JBE_SUBTUR" )
				else
					cSubTurOri 	:= Posicione("JBE",1,xFilial("JBE") + cSolic + cCurOri + cPerOri + cHabOri +cTurOri, "JBE_SUBTUR" )
				endif
			Endif
			cSubTurOri := PADR(cSubTurOri, TamSX3("JBE_SUBTUR")[1])
		endif	
		
		cCurso  := aRet[ nCurso  ]			// Pega o curso informado no script
		cPerLet := aRet[ nPerLet ]			// Pega o periodo letivo informado no script
		cHabilitacao := aRet[ nHabilitacao ]  // Pega a habilitacao informada no script
		
		If nTurma # 0
			cTurma := aRet[ nTurma ]		// Pega a turma informada no script
		Else
			cTurma := ""
		EndIf
		
		If nTurma # 0 .and. nRAPer # 0
			cRAPer := aRet[ nRAPer ]
		Else
			cRAPer := ""
		EndIf

		If nSubTur # 0
			cSubTur := aRet[ nSubTur ]		// Pega a turma informada no script
		Else
			cSubTur := ""
		EndIf
		
	EndIf
	
	lRet := lPermuta .or. ACTemVaga( cCurso, cPerLet, cHabilitacao, @cTurma, cNumReq )
	
	If lSubTurma
		If Empty(cSubTur)
			cQuery := "select JBE_SUBTUR, count(*) as QTDE "
			cQuery += "  from "+RetSQLName("JBE")+" JBE "
			cQuery += " where JBE_FILIAL 	= '"+xFilial("JBE")+"' "
			cQuery += "   and JBE_CODCUR  	= '"+cCurso+"' "
			cQuery += "   and JBE_PERLET 	= '"+cPerLet+"' "
			cQuery += "   and JBE_HABILI 	= '"+cHabilitacao+"' "
			cQuery += "   and JBE_TURMA 	= '"+cTurma+"' "
			cQuery += "   and JBE_ATIVO in ('1', '2')"
			cQuery += "   and JBE_SUBTUR <> ' ' "
			cQuery += "   and D_E_L_E_T_ <> '*' "
			cQuery += "   group by JBE_SUBTUR"  
			cQuery += "   order by QTDE"
			
			cQuery := ChangeQuery( cQuery )
			dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
			
			( cArqTrb )->( dbGoTop() )
			If ( cArqTrb )->( !eof() )
				cSubTur := ( cArqTrb )->JBE_SUBTUR
			else
				cSubTur := ""				
			Endif
			( cArqTrb )->( dbCloseArea() )	
		Endif
	Endif
	
	IncProc()
	
	If ! lRet
		
		If JBF->JBF_AGVAGA == "1"		//	Aguarda vaga
			RecLock( "JBH", .F. )
			JBH->JBH_STATUS := "5"
			JBH->( MsUnlock() )
		EndIf
		
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se for transferencia de curso, desaloca aluno do curso e    ³
		//³ periodo atual.                                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        if lTransFil
			lTransfCurso := .T.
        else
			lTransfCurso := ( cCurOri # cCurso )
		endif
		
		if lTransFil
			lRet := .T.
		else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se a transferencia ira gerar conflitos na grade do aluno³
			//³caso afirmativo, permite nao concluir a operacao.                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lRet := ACTrfConfl( cSolic, cCurOri, cPerOri, cHabOri, cTurOri, cCurso, cPerlet, cHabilitacao, cTurma, cSubTurOri, cSubTur )
		endif		
		
		if !lRet
			RecLock("JBH", .F.)
			JBH->JBH_STATUS := "3"	// Pendente
			JBH->( msUnlock() )
			
			JBI->( dbSetOrder( 1 ) )
			if JBI->( dbSeek( xFilial("JBI")+JBH->JBH_NUM+aCols[len(aCols),GDFieldPos("JBI_ORDEM")] ) )
				RecLock( "JBI", .F. )
				JBI->JBI_STATUS	:= "3"	// Pendente
				JBI->JBI_DTSAI	:= ctod(space(8))
				JBI->JBI_HRSAI	:= ""
				JBI->( msUnlock() )
			endif
		else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Posiciona o aluno na grade curricular que estah cursando ³
			//³ (JBE_ATIVO="1")                                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lTransFil
				JBE->( dbSetOrder( 3 ) )		// JBE_FILIAL + JBE_ATIVO + JBE_NUMRA + JBE_CODCUR + JBE_PERLET + JBE_HABILI +JBE_TURMA
				JBE->( dbSeek( xFilial( "JBE" ) + "1" + cSolic + cCurOri + cPerOri + cHabOri +cTurOri ) )
			Else 
				//-- Na transferência de filial esse aluno já esta como transferido
				JBE->( dbSetOrder( 3 ) )		// JBE_FILIAL + JBE_ATIVO + JBE_NUMRA + JBE_CODCUR + JBE_PERLET + JBE_HABILI +JBE_TURMA
				JBE->( dbSeek( cFilAnt + "3" + cSolicOri + cCurOri + cPerOri + cHabOri +cTurOri ) )			
			EndIf
			 
			If !lTransFil
				//-- Posiciona na Alocacao da SubTurma
				if lSubTurma
					lAchouST := .F.
					while JBE->( !Eof() ) .And. JBE->( JBE_FILIAL + JBE_ATIVO + JBE_NUMRA + JBE_CODCUR + JBE_PERLET + JBE_HABILI +JBE_TURMA ) == xFilial( "JBE" ) + "1" + cSolic + cCurOri + cPerOri + cHabOri +cTurOri
						if JBE->JBE_SUBTUR == cSubTurOri
							lAchouST := .T.
							Exit
						endif
						JBE->( dbSkip() )
					enddo
	
					//-- Se naum achar a subturma origem na alocacao do aluno
					if !lAchouST
						MsgStop(STR0114+cSubTurOri+STR0115) //"Não foi encontrada a Sub-Tuma "###" na Alocação do Aluno."
						RestArea( aArea )
						Return (.F.)
					endif
				endif 
			EndIf
			
			// Atualiza numero de Requerimento
			cBoleto := JBE->JBE_BOLETO
			cTipo   := JBE->JBE_TIPO
			cKitMat := JBE->JBE_KITMAT
			dDtENC  := JBE->JBE_DTENC
			dDColac := JBE->JBE_DCOLAC
			                        
			DBSelectArea("JBH")
			Begin Transaction
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza a situacao do curso em que o aluno estah matriculado (curso de origem) para transferido ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JBH->( dbSetOrder( 1 ) )	// JBH_FILIAL + JBH_NUM
			JBH->( dbSeek( xFilial( "JBH" ) + cNumReq ) ) //-- Requerimento de Destino
			
			If !lTransFil  //-- Ja alterou quando é transf. de filial em rotina especifica
				JBE->( dbSetOrder( 1 ) )	// JBE_FILIAL + JBE_NUMRA + JBE_CODCUR + JBE_PERLET + JBE_HABILI +JBE_TURMA
				JBE->( dbSeek( xFilial( "JBE" ) + cSolic + cCurOri ) )
				
				While xFilial( "JBE" ) + cSolic + cCurOri == JBE->JBE_FILIAL + JBE->JBE_NUMRA + JBE->JBE_CODCUR .and. ! JBE->(Eof())
					
					If JBE->JBE_ATIVO $ "125" .and. ( lTransfCurso .or. JBE->JBE_PERLET == cPerLet )
						
						If ExistBlock("ACAtAlu1")
							U_ACAtAlu1("JBE")
						EndIf
						
						RecLock( "JBE", .F. )
						JBE->JBE_NUMREQ := cNumReq
						JBE->JBE_ATIVO  := "3"			//	Transferido
						JBE->JBE_DTSITU := dDataBase   //	Data da Transferência
						If ! Empty(nTpTrans) .AND. nTpTrans <> 26
							//preenche o tipo de transferencia somente no curso de origem
							JBE->JBE_TPTRAN := aRet[ nTpTrans ]	// Tipo de Transferencia
						EndIf
						JBE->( MsUnlock() )
						
						if aScan( aTurmas, {|x| x[1]+x[2]+x[3]+x[4] == JBE->( JBE_CODCUR+JBE_PERLET+JBE_TURMA+JBE_HABILI ) } ) == 0						
							aAdd( aTurmas, { JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_TURMA, JBE->JBE_HABILI } )
						endif
						
						If ExistBlock("ACAtAlu2")
							U_ACAtAlu2("JBE")
						EndIf
						If nTpTrans <> 26
							If TCCanOpen(RetSqlName("JJ2"))
				   				JJ2->( dbSetOrder( 1 ) )
					   			If JJ2->( dbSeek( xFilial( "JJ2" ) + JBE->JBE_NUMRA + JBE->JBE_CODCUR ) )
					   				While xFilial( "JJ2" )+ JBE->JBE_NUMRA + JBE->JBE_CODCUR  == AllTrim( JJ2->JJ2_FILIAL + JJ2->JJ2_NUMRA + JJ2->JJ2_CURSO ) .and. !JJ2->(Eof())
										RecLock( "JJ2", .F. )	
										JJ2->JJ2_ATIVO  := "2"	
						   				JJ2->( MsUnlock() )
						   			    						   			   
						   				JJ2->(dbSkip())
						   			End 
						   			
					   				cQuery1 := " UPDATE "
							   		cQuery1 += " " + RetSQLName("SE1") + " "
							   		cQuery1 += " SET E1_NUMPRO = '' "
									cQuery1 += " where E1_FILIAL = '"+xFilial("SE1")+"' "
									cQuery1 += " and E1_NUMRA = '"+ JBE->JBE_NUMRA +"' "
								   	cQuery1 += "  and Substring(E1_NRDOC,1,"+Str(Tamsx3("JAH_CODIGO")[1])+") = '"+ JBE->JBE_CODCUR +"' " 
								  	cQuery1 += " and D_E_L_E_T_ = ' '         "  
								   	
									TcSqlExec( cQuery1 )
						   			
							    Endif
							Endif
							
							ACDifer(JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, .T., .F.)
						Endif
						
					EndIf
					
					JBE->(dbSkip())
					
				End  
			EndIf
			
			If lTransfCurso .and. !lPermuta   //-- Cancela o Jar Anterior
				JBE->( AcaVerJAR( cCurOri, cPerOri, cHabOri, 5, IIF(!lTransFil, cFilDes ,cFilAnt) ) )
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Desaloca o aluno do curso, periodo e turma                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if !lPermuta
				JBE->( AcaVerJBO( cCurOri, cPerOri, cHabOri, cTurOri, 5, IIF(!lTransFil, cFilDes ,cFilAnt) ) )
			endif
			
			IncProc()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Desaloca o aluno das disciplinas do curso, periodo e turma  ³
			//| atuais.													    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aDiscip := {}
			cFilJC7Uso := IIF(!lTransFil, cFilJC7,cFilAnt) //-- Se for tranferencia de filial desaloca da filial antiga!
			JC7->( dbSetOrder( 1 ) )
			if lTransFil //Requerimento - Transferencia de filial
				cSeekJC7 := cFilJC7Uso + cSolicOri + cCurOri + cPerOri + cHabOri + cTurOri
			else
				cSeekJC7 := cFilJC7Uso + cSolic + cCurOri + cPerOri + cHabOri + cTurOri
			endif
			JC7->( dbSeek( cSeekJC7 ) )
			
			While JC7->( ! EoF() .and. JC7_FILIAL + JC7_NUMRA + JC7_CODCUR + JC7_PERLET + JC7_HABILI + JC7_TURMA == cSeekJC7 )

				if lSubTurma .And. !Empty(JC7->JC7_SUBTUR) .And. JC7->JC7_SUBTUR <> cSubTurOri
					JC7->( dbSkip() )
					loop
				endif
				
				if !Empty( JC7->JC7_OUTCUR ) .and. !lTransFil .and. !lTransfCurso
					JC7->( dbSkip() )
					nRecJC7 := JC7->( Recno() )
					JC7->( dbSkip(-1) )
					   
					RecLock("JC7", .F.)
					JC7->JC7_CODCUR := cCurso
					JC7->JC7_PERLET := cPerLet
					JC7->JC7_HABILI := cHabilitacao
					JC7->JC7_TURMA  := cTurma
					if lSubTurma .And. !Empty(JC7->JC7_SUBTUR)
						JC7->JC7_SUBTUR  := cSubTur //IIf(JC7->JC7_SUBTUR == cSubTurOri,cSubTur,JC7->JC7_SUBTUR)
					endif
					JC7->( MsUnLock() )
					
					cChaveAnt := xFilial("JC7")+JC7->( JC7_CURORI+JC7_PERORI+JC7_HABORI+JC7_TURORI+JC7_DISORI )
					if JC7->( dbSeek( cChaveAnt ) )
						while JC7->( JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA ) == cChaveAnt
							RecLock("JC7", .F.)
							JC7->JC7_CURDP := cCurso
							JC7->JC7_PERDP := cPerlet
							JC7->JC7_HABDP := cHabilitacao
							JC7->JC7_TURDP := cTurma
							JC7->( MsUnLock() )
							JC7->( dbSkip() )
						end
					endif
					
					JC7->( dbGoTo( nRecJC7 ) )
					loop
				endif
				
				// Se nao encontrar, entao a vaga da disciplina ainda nao foi liberada
				If Posicione("JAS",2,cFilJC7Uso + JC7->JC7_CODCUR + JC7->JC7_PERLET + JC7->JC7_HABILI + JC7->JC7_DISCIP,"JAS_ESCDIA") == "1"
					nDiscip := aScan( aDiscip, { |x| x[1] + x[2] + x[3] + x[4] + x[5] + x[6] + x[7] + x[8] == JC7->JC7_DISCIP + JC7->JC7_CODLOC + JC7->JC7_CODPRE + JC7->JC7_ANDAR + JC7->JC7_CODSAL + JC7->JC7_DIASEM + JC7->JC7_HORA1 + JC7->JC7_HORA2 })
				Else
					nDiscip := aScan( aDiscip, { |x| x[1] + x[2] + x[3] + x[4] + x[5] == JC7->JC7_DISCIP + JC7->JC7_CODLOC + JC7->JC7_CODPRE + JC7->JC7_ANDAR + JC7->JC7_CODSAL })
				EndIf
				
				// Libera a vaga na disciplina do curso/turma que estah saindo
				If Empty( nDiscip )
					
					AAdd( aDiscip, { JC7->JC7_DISCIP, JC7->JC7_CODLOC, JC7->JC7_CODPRE, JC7->JC7_ANDAR, JC7->JC7_CODSAL, JC7->JC7_DIASEM, JC7->JC7_HORA1, JC7->JC7_HORA2 })
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Desfaz a reserva da disciplina na sala de aula para disciplina que  ³
					//³ exija controle de vagas. JAE_CONVAG == "1".							³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					JC7->( AcaVerJCE( JC7_CODCUR, JC7_PERLET, JC7_HABILI, JC7_TURMA, JC7_DISCIP, JC7_CODLOC, JC7_CODPRE, JC7_ANDAR, JC7_CODSAL, JC7_DIASEM, JC7_HORA1, JC7_HORA2, 5, IIF(!lTransFil, cFilDes ,cFilAnt) ) )
				EndIf
				AADD(aSituacAnt,{JC7->JC7_NUMRA, JC7->JC7_CODCUR , JC7->JC7_PERLET , JC7->JC7_HABILI , JC7->JC7_TURMA,JC7->JC7_DISCIP,JC7->JC7_SITDIS,JC7->JC7_SITUAC})
					
				If lTemGrade
					RecLock( "JC7", .F. )
					JC7->JC7_SITDIS := "008"	// Transferido
					JC7->JC7_SITUAC := "9"		// Cancelado
					JC7->JC7_NUMPRO := cNumReq
					JC7->( MsUnlock() )
				EndIf
				
				JC7->( dbSkip() )
				
			End 
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gera cabecalho da grade de disciplinas do aluno para os semestres anteriores ³
			//³ ao informado na analise da grade                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lTransfCurso
				
				nPerUlt := Val( cPerLet ) - 1
				
				For nInd := 1 to nPerUlt
					
					cTurDest := ""
					cHabDest := AcTrazHab(cCurso, StrZero( nInd, 2 ), cHabilitacao)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Busca uma turma valida para o periodo letivo em questao³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					JBO->( dbSetOrder(1) ) //JBO_FILIAL+JBO_CODCUR+JBO_PERLET+JBO_HABILI+JBO_TURMA
					if JBO->( dbSeek( xFilial("JBO")+cCurso+StrZero( nInd, 2 )+cHabDest+cTurma ) )
						cTurDest := cTurma
					else
						//Procura por alguma turma no periodo letivo em questao
						JBO->( dbSeek( xFilial("JBO")+cCurso+StrZero( nInd, 2 )+cHabDest ) )
						while JBO->( !eof() ) .and. JBO->JBO_FILIAL+JBO->JBO_CODCUR+JBO->JBO_PERLET+JBO->JBO_HABILI == xFilial("JBO")+cCurso+StrZero( nInd, 2 )+cHabDest
							if AcaVerJBO(cCurso, StrZero( nInd, 2 ), cHabDest, JBO->JBO_TURMA, 4)
								cTurDest := JBO->JBO_TURMA
								exit
							endif
							JBO->( dbSkip() )
						end
						if empty(cTurDest)
							if JBO->( dbSeek( xFilial("JBO")+cCurso+StrZero( nInd, 2 )+cHabDest ) ) .and. !empty(JBO->JBO_TURMA)
								cTurDest := JBO->JBO_TURMA
							else
								cTurDest := cTurma
							endif
						endif
					endif
					
					JBE->( dbSetOrder(1) )
					if JBE->( !dbSeek( cFilJBE+cSolic+cCurso+StrZero( nInd, 2 )+cHabDest+cTurDest)) .or. ( JBE->(Found()) .and. JBE->(FieldPos("JBE_SEQ")) > 0 )
						RecLock( "JBE", .T. )
					Else
						RecLock( "JBE", .F. )
					Endif
						
						JBE->JBE_FILIAL := cFilJBE
						JBE->JBE_NUMRA  := cSolic
						JBE->JBE_CODCUR := cCurso
						JBE->JBE_PERLET := StrZero( nInd, 2 )
						JBE->JBE_HABILI := cHabDest
						JBE->JBE_TURMA  := cTurDest
						if lSubTurma
							JBE->JBE_SUBTUR := cSubTur
						endif
						JBE->JBE_TIPO   := "1" // 1=Série Normal
						JBE->JBE_ATIVO  := "2"
						JBE->JBE_SITUAC := "2"
						JBE->JBE_DTMATR := dDataBase
						JBE->JBE_ANOLET := Posicione( "JAR", 1, cFilJAR + cCurso + StrZero( nInd, 2 ) + JBE->JBE_HABILI, "JAR_ANOLET" )
						JBE->JBE_PERIOD := Posicione( "JAR", 1, cFilJAR + cCurso + StrZero( nInd, 2 ) + JBE->JBE_HABILI, "JAR_PERIOD" )
						JBE->JBE_DTSITU := dDataBase
						JBE->JBE_BOLETO := Replicate( "X", TamSX3( "JBE_BOLETO" )[1] )
						JBE->JBE_KITMAT := cKitMat
						JBE->JBE_DTENC	:= dDtENC
						JBE->JBE_DCOLAC := dDColac
						
						if JBE->(FieldPos("JBE_SEQ")) > 0
							JBE->JBE_SEQ    := ACSequence(cSolic, cCurso, StrZero( nInd, 2 ), cTurDest, cHabDest)
						endif
						
						JBE->( MsUnlock() )
						
						//Adiciona no Array os registros criados na JBE para o curso destino
						if JBE->(FieldPos("JBE_SEQ")) > 0
							aAdd( aJBECurDes, {JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, JBE->JBE_TURMA, JBE->JBE_SEQ } )
						else
							aAdd( aJBECurDes, {JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, JBE->JBE_TURMA } )
						endif
						
						If TCCanOpen(RetSqlName("JJ2"))
							JJ2->( dbSetOrder( 1 ) )
				   			If JJ2->( dbSeek( xFilial( "JJ2" ) + JBE->JBE_NUMRA + JBE->JBE_CODCUR ) )
				   				While xFilial( "JJ2" )+ JBE->JBE_NUMRA + JBE->JBE_CODCUR  == AllTrim( JJ2->JJ2_FILIAL + JJ2->JJ2_NUMRA + JJ2->JJ2_CURSO ) .and. !JJ2->(Eof())
									RecLock( "JJ2", .F. )	
									JJ2->JJ2_ATIVO  := "2"	
					   				JJ2->( MsUnlock() )
					   			   
					   				JJ2->(dbSkip())
					   			End 
					   			cQuery1 := " UPDATE "
						   		cQuery1 += " " + RetSQLName("SE1") + " "
						   		cQuery1 += " SET E1_NUMPRO = '' "
								cQuery1 += " where E1_FILIAL = '"+xFilial("SE1")+"' "
								cQuery1 += " and E1_NUMRA = '"+ JBE->JBE_NUMRA +"' "
							   	cQuery1 += "  and Substring(E1_NRDOC,1,"+Str(Tamsx3("JAH_CODIGO")[1])+") = '"+ JBE->JBE_CODCUR +"' " 
							  	cQuery1 += " and D_E_L_E_T_ = ' '         "  
							   	
								TcSqlExec( cQuery1 )
					   			
					   			
						    Endif
						Endif
						ACDifer(JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, .T., .F.)
						
						if aScan( aTurmas, {|x| x[1]+x[2]+x[3]+x[4] == JBE->( JBE_CODCUR+JBE_PERLET+JBE_TURMA+JBE_HABILI ) } ) == 0						
							aAdd( aTurmas, { JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_TURMA, JBE->JBE_HABILI } )
						endif
						
				Next nInd
				
			EndIf
			
			IncProc()
			
			cAnolet	:= Posicione( "JAR", 1, cFilJAR + cCurso + cPerLet + cHabilitacao, "JAR_ANOLET" )
			cPeriod	:= Posicione( "JAR", 1, cFilJAR + cCurso + cPerLet + cHabilitacao, "JAR_PERIOD" )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gera nova grade do aluno para o curso e turma solicitado ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If JBE->( !dbSeek( cFilJBE+cSolic+cCurso+cPerLet+cHabilitacao+cTurma)) .or. ( JBE->( Found() ) .and. JBE->(FieldPos("JBE_SEQ")) > 0 )
				RecLock( "JBE", .T. )
			Else
				RecLock( "JBE", .F. )
			EndIf
			
			JBE->JBE_FILIAL := cFilJBE
			JBE->JBE_NUMRA  := cSolic
			JBE->JBE_CODCUR := cCurso
			JBE->JBE_PERLET := cPerLet
			JBE->JBE_HABILI := cHabilitacao
			JBE->JBE_TURMA  := cTurma
			if lSubTurma
				JBE->JBE_SUBTUR := cSubTur
			endif
			JBE->JBE_TIPO   := iif( cTipo $ "346", cTipo, iif( cTipo == "5", "4", "1" ) )		// 3=Regular-Acao Judicial
			JBE->JBE_ATIVO  := "1"
			JBE->JBE_SITUAC := "2"
			JBE->JBE_DTMATR := dDataBase
			JBE->JBE_ANOLET := cAnolet
			JBE->JBE_PERIOD := cPeriod
			JBE->JBE_DTSITU := dDataBase
			JBE->JBE_KITMAT := cKitMat
			JBE->JBE_DTENC  := dDtENC
			JBE->JBE_DCOLAC := dDColac
			if JBE->( FieldPos("JBE_SEQ") ) > 0
				JBE->JBE_SEQ    := ACSequence(cSolic, cCurso, cPerLet, cTurma, cHabilitacao)
				cJBE_Seq 		:= JBE->JBE_SEQ
			endif

			
			// Gera os novos vencimentos do Boleto de pagamento
			If ! Empty( cBoleto )
				if cCurso+cPerlet == cCurOri+cPerOri
					JBE->JBE_BOLETO := cBoleto
					cGerado := ""
				else
			 		//Query para verificar quantas parcelas foram geradas ate a database
					cQuery := "SELECT COUNT (DISTINCT JCC_DATA) QUANT " 
					cQuery += " FROM " +RetSQLName("JCC")+" JCC, "
					cQuery += RetSQLName("JB5")+" JB5 " 
					cQuery += " WHERE JCC_FILIAL = '"+xFilial("JCC")+"' and JCC.D_E_L_E_T_ = ' ' "
					cQuery += "   AND JB5_FILIAL = '"+xFilial("JB5")+"' and JB5.D_E_L_E_T_ = ' ' "
					cQuery += "   AND JCC_CODFIN = JB5_CODFIN " 
					cQuery += "   AND JB5_CODCUR = '" + cCurOri + "' "
					cQuery += "   AND JB5_PERLET = '" + cPerori + "' "
		            cQuery += "   AND JCC_DATA < '" + dtos(dDataBase) + "' "     
		            
		            cQuery := ChangeQuery( cQuery )
					dbUseArea( .t., "TopConn", TCGenQry(,,cQuery),"QRYTRB", .F., .F. )
					
					nQtdBol := QRYTRB->QUANT
					QRYTRB->( dbCloseArea() )
					
					If Len( AllTrim( cBoleto ) ) == (TamSX3( "JBE_BOLETO" )[1])
						JBE->JBE_BOLETO := substr(cBoleto,1,nQtdBol-1)
						cGerado := substr(cBoleto,nQtdBol,1)
					Else
						JBE->JBE_BOLETO := substr(cBoleto,1,nQtdBol)
						cGerado := substr(cBoleto,nQtdBol,1)
					EndIf                                               
					
					cDia    := Posicione( "JB5", 1, xFilial( "JB5" ) + cCurOri + cPerOri + cHabOri + StrZero(nQtdBol,2), "JB5_PAGTO1" )
		
					If Empty(cDia)
						cDia    := Posicione( "JB5", 1, xFilial( "JB5" ) + cCurOri + cPerOri + cHabOri + "01", "JB5_PAGTO1" )
					EndIf
					
					If Empty(cDia)
						cDia    := Str(Day(Posicione( "JCC", 5, xFilial( "JCC" ) + JB5->JB5_CODFIN +StrZero(nQtdBol,2), "JCC_DATA" )))
					EndIf						
		

					If ! Empty(cGerado) .and. Day(dDatabase) > val(cDia)

						JBE->JBE_BOLETO := Alltrim(JBE->JBE_BOLETO)+cGerado
					EndIf
				EndIf
			EndIf
			
			JBE->( MsUnlock() )
			
			if aScan( aTurmas, {|x| x[1]+x[2]+x[3]+x[4] == JBE->( JBE_CODCUR+JBE_PERLET+JBE_TURMA+JBE_HABILI ) } ) == 0						
				aAdd( aTurmas, { JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_TURMA, JBE->JBE_HABILI } )
			endif

			If ExistBlock("ACAtAlu2")
				U_ACAtAlu2("JBE")
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se for transferencia de curso, aloca o aluno no novo curso  ³
			//³ e turma.                                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lTransfCurso .and. !lPermuta
				AcaVerJAR( cCurso, cPerLet, cHabilitacao, 6 )    //-- Alocacao do aluno na filial de destino
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Efetiva o aluno no curso, periodo e turma                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if !lPermuta
				AcaVerJBO( cCurso, cPerLet, cHabilitacao, cTurma, 6 )//-- Alocacao do aluno na filial de destino
			endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Busca grade de disciplinas padrao do novo curso escolhido     ³
			//³ e gera a grade do aluno se nao for transferencia de veteranos |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aDiscip := {}
			
			If ! lTemGrade
				
				JBL->( dbSetOrder( 1 ) )
				JBL->( dbSeek( cFilJBL + cCurso + cPerLet + cHabilitacao + alltrim(cTurma) ) )
				
				cDisJblDpl	:= ""
				While JBL->( ! EoF() ) .and. alltrim(JBL->( JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA )) == Alltrim(xFilial( "JBL" ) + cCurso + cPerLet + cHabilitacao + cTurma)

					if lSubTurma .And. !Empty(JBL->JBL_SUBTUR) .And. JBL->JBL_SUBTUR <> cSubTur
						JBL->( dbSkip() )
						Loop
					endif
				
					JC7->( dbSetOrder( 1 ) )

					if !(JBL->JBL_CODDIS+JBL->JBL_HORA1 + JBL->JBL_DIASEM $ cDisJblDpl) 
						cDisJblDpl	:= JBL->JBL_CODDIS+JBL->JBL_HORA1+ JBL->JBL_DIASEM
						
						//JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP+JC7_CODLOC+JC7_CODPRE+JC7_ANDAR+JC7_CODSAL+JC7_DIASEM+JC7_HORA1
						If JC7->( dbSeek( xFilial( "JC7" ) + cSolic + cCurOri + cPerOri + cHabOri + cTurOri + JBL->JBL_CODDIS + JBL->JBL_CODLOC + JBL->JBL_CODPRE + JBL->JBL_ANDAR + JBL->JBL_CODSAL + JBL->JBL_DIASEM + JBL->JBL_HORA1) )
						
							aDados := {}
							
							Do While JC7->( ! EoF() .And. xFilial( "JC7" ) + JC7_NUMRA + JC7_CODCUR + JC7_PERLET + JC7_HABILI + JC7_TURMA + JC7_DISCIP +JC7_CODLOC+JC7_CODPRE+JC7_ANDAR+JC7_CODSAL+JC7_DIASEM+JC7_HORA1==;
								xFilial( "JC7" ) + cSolic + cCurOri + cPerOri + cHabOri + cTurOri + JBL->JBL_CODDIS + JBL->JBL_CODLOC + JBL->JBL_CODPRE + JBL->JBL_ANDAR + JBL->JBL_CODSAL + JBL->JBL_DIASEM + JBL->JBL_HORA1)
								
								if lSubTurma .And. !Empty(JC7->JC7_SUBTUR) .And. JC7->JC7_SUBTUR <> cSubTurOri .and. !Empty(JC7->JC7_OUTCUR) 
									JC7->( dbSkip() )
									Loop
								endif
							
								If JC7->JC7_SITDIS $ "001/002/003/006/010/011"	// Adaptacao / DP / Dispensado / Tutoria / Matriculado / Dispensado por Competencia Adquirida
									
									SX3->( dbSetOrder( 1 ) )
									SX3->( dbSeek( "JC7" ) )
									While SX3->( ! Eof() .And. ( X3_ARQUIVO == "JC7" ) )
										If SX3->X3_CONTEXT # "V"
											AAdd( aDados, { SX3->X3_CAMPO, JC7->( FieldGet( FieldPos( SX3->X3_CAMPO ) ) ) } )
										Endif
										SX3->( dbSkip() )
									End
									
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³ Gera tabela JC7 matriculando o aluno na disciplina ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									ACTransfJC7( cCurso, cPerLet, cHabilitacao, cTurma, JBL->JBL_CODDIS, JC7->JC7_SITDIS, JC7->JC7_SITUAC, @aDiscip, cSolic, aDados,,JBH->JBH_NUM, if(lSubTurma .And. !Empty(JBL->JBL_SUBTUR), cSubTur, ""), cFildes )
									
									Exit
									
								EndIf
								
								JC7->( dbSkip() )
								
							End
							
						Else
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Gera tabela JC7 matriculando o aluno na nova disciplina ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							JAS->( dbSetOrder( 2 ) )
							JAS->( dbSeek( cFilJAS + cCurso + cPerLet + cHabilitacao + JBL->JBL_CODDIS ) )
							
							If JAS->JAS_TIPO == "1"	 // Disciplina obrigatoria
								ACTransfJC7( cCurso, cPerLet, cHabilitacao, cTurma, JBL->JBL_CODDIS, "010", "1", @aDiscip, cSolic,,,JBH->JBH_NUM, if(lSubTurma .And. !Empty(JBL->JBL_SUBTUR), cSubTur, ""), cFildes , .F.)
							ElseIf !lTransfCurso .and. cPerOri == cPerlet .and. cHabOri == cHabilitacao
								//Se disciplina for optativa, e for de mesmo curso vigente,periodo e habilitação gera JC7 destino conforme a origem
								//JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP+JC7_CODLOC+JC7_CODPRE+JC7_ANDAR+JC7_CODSAL+JC7_DIASEM+JC7_HORA1
								If JC7->( dbSeek( xFilial( "JC7" ) + cSolic + cCurOri + cPerOri + cHabOri + cTurOri + JBL->JBL_CODDIS ) )
									ACTransfJC7( cCurso, cPerLet, cHabilitacao, cTurma, JBL->JBL_CODDIS, JC7->JC7_SITDIS, JC7->JC7_SITUAC, @aDiscip, cSolic,,,JBH->JBH_NUM, if(lSubTurma .And. !Empty(JBL->JBL_SUBTUR), cSubTur, ""), cFildes )
								EndIf
							EndIf
							
						EndIf
					Endif					
					JBL->( dbSkip() )
					
				End
				
				// Atualiza semestres anteriores
				If lTransfCurso
					
					nPerUlt := Val( cPerLet ) - 1
					
					For nInd := 1 to nPerUlt
						
						cPer2 := StrZero(nInd,2)
						
						cHabDest := AcTrazHab(cCurso, StrZero( nInd, 2 ), cHabilitacao)
						
						JBL->( dbSetOrder( 1 ) )
						If JBL->( ! dbSeek( cFilJBL + cCurso + cPer2 + cHabDest + cTurma ) )
							JBL->( dbSeek( cFilJBL + cCurso + cPer2 + cHabDest ) )
						EndIf
						cTur2 := JBL->JBL_TURMA
						
						cDisJblDpl	:= ""
						While JBL->( !EoF() ) .and. JBL->( JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA ) == cFilJBL + cCurso + cPer2 + cHabDest + cTur2
							
							if lSubTurma .and. !Empty(JBL->JBL_SUBTUR) .And. JBL->JBL_SUBTUR <> cSubTur
								JBL->( dbSkip() )
								Loop
							endif
							
							JC7->( dbSetOrder( 4 ) ) // JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_DISCIP+JC7_PERLET+JC7_TURMA
							// inicio de processo de duplicidades de Disciplinas e horarios na grade de dias diferentes
							//	Ex
							//	Curso	Periodo		Turma	Habili	Hora1	Hora2	Discipl		Dia inicio		Dia Termino
							//  000068	01			123A			09:00	12:00	ADM024		01/08/06		08/08/06
							//	000068	01			123A			09:00	12:00	ADM024		15/08/06		22/08/06
							//  000068  01 			123A			09:00	12:00	ADM024		29/08/06		05/09/06
							if !(JBL->JBL_CODDIS+JBL->JBL_HORA1+JBL->JBL_DIASEM $ cDisJblDpl) 
								cDisJblDpl	:= JBL->JBL_CODDIS+JBL->JBL_HORA1+JBL->JBL_DIASEM
								If JC7->( dbSeek( xFilial( "JC7" ) + cSolic + cCurOri + JBL->JBL_CODDIS ) )
									cTur3 := JC7->JC7_TURMA
									
									If JC7->(JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_DISCIP == xFilial( "JC7" ) + cSolic + cCurOri + JBL->JBL_CODDIS )
									    
									    aDados := {}
									    
									    If JC7->(JC7_HABILI+JC7_TURMA) <> cHabDest + cTur3
											JC7->( dbSkip() )
											Loop
										endif

										if lSubTurma .and. !Empty(JC7->JC7_SUBTUR) .and. JC7->JC7_SUBTUR <> cSubTurOri .and. !Empty(JC7->JC7_OUTCUR)
											JC7->( dbSkip() )
											Loop
										endif
										
										If JC7->JC7_SITDIS $ "001/002/003/006/010/011" // Adaptacao / DP / Dispensado / Tutoria / Matriculado / Dispensado por Competencia Adquirida
											
											SX3->( dbSetOrder( 1 ) )
											SX3->( dbSeek( "JC7" ) )
											While SX3->( ! Eof() .And. ( X3_ARQUIVO == "JC7" ) )
												If SX3->X3_CONTEXT # "V"
													AAdd( aDados, { SX3->X3_CAMPO, JC7->( FieldGet( FieldPos( SX3->X3_CAMPO ) ) ) } )
												Endif
												SX3->( dbSkip() )
											Enddo
											//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
											//³ Gera tabela JC7 matriculando o aluno na disciplina ³
											//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
											ACTransfJC7( cCurso, JC7->JC7_PERLET, JC7->JC7_HABILI, cTurma, JBL->JBL_CODDIS, JC7->JC7_SITDIS, JC7->JC7_SITUAC, @aDiscip, cSolic, aDados,, cNumReq, if(lSubTurma .And. !Empty(JC7->JC7_SUBTUR), cSubTur, ""), cFildes )
											
										EndIf
										
										JC7->( dbSkip() )
										
									Endif
								
								Else
									
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³ Gera tabela JC7 matriculando o aluno na nova disciplina ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									JAS->( dbSetOrder( 2 ) )
									JAS->( dbSeek( cFilJAS + cCurso + cPerLet + cHabDest + JBL->JBL_CODDIS ) )
									
									If JAS->JAS_TIPO == "1"		// Disciplina obrigatoria
										ACTransfJC7( cCurso, cPer2, cHabDest, cTurma, JBL->JBL_CODDIS, "010", "A", @aDiscip, cSolic,,, cNumReq, if(lSubTurma .And. !Empty(JBL->JBL_SUBTUR), cSubTur, ""), cFildes )
									EndIf
									
								EndIf
							endif // termino de processo de duplicidades de horarios na grade de dias diferentes
							JBL->( dbSkip() )
							
						EndDo
						
					Next nInd
				endif
				
				IncProc()
				
				lMsmCuPad := AcMsmCuPad(cCurOri, cCurso) //Verifica se eh o mesmo curso padrao
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza situação do aluno e das disciplinas do curso de origem em que o aluno estava matriculado ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				JC7->( dbSetOrder( 1 ) )
				JC7->( dbSeek( xFilial( "JC7" ) + cSolic + cCurOri + cPerOri + cHabOri + cTurOri ) )
				
				While JC7->( ! EoF() .And. xFilial( "JC7" ) + JC7_NUMRA + JC7_CODCUR + JC7_PERLET + JC7_HABILI + JC7_TURMA == xFilial( "JC7" ) + cSolic + cCurOri + cPerOri + cHabOri + cTurOri )
				 	
				 	lCancelDis := .T.
				 	
					//Atualiza os registros das disciplinas que o aluno esta cursando em outros cursos (DEP/TUT/ADA)
					if lTransfCurso .and. !Empty( JC7->JC7_OUTCUR )
						
						if lMsmCuPad //Verifica se eh o mesmo curso padrao
						
							lCancelDis := .F.
							
							JC7->( dbSkip() )
							nRecJC7 := JC7->( Recno() )
							JC7->( dbSkip(-1) )
							   
							RecLock("JC7", .F.)
							JC7->JC7_CODCUR := cCurso
							JC7->JC7_PERLET := cPerLet
							JC7->JC7_HABILI := cHabilitacao
							JC7->JC7_TURMA  := cTurma
							if lSubTurma .And. !Empty(JC7->JC7_SUBTUR)
								JC7->JC7_SUBTUR  := cSubTur //IIf(JC7->JC7_SUBTUR == cSubTurOri,cSubTur,JC7->JC7_SUBTUR)
							endif
							if JC7->JC7_CURORI == cCurOri
								JC7->JC7_CURORI := cCurso
							endif
							if JC7->(FieldPos("JC7_SEQ")) > 0
								JC7->JC7_SEQ := cJBE_Seq
							endif
							JC7->( MsUnLock() )
							
							JC7->( dbGoTo( nRecJC7 ) )
							loop
						endif
					
					endif
					
					if lCancelDis
					
						if lSubTurma .and. !Empty(JC7->JC7_SUBTUR) .and. JC7->JC7_SUBTUR <> cSubTurOri .and. !Empty(JC7->JC7_OUTCUR)
							JC7->( dbSkip() )
							Loop
						endif
						AADD(aSituacAnt,{JC7->JC7_NUMRA, JC7->JC7_CODCUR , JC7->JC7_PERLET , JC7->JC7_HABILI , JC7->JC7_TURMA,JC7->JC7_DISCIP,JC7->JC7_SITDIS,JC7->JC7_SITUAC})
						
						RecLock( "JC7", .F. )
						JC7->JC7_SITDIS := "008"	// Transferido
						JC7->JC7_SITUAC := "9"		// Cancelado
						JC7->JC7_NUMPRO := cNumReq
						JC7->( MsUnlock() )
						
					endif
					
					JC7->( dbSkip() )
					
				End
				
				//Atualiza regitros da JC7 de periodos anteriores cursados em outros cursos (ADA/DEP/TUT)
				if lTransfCurso .and. lMsmCuPad //Verifica se eh o mesmo curso padrao
					AcAtJC7Out(cSolic, cCurOri, cPerOri, cHabOri, cTurOri, cCurso, cPerLet, cHabilitacao, cTurma, aJBECurDes)
				endif
				
			Else
				
				IncProc()
				
				JCT->( dbSetOrder(1) )		// JCT_FILIAL+JCT_NUMREQ+JCT_PERLET+JCT_DISCIP
				JCT->( dbSeek(xFilial("JCT")+JBH->JBH_NUM ) )
				
				While JCT->( ! EoF() .and. JCT->JCT_NUMREQ == JBH->JBH_NUM )
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Caso esteja em um periodo letivo maior que o especificado na analise, ³
					//³ nao gera grade de disciplinas para o aluno                            ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If Val( JCT->JCT_PERLET ) > Val( cPerLet )
						Exit
					EndIf   
					      
					if !Empty(JCT->JCT_HABILI) .And. JCT->JCT_HABILI <> cHabilitacao
						JCT->( dbSkip() )
						Loop
					endif
					
					cSituacao := If( JCT->JCT_SITUAC == "003", "8", iif( JCT->JCT_SITUAC $ "001|002", "A", "1" ) )
					cSitDis   := JCT->JCT_SITUAC
					nRecno := 0
					cDisEqv := ""
					
					If JCT->JCT_SITUAC <> "003" .and. Val( JCT->JCT_PERLET ) < Val( cPerLet )
						
						JC7->( dbSetOrder( 3 ) )
						IF JC7->( ! dbSeek( xFilial( "JC7" ) + cSolic + JCT->JCT_DISCIP ) )
							//localiza pela disciplina equivalente
							If ACEquiv( cSolic, JCT->JCT_DISCIP, .T., .T., .T., .T.,@cDisEqv )
								JC7->( dbSeek( xFilial( "JC7" ) + cSolic + cDisEqv ) )							
							EndIf	
						Else 
							cDisEqv := JCT->JCT_DISCIP
						EndIf
						
						While JC7->( ! EoF() .and. JC7_NUMRA + JC7_DISCIP == cSolic + cDisEqv )
							
							If JC7->( JC7_SITDIS $ "001;010;002;006" .and. JC7_SITUAC $ "23458" )
								nRecno := JC7->(Recno())
								cSituacao := JC7->JC7_SITUAC
								cSitDis	  := JC7->JC7_SITDIS
							EndIf
							
							JC7->( dbSkip() )
							
						End
						
					EndIF
					
					//Atualiza JCT com a medfim, caso tenha grade na JCT 
					//Controla os parametros MV_ACDPMX e MV_ACSTAG se verdadeiro e disciplina for dp ou adaptacao
					//entao zera a medfim, para que nao saia no boletim a media antiga
					If nRecno > 0
					    //Reposiciona a JC7 caso o tenha entrado no looping acima
					    if alltrim(JC7->JC7_DISCIP) != alltrim(JCT->JCT_DISCIP)
					    	JC7->( dbSeek( xFilial( "JC7" ) + cSolic + cDisEqv ) )
					    endif
					    
					    if lMV_ACDPMX .and. lMV_ACSTAG .and. alltrim(JCT->JCT_SITUAC) $ "|001|002|006|"
							nMedFim := 0
						else
						   nMedFim  := JC7->JC7_MEDFIM
						endif 
						
						JC7->(dbGoto(nRecno))
						JCT->(RecLock("JCT",.F.))
						JCT->JCT_MEDFIM := nMedFim
						JCT->JCT_MEDCON := JC7->JC7_MEDCON
						JCT->(MsUnlock())
					EndIF
					
					JBE->( dbSetOrder(1) )
					JBE->( dbSeek( cFilJBE+cSolic+cCurso+JCT->JCT_PERLET+JCT->JCT_HABILI ))
					//Busca o ultimo registro gravado na JBE para o periodo letivo em questao
					//para pegar a Turma correta
					while JBE->( !EoF() .and. JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JCT->JCT_HABILI == cFilJBE+cSolic+cCurso+JCT->JCT_PERLET+JCT->JCT_HABILI )
						cTurDest := JBE->JBE_TURMA
						JBE->( dbSkip() )
					end
					
					JBL->( dbSetOrder( 1 ) ) // JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_TURMA+JBL_CODDIS
					JBL->( dbSeek( cFilJBL + cCurso + JCT->JCT_PERLET + JCT->JCT_HABILI + cTurDest + JCT->JCT_DISCIP ) )
					
					While JBL->( ! EoF() .And. JBL_FILIAL + JBL_CODCUR + JBL_PERLET + JBL_HABILI + JBL_TURMA + JBL_CODDIS == cFilJBL + cCurso + JCT->JCT_PERLET + JCT->JCT_HABILI + cTurDest + JCT->JCT_DISCIP )
						
						if lSubTurma .and. !Empty(JBL->JBL_SUBTUR) .And. JBL->JBL_SUBTUR <> cSubTur
							JBL->( dbSkip() )
							Loop
						endif
                        
                        if JCT->JCT_SITUAC == '011' //se situacao for dispensado
                        	cSituacao := '8'
                        	cSitDis   := '011'
                        elseif JCT->JCT_SITUAC == '010' 
                        	nB := aScan( aSituacAnt, { |x|  x[1] + x[2] + x[6] == JC7->(cSolic+cCurOri+JCT->JCT_DISCIP)})
                        	If nB == 0 
                        		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Requerimento de Reprovação sempre a rotina de Equivalências³
								//³deve retornar cursando para as Disciplinas.                ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                        		if lRetRepr 
                        			lAprovado  := .f.
                        			lReprovado := .f. 
                        		else
                        			lAprovado  := .t.
                        			lReprovado := .t.	
                        		endif
                        		// localiza disciplina equivalente
                        		ACEquiv( cSolic, JCT->JCT_DISCIP, .T.,lAprovado, lReprovado, .T.,@cDisEqv )
                        		nB := aScan( aSituacAnt, { |x|  x[1] + x[2] + x[6] == JC7->(cSolic+cCurOri+cDisEqv)})
                        	EndIf
                        	
	                        if nB > 0
	                        	if lRetRepr .Or. lVetera
	                        		cSituacao := "1" //Nos casos do REquerimento de Retorno Reprovação sempre trazer status cursando
	                        		cSitDis   := aSituacAnt[nB,7]
	                        	else 
	                        		cSituacao := aSituacAnt[nB,8]
	                        		cSitDis   := aSituacAnt[nB,7]
	                        	endif
	                        endif  
	                        
	                     	  
           				elseif jct->jct_situac == "003"
                       		cSituacao := "8"
                       		cSitDis   := jct->jct_situac
                       	elseIF  jct->jct_situac $ "001/002"
                       		cSituacao := "A"
                       		cSitDis   := jct->jct_situac 
                       	elseif 	jct->jct_situac == "004"
                       	    cSituacao := "7"                        	 	
                       		cSitDis   := jct->jct_situac 
                       	elseif 	jct->jct_situac $ "009/008"
                       	    cSituacao := "9"
                       		cSitDis   := jct->jct_situac 
                       	ElseIf JCT->JCT_SITUAC == "006" .AND. JCT->JCT_MEDFIM < JAR->JAR_MEDAPR .and. JCT->JCT_PERLET < JCS->JCS_SERIE
							cSituacao := "3"
							
						ElseIf JCT->JCT_SITUAC == "006" .AND. JCT->JCT_MEDFIM >= JAR->JAR_MEDAPR
							cSituacao := "2" 
							
						Else
							cSituacao := "1"
						
                       	endif
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Gera tabela JC7 matriculando o aluno na disciplina ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If JCT->( FieldPos("JCT_MATRIC") ) == 0 .or. JCT->JCT_MATRIC <> "2"
							ACTransfJC7( cCurso, JCT->JCT_PERLET, JCT->JCT_HABILI, cTurDest, JCT->JCT_DISCIP, cSitDis,cSituacao, @aDiscip, cSolic,       , .T.,JBH->JBH_NUM, if(lSubTurma .and. !Empty(JBL->JBL_SUBTUR), cSubTur, ""), cFildes,.T. )
						Endif
						
						JBL->( dbSkip() )
					End
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Gera disciplinas dispensadas do aluno       ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					JCO->( dbSetOrder(1) )		// JCO_FILIAL+JCO_NUMRA+JCO_CODCUR+JCO_PERLET+JCO_DISCIP
					lAchouJCO := JCO->( dbSeek( cFilJCO + cSolic + cCurso + JCT->JCT_PERLET + JCT->JCT_HABILI + JCT->JCT_DISCIP ) )
					
					If JCT->JCT_SITUAC == "003" .and. ! lAchouJCO
						
						RecLock( "JCO", ! lAchouJCO )
						
						JCO->JCO_FILIAL := cFilJCO
						JCO->JCO_NUMRA  := cSolic
						JCO->JCO_CODCUR := cCurso
						JCO->JCO_PERLET := JCT->JCT_PERLET
						JCO->JCO_HABILI := JCT->JCT_HABILI
						JCO->JCO_DISCIP := JCT->JCT_DISCIP
						JCO->JCO_MEDFIM := JCT->JCT_MEDFIM
						JCO->JCO_MEDCON := JCT->JCT_MEDCON
						JCO->JCO_CODINS := JCT->JCT_CODINS
						JCO->JCO_ANOINS := JCT->JCT_ANOINS
						if JCO->( FieldPos( "JCO_TIPCUR" ) ) > 0 .and. JCT->( FieldPos( "JCT_TIPCUR" ) ) > 0
							JCO->JCO_TIPCUR := JCT->JCT_TIPCUR
						endif
						JCO->( MsUnLock() )
						
					ElseIf JCT->JCT_SITUAC == "010" .and. lAchouJCO
						
						RecLock( "JCO", ! lAchouJCO )
						
						JCO->( dbDelete() )
						
						JCO->( MsUnLock() )
						
					EndIf
					
					JCT->( dbSkip() )
					
				End
				
			EndIf
			
			IncProc()
			
			If !lTransFil
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se existem titulos em aberto para o aluno, caso exista exclui os titulos em aberto ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				ACVerBol( cSolic, cCurOri, cPerOri, cCurso, cPerLet, cTurma  , .F., cHabOri, cHabilitacao, lTemGrade )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gera os titulos de mensalidade para o aluno no novo curso ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				ACVerBol( cSolic,,, cCurso, cPerLet, cTurma, .T. )
				
				IncProc()
			
			else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Transfere aluno para outra filial                      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				ACTrfAluno(cRAPer, cFildes, cFilAnt, cCurso, cCurOri)
				
			endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Transfere as notas e faltas do aluno para o novo curso ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lTransFil .and. !lRetRepr 
				If cCurOri <> cCurso
					For nA := 1 To Val(cPerOri)
					 	cTurAux 	:= ""
					 	cHabiliAux 	:= ""
					 	cPerLetAux 	:= StrZero(nA,TamSX3("JBE_PERLET")[1])
					 	
					 	//Busca a turma e habilitacao correta para o curso origem e periodo letivo em questao
					 	cQuery := "SELECT JBE.JBE_TURMA TURMA, JBE.JBE_HABILI HABILI"
						cQuery += "  FROM " + RetSQLName("JBE") + " JBE"
						cQuery += " WHERE JBE.R_E_C_N_O_ = ( SELECT MAX(JBE1.R_E_C_N_O_) MAXREC "
						cQuery += "                            FROM " + RetSQLName("JBE") + " JBE1"
						cQuery += "                           WHERE JBE1.JBE_FILIAL = '"+xFilial("JBE")+"' "
						cQuery += "                             AND JBE1.JBE_NUMRA  = '"+cSolic+"'"
						cQuery += "                             AND JBE1.JBE_CODCUR = '"+cCurOri+"'"
						cQuery += "                             AND JBE1.JBE_PERLET = '"+cPerLetAux+"'"
						cQuery += "                             AND JBE1.D_E_L_E_T_ = ' ')"
			            
			            cQuery := ChangeQuery( cQuery )
						dbUseArea( .t., "TopConn", TCGenQry(,,cQuery),cAlias, .F., .F. )
						
						if (cAlias)->( !EoF() )
						 	cTurAux 	:= (cAlias)->TURMA
						 	cHabiliAux 	:= (cAlias)->HABILI
					 	endif
					 	
					 	(cAlias)->( dbCloseArea() )
					 	 
					 	
					 	dbSelectArea("JBE")
					 	
						JBE->( dbSetOrder(1) )
						JBE->( dbSeek( xFilial("JBE")+cSolic+cCurso+cPerLetAux ))
						//Busca o ultimo registro gravado na JBE para o periodo letivo em questao
						//para pegar a Turma e a habilitacao correta
						while JBE->( !EoF() .and. JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET == xFilial("JBE")+cSolic+cCurso+cPerLetAux )
							cTurDest := JBE->JBE_TURMA
						 	cHabDest := JBE->JBE_HABILI
							JBE->( dbSkip() )
						end
	                    If lVetera
							ACTransfNotFal( cSolic, cCurOri, cPerLetAux, cTurOri, cCurso, cPerLetAux, cTurDest, cHabiliAux, cHabDest, lTemGrade, cNumReq )
						Endif
					Next(nA)
				Else 
					If lVetera
						//se curso origem e destino é o mesmo curso => transferencia de turma
			   			ACTransfNotFal( cSolic, cCurOri, cPerOri, cTurOri, cCurso, cPerLet, cTurma, cHabOri, cHabilitacao, lTemGrade, cNumReq )
			   		Endif
				EndIf
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ So atualiza documentos se houve trans. de curso        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if cCurOri <> cCurso .and. !lTransFil .And. !lRetRepr
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Grava os documentos do novo curso, aproveitando os ja entregues no curso de origem.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				AcGeraDoc(cSolic, cCurso, cCurOri)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Exclui os documentos do curso antigo.                          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				JC6->(dbSetOrder(2))  // Curso Vigente + RA + Documento
				JC6->(dbSeek(xFilial("JC6") + cCurOri + cSolic))
				
				While JC6->( !eof() .and. JC6_FILIAL+JC6_CODCUR+JC6_NUMRA == xFilial("JC6")+cCurOri+cSolic )
					RecLock("JC6", .F.)
					JC6->( dbDelete() )
					JC6->( msUnLock() )
					
					JC6->( dbSkip() )
				End
			ElseIf lTransFil
				//-- Na transferencia de filial, gravar os documentos do novo curso
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Grava os documentos do novo curso, aproveitando os ja entregues no curso de origem.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				AcGeraDoc(cSolic, cCurso, cCurOri)
			endif
			
			IncProc()
			
			//
			// Verifica se existem pre-requisitos pendentes no curso de destino e atualiza a situação das disciplinas
			//
			JC7->( dbSetOrder(1) )	// NUMRA+CODCUR+PERLET+HABILI+TURMA+DISCIP
			JC7->( dbSeek( cFilJC7+cSolic+cCurso ) )
			while JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_CODCUR == xFilial("JC7")+cSolic+cCurso )
				// Ignora situacoes não ativas
				if !( JC7->JC7_SITUAC $ "1234568" )
					JC7->( dbSkip() )
					loop
				endif
				cChave := JC7->( JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP )
				if !Empty( A350PreReq( JC7->JC7_NUMRA, JC7->JC7_CODCUR, JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_HABILI, JC7->JC7_DISCIP )	)
					while JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP == xFilial("JC7")+cSolic+cCurso+cChave )
						RecLock( "JC7", .F. )
						JC7->JC7_SITUAC := "A"
						JC7->( msUnlock() )
						JC7->( dbSkip() )
					end
				else
					while JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP == cFilJC7+cSolic+cCurso+cChave )
						JC7->( dbSkip() )
					end
				endif
			end

			If lExistJI6
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Varre a tabela JI3 buscando todos os componentes do curso de destino³
				//³cria o compoenente do aluno na JI6 do curso de destino              ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				JI6->(DBSetOrder(1)) //JI6_FILIAL+JI6_NUMRA+JI6_CODCUR+JI6_COMP
				
				dbSelectArea("JI3")
				JI3->( dbSetOrder(2) ) //ORDEM: JI3_FILIAL+JI3_CODCUR+JI3_COMP
				JI3->(dbSeek(xFilial("JI3") + cCurso))
					
				While !JI3->(Eof()) .And. JI3->JI3_FILIAL+JI3->JI3_CODCUR == xFilial("JI3")+cCurso
					
					If JI6->(!DBSeek(xFilial("JI6") + cSolic + cCurso + JI3->JI3_COMP))	
						RecLock("JI6", .T.)
						JI6->JI6_FILIAL := xFilial("JI6")
						JI6->JI6_NUMRA  := cSolic
						JI6->JI6_CODCUR := cCurso
						JI6->JI6_COMP	:= JI3->JI3_COMP
						If JI3->JI3_FILIAL+JI3->JI3_CODCUR+JI3->JI3_PERLET+JI3->JI3_HABILI == xFilial("JI3")+cCurso+cPerlet+cHabilitacao
							JI6->JI6_SITUAC := AcSituaCmp( cSolic, cCurso, cPerLet , cHabilitacao , cTurma, JI3->JI3_COMP )
							JI6->JI6_ANOLET := cAnolet
							JI6->JI6_PERIOD := cPeriod
						Else 
							JI6->JI6_SITUAC := "A" 	//A-A Cursar						
						EndIf	
						JI6->(MsUnLock())
					EndIf	
					JI3->(DbSkip())
			
				EndDo
				JI6->( dbCloseArea() )
			EndIf
			If !lRetRepr
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³No final da transferencia, executar a funcao acbloqalu() para verificar se     ³
			//³muda a situacao do aluno ( JBE_TIPO ) com a nova transferencia. Caso o sistema ³
			//³opte pelo desbloqueio, o procedimento irá analisar as disciplinas com situacao ³
			//³de A CURSAR e irá colocar como CURSANDO.                                       ³
			//³                                                                               ³
			//³cSolic  (RA)                                                                   ³
			//³cCurso                                                                         ³
			//³cPerlet                                                                        ³
			//³cTurma                                                                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nMax := Posicione("JAR",1,cFilJAR+cCurso+cPerlet,"JAR_DPMAX")
			AcBloqAlu(cSolic, cCurso, cPerlet , cHabilitacao, cTurma, nMax, StrZero(Val(cPerlet)-1,2),,,lTransFil)
//			    AcBloqAlu(cSolic, cCurso, cPerlet , cHabilitacao, cTurma, nMax, StrZero(Val(cPerlet)-1,2),, cFildes )
             EndIf
			DBSelectArea("JC7")
			End Transaction
            
            //Controlador para recalculo de vagas para o curso de origem e de destino
			for nA := 1 to len( aTurmas )
				ACM010Rec( aTurmas[nA,1], aTurmas[nA,2], aTurmas[nA,3], aTurmas[nA,4] )
			next nA

			If lExistJI6
			
				If cCurOri <> cCurso // Se for mudança de curso vigente, altera JI6
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Cancela situação no componente curricular do curso origem que não serao cursados dos proximos periodos
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					ACCancComp(cSolic, cCurOri, "9")                     

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Altera situação no componente curricular do curso origem 
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					ACA060AtJI6(cCurOri , cPerOri , cHabOri,cSolic )				


					For nA := 1 To Val(cPerLet)
	
						cPerLet := StrZero(nA,TamSX3("JBE_PERLET")[1])
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Altera situação no componente curricular do curso destino 
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						ACA060AtJI6(cCurso , cPerLet , cHabilitacao ,cSolic )				
    				Next nA
                EndIf
			EndIf	
			
		Endif
	EndIf
EndIf

RestArea( aArea )

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACTransfJC7 ³ Autor ³ Gustavo Henrique   ³ Data ³ 11/07/02    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Efetiva a gravacao da tabela JC7.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC01 : Curso de destino                                     ³±±
±±³          ³ ExpC02 : Periodo de destino                          	 	 ³±±
±±³          ³ ExpC03 : Habilitacao de destino                               ³±±
±±³          ³ ExpC04 : Turma de destino                            	     ³±±
±±³          ³ ExpC05 : Disciplina                                  		 ³±±
±±³          ³ ExpC06 : Situacao da disciplina                      		 ³±±
±±³          ³ ExpC07 : Situacao do aluno                           		 ³±±
±±³          ³ ExpA08 : Controla se o aluno jah estah matriculado por discip.³±±
±±³          ³ ExpC09 : RA do aluno solicitante de transferencia.            ³±±
±±³          ³ ExpA09 : Dados das disciplinas que estavam na grade do aluno. ³±±
±±³          ³ ExpL10 : Considera dados da analise da grade.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAC                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ACTransfJC7( cCurso, cPerLet, cHabilitacao, cTurma, cDiscip, cSitDis, cSituac, aDiscip, cSolic, aDados, lAGrade, cNumReq, cSubTurma, cFildes , lAnalgrd)

Local nDiscip	:= 0
Local nPos		:= 0
Local lOutCur	:= .F.		// Se verdadeiro eh uma DP, Adaptacao ou Tutoria
Local cChave	:= cSolic+cCurso+cPerLet+cHabilitacao+cTurma+cDiscip
Local lSubTurma := .F.
Local cFilJC7	:= Iif(!Empty(cFildes),cFildes, xFilial("JC7"))
Local cFilJCO	:= Iif(!Empty(cFildes),cFildes, xFilial("JCO"))
Local cFilJAS	:= Iif(!Empty(cFildes),cFildes, xFilial("JAS"))
Local nSerie	:= 0 
Local aAreaAnt  := JC7->( GetArea() )
Local cTipGrd	:= "1" // Tipo de grade, semanal ou diaria
Local cCurPad   := ""
Local cVerPad   := ""

if !Empty(lAnalgrd) .AND. lAnalgrd
	 nSerie	:= POSICIONE ("JCS",1,xfilial() + cNumReq , "JCS_SERIE" )
endif
Default lAGrade 	:= .F.
Default cNumReq 	:= ""
Default cSubTurma 	:= ""

lSubTurma := JC7->( FieldPos("JC7_SUBTUR") ) > 0

if aDados # nil
	lOutCur := ! Empty( aDados[ aScan( aDados, { |x| Alltrim(x[1]) == "JC7_OUTCUR" } ), 2 ] )
endif

if aDados # nil .and. lOutCur 
	cChave += aDados[ aScan( aDados, {|x| Alltrim(x[1]) == "JC7_CODLOC" } ),2]
	cChave += aDados[ aScan( aDados, {|x| Alltrim(x[1]) == "JC7_CODPRE" } ),2]
	cChave += aDados[ aScan( aDados, {|x| Alltrim(x[1]) == "JC7_ANDAR"  } ),2]
	cChave += aDados[ aScan( aDados, {|x| Alltrim(x[1]) == "JC7_CODSAL" } ),2]
	cChave += aDados[ aScan( aDados, {|x| Alltrim(x[1]) == "JC7_DIASEM" } ),2]
	cChave += aDados[ aScan( aDados, {|x| Alltrim(x[1]) == "JC7_HORA1"  } ),2]
else
	cChave += JBL->( JBL_CODLOC+JBL_CODPRE+JBL_ANDAR+JBL_CODSAL+JBL_DIASEM+JBL_HORA1 )
endif

cCurPad := Posicione("JAH",1,xFilial("JAH")+cCurso, "JAH_CURSO")
cVerPad := Posicione("JAH",1,xFilial("JAH")+cCurso, "JAH_VERSAO")
cTipGrd := if( JAF->( FieldPos( "JAF_TIPGRD" ) ) == 0, "1", Posicione("JAF",1,xFilial("JAF") + cCurPad + cVerPad, "JAF_TIPGRD") )
JC7->( dbSetOrder(1) )	//JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP+JC7_CODLOC+JC7_CODPRE+JC7_ANDAR+JC7_CODSAL+JC7_DIASEM+JC7_HORA1
if JC7->( !dbSeek( cFilJC7+cChave ) ) .or. ( JC7->( Found() ) .and. Iif(JC7->(FieldPos("JC7_SEQ")) > 0, JC7->JC7_SEQ <> ACSequence(cSolic, cCurso, cPerLet, cTurma, cHabilitacao, .F.), .F. ) )
	RecLock( "JC7", .T. )
	
	If aDados # NIL
		
		SX3->( dbSetOrder( 1 ) )
		SX3->( dbSeek( "JC7" ) )
		While SX3->( ! EoF() .And. X3_ARQUIVO == "JC7" )
			If SX3->X3_CONTEXT # "V"
				nPos := aScan( aDados, { |x| AllTrim(x[1]) == AllTrim(SX3->X3_CAMPO) } )
				if SX3->X3_CAMPO # "JC7_SEQ"
					If SX3->X3_CAMPO == "JC7_FILIAL"
						JC7->( FieldPut( FieldPos( SX3->X3_CAMPO ), cFilJC7 ) )
					Else
						If nPos > 0
							JC7->( FieldPut( FieldPos( SX3->X3_CAMPO ), aDados[ nPos, 2 ] ) )
						EndIf
					EndIf
				else
					if JC7->(FieldPos("JC7_SEQ")) > 0
						JC7->JC7_SEQ    := ACSequence(cSolic, cCurso, cPerLet, cTurma, cHabilitacao, .F.)
					endif
				endif
			EndIf
			SX3->( dbSkip() )
		EndDo
		
	EndIf
Else
	RecLock( "JC7", .F. )
Endif
	
	JC7->JC7_FILIAL := cFilJC7
	JC7->JC7_NUMRA  := cSolic
	JC7->JC7_CODCUR := cCurso
	JC7->JC7_PERLET := cPerLet
	JC7->JC7_HABILI := cHabilitacao
	JC7->JC7_TURMA  := cTurma
	JC7->JC7_DISCIP := cDiscip
	if !Empty(lAnalgrd) .AND. lAnalgrd
		JC7->JC7_SITUAC := AcJc7Sit(cSitDis,cCurso,cPerlet ,cHabilitacao,JCT->JCT_MEDFIM,nSerie,JCT->JCT_PERLET)  
    else
		JC7->JC7_SITUAC := cSituac    
    endif
	JC7->JC7_SITDIS := cSitDis

	if JC7->(FieldPos("JC7_SEQ")) > 0
		JC7->JC7_SEQ    := ACSequence(cSolic, cCurso, cPerLet, cTurma, cHabilitacao, .F.)
	endif
	
	if lSubTurma
		JC7->JC7_SUBTUR := cSubTurma
	endif
	
	If lAGrade
		
		JC7->JC7_MEDFIM := JCT->JCT_MEDFIM
		JC7->JC7_MEDCON := JCT->JCT_MEDCON
		JC7->JC7_DESMCO := JCT->JCT_DESMCO
		JC7->JC7_CODINS := JCT->JCT_CODINS
		JC7->JC7_ANOINS := JCT->JCT_ANOINS
		if JC7->( FieldPos( "JC7_TIPCUR" ) ) > 0 .and. JCT->( FieldPos( "JCT_TIPCUR" ) ) > 0
			JC7->JC7_TIPCUR := JCT->JCT_TIPCUR
		endif
		
	EndIf
	
	If  !lOutCur
		JC7->JC7_HORA1  := JBL->JBL_HORA1
		JC7->JC7_HORA2  := JBL->JBL_HORA2
		JC7->JC7_CODPRF := JBL->JBL_MATPRF
		JC7->JC7_CODPR2 := JBL->JBL_MATPR2
		JC7->JC7_CODPR3 := JBL->JBL_MATPR3
		JC7->JC7_CODPR4 := JBL->JBL_MATPR4
		JC7->JC7_CODPR5 := JBL->JBL_MATPR5
		JC7->JC7_CODPR6 := JBL->JBL_MATPR6
		JC7->JC7_CODPR7 := JBL->JBL_MATPR7
		JC7->JC7_CODPR8 := JBL->JBL_MATPR8
		JC7->JC7_DIASEM := JBL->JBL_DIASEM
		JC7->JC7_CODHOR := JBL->JBL_CODHOR
		JC7->JC7_CODLOC := JBL->JBL_CODLOC
		JC7->JC7_CODPRE := JBL->JBL_CODPRE
		JC7->JC7_ANDAR  := JBL->JBL_ANDAR
		JC7->JC7_CODSAL := JBL->JBL_CODSAL
		If JC7->( FieldPos( "JC7_AULA" ) ) > 0 .and. cTipGrd == "2" 
			JC7->JC7_AULA := JBL->JBL_ITEM
		EndIf		
	Else
		JC7->JC7_CURORI := cCurso
	EndIf
	
	If !Empty(JC7->JC7_CURDP)
		JC7->JC7_CURDP := cCurso
	EndIf
	
	JC7->( MsUnlock() )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera disciplinas dispensadas do aluno       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JCO->( dbSetOrder(1) )		// JCO_FILIAL+JCO_NUMRA+JCO_CODCUR+JCO_PERLET+JCO_DISCIP
	lAchouJCO := JCO->( dbSeek( cFilJCO + cSolic + cCurso + cPerLet + cHabilitacao + cDiscip ) )
	
	If (cSitDis == "003" .or. cSitDis == "011") .and. ! lAchouJCO
		
		RecLock( "JCO", ! lAchouJCO )
		JCO->JCO_FILIAL := cFilJCO
		JCO->JCO_NUMRA  := cSolic
		JCO->JCO_CODCUR := cCurso
		JCO->JCO_PERLET := cPerLet
		JCO->JCO_HABILI := cHabilitacao
		JCO->JCO_DISCIP := cDiscip
		JCO->JCO_MEDFIM := JC7->JC7_MEDFIM
		JCO->JCO_MEDCON := JC7->JC7_MEDCON
		JCO->JCO_CODINS := JC7->JC7_CODINS
		JCO->JCO_ANOINS := JC7->JC7_ANOINS
		if JC7->( FieldPos( "JC7_TIPCUR" ) ) > 0 .and. JCO->( FieldPos( "JCO_TIPCUR" ) ) > 0
			JCO->JCO_TIPCUR := JC7->JC7_TIPCUR
		endif
		JCO->( MsUnLock() )
		
	ElseIf JCT->JCT_SITUAC == "010" .and. lAchouJCO
		
		RecLock( "JCO", ! lAchouJCO )
		JCO->( dbDelete() )
		JCO->( MsUnLock() )
		
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se nao achou, efetiva o aluno na disciplina ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Posicione("JAS",2,cFilJAS + JC7->JC7_CODCUR + JC7->JC7_PERLET + JC7->JC7_HABILI + JC7->JC7_DISCIP,"JAS_ESCDIA") == "1"
		nDiscip := aScan( aDiscip, { |x| x[1] + x[2] + x[3] + x[4] + x[5] + x[6] + x[7] + x[8] == JC7->JC7_DISCIP + JC7->JC7_CODLOC + JC7->JC7_CODPRE + JC7->JC7_ANDAR + JC7->JC7_CODSAL + JC7->JC7_DIASEM + JC7->JC7_HORA1 + JC7->JC7_HORA2 })
	Else
		nDiscip := aScan( aDiscip, { |x| x[1] + x[2] + x[3] + x[4] + x[5] == JC7->JC7_DISCIP + JC7->JC7_CODLOC + JC7->JC7_CODPRE + JC7->JC7_ANDAR + JC7->JC7_CODSAL })
	EndIf
	
	If Empty( nDiscip )
		
		AAdd( aDiscip, { JC7->JC7_DISCIP, JC7->JC7_CODLOC, JC7->JC7_CODPRE, JC7->JC7_ANDAR, JC7->JC7_CODSAL, JC7->JC7_DIASEM, JC7->JC7_HORA1, JC7->JC7_HORA2 })
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Matricula o aluno na disciplina. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JC7->( AcaVerJCE( JC7_CODCUR, JC7_PERLET, JC7_HABILI, JC7_TURMA, JC7_DISCIP, JC7_CODLOC, JC7_CODPRE, JC7_ANDAR, JC7_CODSAL, JC7_DIASEM, JC7_HORA1, JC7_HORA2, 6, cFildes ) )
		
	EndIf
          
JC7->( RestArea( aAreaAnt ) )
Return .T.

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AcVerTempo ³ Autor ³Gustavo Henrique      ³ Data ³ 01/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Compara tempo em horas no formato 99:99.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Tempo origem em horas                       		  ³±±
±±³          ³ ExpC2 : Tempo limite em horas                       		  ³±±
±±³          ³ ExpN3 : Total de horas vagas (nao uteis)            		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 : Se o tempo origem (ExpC1) exedeu o tempo limite    ³±±
±±³          ³         (ExpC2).                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Academico.                                               	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACVerTempo( cTempo, cLimite, nHrVagas )

Local nHora		:= 0
Local nMinuto	:= 0
Local nLimHor	:= 0
Local nLimMin	:= 0
Local lRet		:= .F. // Nao exedeu o tempo limite
Local nSomaHor  := 0
nHora   := Val( SubStr( cTempo, 1, 3 ) )
nMinuto := Val( SubStr( cTempo, 5, 2 ) )

nLimHor := Val( SubStr( cLimite, 1, 3 ) )
nLimMin := Val( SubStr( cLimite, 5, 2 ) )
// Caso nao seja a mesma qtde. de horas
if nHora > nHrVagas
	nSomaHor := (nHora - nHrVagas)
else
	nSomaHor := (nHrVagas - nHora)
endif
If nSomaHor # nLimHor
	lRet := nSomaHor > nLimHor
Else
	// Se for a mesma quantidade de horas verifica se estouro em minutos
	lRet := nMinuto > nLimMin
EndIf

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GDDupKey  ³ Autor ³ Marco Aurelio         ³ Data ³ 04/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se um determinado conteudo ja foi informado numa  ³±±
±±³          ³ GetDados()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpX1 := GDDupKey(aKey)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aKey = Array contendo o numero referente a posicao do campo³±±
±±³          ³        no aCols que deve ser comparado                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpX1 -> .t.(Encontrou), .f.(nao encontrou)                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GENERICO                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GDDupKey( aKey )

LOCAL nInd   := 0
LOCAL nInd2  := 0
LOCAL lRet   := .f.
LOCAL cKey   := ""
LOCAL cDados := ""

For nInd2 := 1 To Len(aKey)
	cKey   += aCols[ n, aKey[nInd2][1]]
Next

For nInd := 1 To  Len(aCols)
	
	cDados := ""
	
	If nInd # n
		
		For nInd2 := 1 To Len(aKey)
			cDados += aCols[ nInd , aKey[nInd2][1]]
		Next
		
		If cDados == cKey
			
			lRet := .t.
			
			Exit
			
		EndIf
		
	EndIf
	
Next

Return( lRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ACMsgFunc   ³ Autor ³ Gustavo Henrique    ³ Data ³ 29/01/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Envia e-mail para os funcionarios dos departamentos         ³±±
±±³          ³ do fluxo do requerimento                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPC1 - Ordem do departamento no fluxo do Requerimento.     ³±±
±±³          ³ EXPC2 - Campo memo para envio de observacoes para o         ³±±
±±³          ³         funcionario ou aluno.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA410                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACMsgFunc( cOrdem, cMemo )
Local cCRLF		:= Chr(13)+Chr(10)
Local cMsg
Local cAssunto
Local cStatus
Local cJbhNum 
Local cFilJBI
Local cFilJBF
Local cFilJBG
Local cFilJBJ 
Local cFilJBH
Local cJBHRecno
Local lTransfFil := JBH->(FieldPos("JBH_NUMDES")) > 0 .AND. !Empty(JBH->JBH_NUMDES)  //-- Verifica se é transferencia de filial e o primeiro envio
Local lWEB := IsBlind() //Verifica se foi chamado pela WEB
//-- Se for precisa posicionar no Requerimento da Filial de Destino para enviar para o dep certo, req certo.            
If !lTransfFil
	cJbhNum := JBH->JBH_NUM
	cFilJBI := xFilial( "JBI" )
	cFilJBF := xFilial( "JBF" )
	cFilJBG := xFilial( "JBG" )
	cFilJBJ := xFilial( "JBJ" )
	cFilJBH := xFilial( "JBH" )
Else     
	cJbhNum := SubStr(JBH->JBH_NUMDES, 3, 8)
	cFilJBI := SubStr(JBH->JBH_NUMDES, 1, 2)
	cFilJBF := SubStr(JBH->JBH_NUMDES, 1, 2)
	cFilJBG := SubStr(JBH->JBH_NUMDES, 1, 2)
	cFilJBJ := SubStr(JBH->JBH_NUMDES, 1, 2)
	cFilJBH := SubStr(JBH->JBH_NUMDES, 1, 2)
EndIf

cOrdem  := If( cOrdem == NIL, "01", cOrdem )		// Ordem Atual

// Posiciona no proximo departamento do fluxo
JBI->( dbSetOrder( 1 ) )
JBI->( dbSeek( cFilJBI + cJbhNum + cOrdem ) )

// Posiciona tabela de Configuracao de Requerimentos
JBF->( dbSetOrder( 1 ) )
JBF->( dbSeek( cFilJBF + JBH->( JBH_TIPO + JBH_VERSAO ) ) )

// Posiciona no departamento para buscar o e-mail
JBG->( dbSetOrder( 1 ) )
JBG->( dbSeek( cFilJBG + JBH->( JBH_TIPO + JBH_VERSAO + cOrdem ) ) )

// Posiciona o cadastro de departamentos para buscar o e-mail
JBJ->( dbSetOrder( 1 ) )
JBJ->( dbSeek( cFilJBJ + JBI->JBI_CODDEP ) )

cEmail := AllTrim( JBJ->JBJ_EMAIL )

If Empty( cEmail )
	
	// O departamento:
	// da configuração de requerimentos:
	// , não será avisado sobre o status do requerimento, pois seu e-mail não foi informado.
	if !lWEB
		MsgInfo( STR0029 + Lower( AllTrim( Posicione( "JBJ", 1, xFilial( "JBJ" ) + JBG->JBG_CODDEP, "JBJ_DESC" ) ) ) +;
		STR0030 + Lower( AllTrim( JBF->JBF_DESC ) ) + STR0031 )
	endif
	
Else
	
	If JBI->JBI_STATUS == "3"
		cStatus := STR0018			// Pendente
	ElseIf JBI->JBI_STATUS == "4"
		cStatus := STR0019			// Atrasado
	ElseIf JBI->JBI_STATUS == "5"
		cStatus := STR0026			// Aguardando vaga
	EndIf
	
	If ! ExistBlock( "AcMsFunc" )
		
		cAssunto := STR0006		// Solicitacao de Requerimentos
		
		cMsg := STR0003 + " " + STR0004 + CRLF + CRLF		// Prezado Funcionario
		cMsg += STR0005 + cJbhNum   						// Por favor verificar requerimento numero
		
		If JBI->( JBI_STATUS # "1" .and. JBI_STATUS # "2" )
			cMsg += CRLF + STR0017 + cStatus	// O status atual e :
		EndIf
		
		if ! Empty( cMemo )
			cMsg += cCRLF + cCRLF + cMemo
		endif
		
		cMsg += cCRLF + cCRLF + STR0064
		
	Else
		
		If lTransfFil //-- Eh transferencia de Filial
			//-- Posicionar no JBH da filial de destino
			cJBHRecno := JBH->( Recno() )
			JBH->( DbSetOrder(1) ) //JBH_FILIAL+JBH_NUM
			JBH->( DbSeek(cFilJBH+cJbhNum) )
		EndIf
		aRet := ExecBlock( "AcMsFunc", .F., .F., { cStatus, JBH->JBH_TIPSOL, cMemo } )
		
		cAssunto := aRet[1]
		cMsg	 := aRet[2]
		If lTransfFil //-- Eh transferencia de Filial
			//-- Voltar no JBH da filial de origem
			JBH->(dbGoto(cJBHRecno))
		EndIf
		
	EndIf
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ponto de entrada para validar se deve ou nao enviar o e-mail³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If ExistBlock("Ac410Mail",.F.,.F.)
		cMemo := MSMM(JBH->JBH_MEMO1)
		if ExecBlock("Ac410Mail",.F.,.F.,{JBH->JBH_NUM,cMemo,cEmail,cAssunto,cMsg,'2',JBH->JBH_TIPSOL})
			ACSendMail( ,,,, cEmail+Chr(59), cAssunto, cMsg )
		endif
	else
		ACSendMail( ,,,, cEmail+Chr(59), cAssunto, cMsg )
	endif
	
EndIf

Return( .T. )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ACMsgSolic  ³ Autor ³ Gustavo Henrique    ³ Data ³ 23/01/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Envia e-mail para o solicitante do requerimento             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPC1 - STR com o status do requerimento: Em analise,       ³±±
±±³          ³         Deferido ou Indeferido.                             ³±±
±±³          ³ EXPL2 - Chamada da rotina de solicitacao de requerimentos   ³±±
±±³          ³ EXPC3 - Campo memo com as observacoes para o funcionario ou ³±±
±±³          ³         aluno.                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACMsgSolic( cStatus, lSolic, cMemo )
Local cCRLF		:= Chr(13)+Chr(10)
Local cSolic			// Nome do solicitante
Local cMsg				// Mensagem do e-mail
Local cAssunto			// Assunto do e-mail
Local cResult
Local cEmail

Default lSolic := .F.	// Declara como chamada padrao da funcao a rotina de Solicitacao de Requerimentos

If JBH->JBH_TIPSOL == "1"
	cSolic := STR0004	// Funcionario
ElseIf JBH->JBH_TIPSOL == "2"
	cSolic := STR0007	// Aluno
ElseIf JBH->JBH_TIPSOL == "3"
	cSolic := STR0008	// Candidato
ElseIf JBH->JBH_TIPSOL == "4"
	cSolic := RTrim( JBH->JBH_NOME )
EndIf

cEmail := AllTrim( ACA410Solic( 4, lSolic ) )

If Empty( cEmail )
	
	// O solicitante do requerimento não será avisado sobre seu status, pois seu e-mail não foi informado.
	MsgInfo( STR0027 )
	
Else
	
	If cStatus == "1"
		// foi deferido
		cResult := STR0009 + STR0011
	ElseIf cStatus == "2"
		// foi indeferido
		cResult := STR0009 + STR0012
	ElseIf cStatus # "1" .and. cStatus # "2"
		// ja esta sendo analisado
		cResult := STR0013
	EndIf
	
	// Posiciona tabela de Configuracao de Requerimentos
	JBF->( dbSetOrder( 1 ) )
	JBF->( dbSeek( xFilial( "JBF" ) + JBH->( JBH_TIPO + JBH_VERSAO ) ) )
	
	// Posiciona tabela de produtos
	SB1->( dbSetOrder( 1 ) )
	SB1->( dbSeek( xFilial( "SB1" ) + JBF->JBF_CODPRO ) )
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ponto de entrada para personalizar a mensagem enviada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If ! ExistBlock( "AcMsSoli" )
		
		cAssunto := STR0006		// Solicitacao de Requerimento
		
		// Seu requerimento numero XXXX - XXXXXXXXXX
		// está sendo analisado/foi indeferido/foi deferido
		cMsg := STR0003 + " " + cSolic + CRLF + CRLF
		cMsg += STR0010 + RTrim( JBH->JBH_NUM ) + " - " + RTrim( SB1->B1_DESC ) + cResult
		
		if ! Empty( cMemo )
			cMsg += cCRLF + cCRLF + cMemo
		endif
		
		cMsg += cCRLF + cCRLF + STR0064
		
	Else
		
		aRet := ExecBlock( "AcMsSoli", .F., .F., { cSolic, cStatus, JBH->JBH_TIPSOL, cMemo } )
		
		cAssunto	:= aRet[1]
		cMsg		:= aRet[2]
		
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ponto de entrada para validar se deve ou nao enviar o e-mail³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If ExistBlock("Ac410Mail",.F.,.F.)
		if ExecBlock("Ac410Mail",.F.,.F.,{JBH->JBH_NUM,cMemo,cEmail,cAssunto,cMsg,cStatus,cSolic})
			ACSendMail( ,,,, cEmail + Chr(59), cAssunto, cMsg)		
		endif
	else
		ACSendMail( ,,,, cEmail + Chr(59), cAssunto, cMsg )
	endif
	
EndIf

Return( .T. )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACSelArq    ³ Autor ³ Gustavo Henrique   ³ Data ³ 08/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Seleciona ou valida o arquivo.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ACSelArq( .T., "JBF_DOCUM" )       				 		 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpL1: .T. - Esta sendo chamada da consulta do SXB.        ³±±
±±³          ³       .F. - Esta sendo chamada do X3_VALID.               ³±±
±±³          ³ExpC1: Campo que contem o nome do arquivo.                 ³±±
±±³          ³ExpN1: Tipo de arquivo a ser selecionado:                  ³±±
±±³          ³       0 - Qualquer arquivo (opcional)                     ³±±
±±³          ³       1 - Arquivos com a extensao .DOT                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³Consulta J10 do SXB e valid de campos para informar 		 ³±±
±±³          ³arquivos					                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACSelArq( lF3, cField, nTipo )

Local cTipo
Local cFiltro
Local lRet   := .T.
Local cArq   := ""

nTipo := If( nTipo == NIL, 0, nTipo )

If nTipo == 1 //Documentos do Word (.DOT)
	cTipo   := STR0014 //"Documentos do Word (*.DOT)|*.DOT"
	cFiltro := STR0015 //"Documentos"
	cExt    := STR0016 //"DOT"
elseIf nTipo == 2 //Contrato do Curso em formato (.AHU)
	cTipo   := STR0197 //"Contratos (*.AHU)|*.AHU"
	cFiltro := STR0198 //"Contratos"
	cExt    := STR0199 //"AHU"
EndIf

If lF3	// Se estiver sendo chamada da consulta F3
	M->&(cField) := cGetFile( cTipo, cFiltro, 0,, .F.,GETF_LOCALHARD + GETF_NETWORKDRIVE)
Else
	cArq := M->&(cField)
	If ! Empty( cArq ) .and. ( ! File( cArq ) .or. If( nTipo # 0, Upper( Right( RTrim( cArq ), 3 ) ) # cExt, .F. ) )
		// O arquivo informado nao foi encontrado.
		Help(" ",1,"ACAXFUN_10")
		lRet := .F.
	EndIf
EndIf

Return( lRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AcaVerJBO      ³ Autor ³ Marcos Cesar    ³ Data ³ 07/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua ou desfaz uma reserva na Sala de Aula.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := AcaVerJBO(ExpC1, ExpC2, ExpC3, ExpC4, ExpN1,ExpC5)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Codigo do Curso                                    ³±±
±±³          ³ ExpC2 : Codigo do Periodo Letivo                           ³±±
±±³          ³ ExpC3 : Codigo da Habilitacao                              ³±±
±±³          ³ ExpC4 : Codigo da Turma                                    ³±±
±±³          ³ ExpN1 : Identifica o tipo da operacao :                    ³±±
±±³          ³         1 - Efetua Reserva                                 ³±±
±±³          ³         2 - Cancela Reserva                                ³±±
±±³          ³         3 - Efetiva Reserva, atualizando a Qtd. Ocupada    ³±±
±±³          ³         4 - Verifica se tem vaga                           ³±±
±±³          ³         5 - Desfaz a ocupacao da vaga do aluno             ³±±
±±³          ³         6 - Matricula o aluno sem passar pela reserva      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 : .T. (Ok) ou .F. (Nao Ok)                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo Academico                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AcaVerJBO(cCurso, cPerLet, cHabilitacao, cTurma, nTipo, cFildes)

Local aAreaAnt := GetArea()
Local lRet     := .T.
Local cFilJBO := Iif(!Empty(cFildes) .and. nTipo==5, cFildes, xFilial("JBO"))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa o Arquivo JBO (Curso x Sala de Aula).                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JBO")
dbSetOrder(1)
dbSeek(cFilJBO + cCurso + cPerLet + cHabilitacao + cTurma)

If Found() .And. nTipo == 1 .And. JBO->JBO_LIVRE > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Efetua uma reserva para o aluno.                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RecLock("JBO", .F.)
	
	JBO->JBO_QTDRES := JBO->JBO_QTDRES + 1
	JBO->JBO_LIVRE  := JBO->JBO_LIVRE  - 1
	
	MsUnLock()
	
ElseIf Found() .And. nTipo == 2
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Desfaz uma reserva para o aluno.                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RecLock("JBO", .F.)
	
	JBO->JBO_QTDRES := JBO->JBO_QTDRES - 1
	JBO->JBO_LIVRE  := JBO->JBO_LIVRE  + 1
	
	MsUnLock()
	
ElseIf Found() .And. nTipo == 3
	RecLock("JBO", .F.)
	
	JBO->JBO_QTDRES := JBO->JBO_QTDRES - 1
	JBO->JBO_OCUPAD := JBO->JBO_OCUPAD + 1
	
	MsUnLock()
	
ElseIf Found() .And. nTipo == 4 .And. JBO->JBO_LIVRE > 0
	lRet := .T.
	
ElseIf Found() .And. nTipo == 5
	RecLock("JBO", .F.)
	
	JBO->JBO_OCUPAD := JBO->JBO_OCUPAD - 1
	JBO->JBO_LIVRE  := JBO->JBO_LIVRE + 1
	
	MsUnLock()
	
ElseIf Found() .And. nTipo == 6 .And. JBO->JBO_LIVRE > 0
	RecLock("JBO", .F.)
	
	JBO->JBO_OCUPAD := JBO->JBO_OCUPAD + 1
	JBO->JBO_LIVRE  := JBO->JBO_LIVRE - 1
	
	MsUnLock()
	
ElseIf Found() .And. nTipo == 7
	RecLock("JBO", .F.)
	
	JBO->JBO_QTDRES := JBO->JBO_QTDRES + 1
	JBO->JBO_OCUPAD := JBO->JBO_OCUPAD - 1
	
	MsUnLock()
	
Else
	lRet := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna a area anterior.                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aAreaAnt)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AcaVerJCE      ³ Autor ³ Marcos Cesar    ³ Data ³ 14/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua ou desfaz uma reserva na Sala de Aula p/ cada disci-³±±
±±³          ³ plina.                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := AcaVerJCE(ExpC1,ExpC2,ExpC3,ExpC4,ExpC5,ExpC6,    ³±±
±±³          ³                    ExpC7,ExpC8,ExpC9,ExpC10,ExpC11,ExpC12, ³±±
±±³          ³                    ExpN1)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Codigo do Curso                                    ³±±
±±³          ³ ExpC2 : Codigo do Periodo Letivo                           ³±±
±±³          ³ ExpC3 : Codigo da Habilitacao                              ³±±
±±³          ³ ExpC4 : Codigo da Turma                                    ³±±
±±³          ³ ExpC5 : Codigo da Disciplina                               ³±±
±±³          ³ ExpC6 : Codigo do Local                                    ³±±
±±³          ³ ExpC7 : Codigo do Predio                                   ³±±
±±³          ³ ExpC8 : Codigo do Andar                                    ³±±
±±³          ³ ExpC9 : Codigo da Sala                                     ³±±
±±³          ³ ExpC10: Dia da Semana                                      ³±±
±±³          ³ ExpC11: Horario Inicial                                    ³±±
±±³          ³ ExpC12: Horario Final                                      ³±±
±±³          ³ ExpN1 : Identifica o tipo da operacao :                    ³±±
±±³          ³         1 - Efetua Reserva                                 ³±±
±±³          ³         2 - Cancela Reserva                                ³±±
±±³          ³         3 - Efetiva Reserva, atualizando a Qtd. Ocupada    ³±±
±±³          ³         4 - Verifica se tem vaga                           ³±±
±±³          ³         5 - Desfaz a ocupacao da vaga do aluno             ³±±
±±³          ³         6 - Matricula o aluno sem passar pela reserva      ³±±
±±³          ³ ExpC13: Filial Destino                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 : .T. (Ok) ou .F. (Nao Ok)                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo Academico                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AcaVerJCE(cCodCurso, cCodPerLet, cCodHabili, cCodTurma, cCodDisciplina, cLocal, cPredio, cAndar, cSala, cDiaSem, cHora1, cHora2, nTipo, cFildes)

Local aAreaAnt  := GetArea()
Local aAreaJAS  := JAS->( GetArea() )
Local aAreaJAE  := JAE->( GetArea() )
Local lRet      := .T.
Local cDiaEsc   := Posicione("JAS",2,xFilial("JAS") + cCodCurso + cCodPerLet + cCodHabili + cCodDisciplina,"JAS_ESCDIA")
Local cContVaga := Posicione("JAE",1,xFilial("JAE") + cCodDisciplina,"JAE_CONVAG")
Local cFilJCE   := Iif(!Empty(cFildes) .and. nTipo==5, cFildes, xFilial("JCE"))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa o Arquivo JCE (Vagas por disciplina).                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JCE")
dbSetOrder(1)

If cDiaEsc == "1"
	dbSeek(cFilJCE + cCodCurso + cCodPerLet + cCodHabili + cCodTurma + cCodDisciplina + cLocal + cPredio + cAndar + cSala + cDiaSem + cHora1 + cHora2 )
Else
	dbSeek(cFilJCE + cCodCurso + cCodPerLet + cCodHabili + cCodTurma + cCodDisciplina + cLocal + cPredio + cAndar + cSala )
Endif

If Found() .And. nTipo == 1 .And. (JCE->JCE_LIVRE > 0 .Or. cContVaga == "2")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Efetua uma reserva para o aluno.                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RecLock("JCE", .F.)
	
	JCE->JCE_QTDRES := JCE->JCE_QTDRES + 1
	JCE->JCE_LIVRE  := Iif(JCE->JCE_LIVRE <= 0 .And. cContVaga == "2", 0, JCE->JCE_LIVRE  - 1)
	
	MsUnLock()
	
ElseIf Found() .And. nTipo == 2
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Desfaz uma reserva para o aluno.                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RecLock("JCE", .F.)
	
	JCE->JCE_QTDRES := JCE->JCE_QTDRES - 1
	JCE->JCE_LIVRE  := JCE->JCE_LIVRE  + 1
	
	MsUnLock()
	
ElseIf Found() .And. nTipo == 3
	RecLock("JCE", .F.)
	
	JCE->JCE_QTDRES := JCE->JCE_QTDRES - 1
	JCE->JCE_OCUPAD := JCE->JCE_OCUPAD + 1
	
	MsUnLock()
	
ElseIf Found() .And. nTipo == 4 .And. (JCE->JCE_LIVRE > 0 .Or. cContVaga == "2")
	lRet := .T.
	
ElseIf Found() .And. nTipo == 5
	RecLock("JCE", .F.)
	
	JCE->JCE_LIVRE  := JCE->JCE_LIVRE  + 1
	JCE->JCE_OCUPAD := JCE->JCE_OCUPAD - 1
	
	MsUnLock()
	
ElseIf Found() .And. nTipo == 6 .And. (JCE->JCE_LIVRE > 0 .Or. cContVaga == "2")
	RecLock("JCE", .F.)
	
	JCE->JCE_LIVRE  := Iif(JCE->JCE_LIVRE <= 0 .And. cContVaga == "2", 0, JCE->JCE_LIVRE  - 1)
	JCE->JCE_OCUPAD := JCE->JCE_OCUPAD + 1
	
	MsUnLock()
	
ElseIf Found() .And. nTipo == 7
	RecLock("JCE", .F.)
	
	JCE->JCE_QTDRES := JCE->JCE_QTDRES + 1
	JCE->JCE_OCUPAD := JCE->JCE_OCUPAD - 1
	
	MsUnLock()
	
Else
	lRet := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna a area anterior.                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JAE->( RestArea(aAreaJAE) )
JAS->( RestArea(aAreaJAS) )

RestArea(aAreaAnt)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACHrVagas      ³ Autor ³ Gustavo Henrique³ Data ³ 15/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica o total horas referentes a horas de sabados,      ³±±
±±³          ³ domingos e feriados em um periodo de datas. 				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpN1 := ACHrVagas(ExpD1, ExpD2)                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpD1 : Data Inicial                                       ³±±
±±³          ³ ExpD2 : Data Final                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpN1 : Total de horas nao uteis no periodo.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo Academico                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACHrVagas( dDataIni, dDataFim )

Local nHoras  := 0
Local nInd	  := 0
Local nDias   := 0
Local cAcSabu := AllTrim( GetMV( "MV_ACSABU" ) )	// Considera sabado como dia util

// Total de dias no periodo
nDias := dDataFim - dDataIni

For nInd := 1 to nDias
	
	// Acresce uma unidade na data
	dDataIni := dDataIni + 1
	
	// For sabado e nao considera sabado como dia util
	If Dow( dDataIni ) == 7 .and. cAcSabu # "S"
		nHoras += 24
		
		// Se for domingo ou feriado
	ElseIf Dow( dDataIni ) # 7 .and. DataValida( dDataIni, .T. ) # dDataIni
		nHoras += 24
		
	EndIf
	
Next nInd

Return( nHoras )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ACDiaValido³ Autor ³ Marco Aurelio        ³ Data ³ 22/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica a partir da data passada como parametro, se o dia ³±±
±±³          ³ da semana referente a esta eh um dia valido para aula e    ³±±
±±³          ³ ainda, se esta data nao eh uma excecao constante no calen- ³±±
±±³          ³ dario academico.                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpC1 : Expressao logica                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ dData    : Data a ser avaliada                             ³±±
±±³          ³ cCodCur  : Codigo do curso                                 ³±±
±±³          ³ cPerLet  : Periodo letivo                                  ³±±
±±³          ³ cHabilitacao : Habilitacao                                 ³±±
±±³          ³ cDia     : Dia da semana                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACDiaValido(dData,cCodCur,cPerLet,cHabilitacao,cDia)
Local lRet  := .T.
Local aArea := GetArea()

DEFAULT cDia := Str(Dow(dData),1)

dbSelectArea("JAR") // Itens do Curso(Serie)
dbSetOrder(1)		// Curso + Periodo Letivo

If dbSeek(xFilial("JAR")+cCodCur+ cPerLet + cHabilitacao)
	If Posicione("JAH",1,xFilial("JAH")+cCodCur,"JAH_TIPO") == "004" .and. empty(JAR->JAR_CALACA)//Curso EAD e nao possui calendario academico
		lRet := .T.
	Else
		If &("JAR_AULA" + cDia) != "1"
			lRet := .F.
		Else
			
			dbSelectArea("JBV") // Feriado Academico
			dbSetOrder(1)       // Codigo
			
			dbSeek(xFilial("JBV")+JAR->JAR_CALACA)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se a data e valida em relacao ao calendario academico ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			While 	JBV->(!EoF()) .and. ( xFilial("JBV")+JAR->JAR_CALACA == JBV->JBV_FILIAL+JBV->JBV_COD )
				
				If ( dData >= JBV->JBV_DTINI .and. dData <= JBV->JBV_DTFIM )
					
					lRet := .F.
					
					Exit
					
				EndIf
				
				dbSkip()
				
			EndDo
			
		EndIf
	Endif
Else
	Help("",1,"REGNOIS")
	
	lRet := .F.
	
EndIf

RestArea(aArea)

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AcaVerJAR      ³ Autor ³ Gustavo Henrique³ Data ³ 21/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua ou desfaz uma reserva na Sala de Aula.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := AcaVerJAR(ExpC1, ExpC2, ExpC3, ExpC4, ExpN1,ExpC5)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Codigo do Curso                                    ³±±
±±³          ³ ExpC2 : Codigo do Periodo Letivo                           ³±±
±±³          ³ ExpC3 : Codigo da Habilitacao                              ³±±
±±³          ³ ExpC4 : Codigo da Turma                                    ³±±
±±³          ³ ExpN1 : Identifica o tipo da operacao :                    ³±±
±±³          ³         1 - Efetua Reserva                                 ³±±
±±³          ³         2 - Cancela Reserva                                ³±±
±±³          ³         3 - Efetiva Reserva, atualizando a Qtd. Ocupada    ³±±
±±³          ³         4 - Verifica se tem vaga                           ³±±
±±³          ³         5 - Desfaz a ocupacao da vaga do aluno             ³±±
±±³          ³         6 - Matricula o aluno sem passar pela reserva      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 : .T. (Ok) ou .F. (Nao Ok)                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo Academico                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AcaVerJAR(cCurso, cPerLet, cHabilitacao, nTipo, cFildes)

Local aAreaAnt := GetArea()
Local aAreaJAR := JAR->(GetArea())
Local lRet     := .T.
Local cFilJAR  := Iif(!Empty(cFildes) .and. (nTipo==5), cFildes, xFilial("JAR")) //-- .OR. nTipo == 7

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa o Arquivo JAR (Curso x Periodo Letivo).                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JAR")
dbSetOrder(1)
dbSeek( cFilJAR + cCurso + cPerLet + cHabilitacao)

If Found() .And. nTipo == 1 .And. JAR->JAR_QTDLIV > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Efetua uma reserva para o aluno.                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RecLock("JAR", .F.)
	
	If JAR->JAR_COBMAT <> '2' 
		JAR->JAR_QTDRES := JAR->JAR_QTDRES + 1
	Else
		JAR->JAR_QTDMAT := JAR->JAR_QTDMAT + 1
	Endif

	JAR->JAR_QTDLIV := JAR->JAR_QTDLIV - 1
	
	MsUnLock()
	
ElseIf Found() .And. nTipo == 2
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Desfaz uma reserva para o aluno.                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RecLock("JAR", .F.)
	
	JAR->JAR_QTDRES := JAR->JAR_QTDRES - 1
	JAR->JAR_QTDLIV := JAR->JAR_QTDLIV + 1
	
	MsUnLock()
	
ElseIf Found() .And. nTipo == 3
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Efetiva uma reserva para o aluno.                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RecLock("JAR", .F.)
	
	JAR->JAR_QTDRES := JAR->JAR_QTDRES - 1
	JAR->JAR_QTDMAT := JAR->JAR_QTDMAT + 1
	
	MsUnLock()
	
ElseIf Found() .And. nTipo == 4 .And. JAR->JAR_QTDLIV > 0
	lRet := .T.
	
ElseIf Found() .And. nTipo == 5
	RecLock("JAR", .F.)
	
	JAR->JAR_QTDLIV := JAR->JAR_QTDLIV + 1
	JAR->JAR_QTDMAT := JAR->JAR_QTDMAT - 1
	
	MsUnLock()
	
ElseIf Found() .And. nTipo == 6 .And. JAR->JAR_QTDLIV > 0
	RecLock("JAR", .F.)
	
	JAR->JAR_QTDLIV := JAR->JAR_QTDLIV - 1
	JAR->JAR_QTDMAT := JAR->JAR_QTDMAT + 1
	
	MsUnLock()
	
ElseIf Found() .And. nTipo == 7
	RecLock("JAR", .F.)
	
	JAR->JAR_QTDRES := JAR->JAR_QTDRES + 1
	JAR->JAR_QTDMAT := JAR->JAR_QTDMAT - 1
	
	MsUnLock()
	
Else
	lRet := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna a area anterior.                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aAreaJAR)
RestArea(aAreaAnt)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACTemVaga   ³ Autor ³ Gustavo Henrique           ³ Data ³ 26/03/02   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se existe vaga em um curso, periodo e turma informado  		³±±
±±³          ³ Caso nao informe a turma assume a primeira turma que tiver vaga		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Codigo do curso pretendido 									|±±
±±³          ³ ExpC2 : Codigo do periodo letivo pretendido							³±±
±±³          ³ ExpC3 : Codigo da Habilitacao pretendida                             ³±±
±±³          ³ ExpC4 (Opcional) : Codigo da turma no curso e periodo letivo.        ³±±
±±³          ³ ExpC5 : Numero do Requerimento                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAC                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACTemVaga( cCurso, cPerLet, cHabilitacao, cTurma, cNumReq, cFildes )

Local lRet
Local nCont
Local aTurmas
Local cDiscip
Local cFilJBO := Iif(!Empty(cFildes), cFildes, xFilial("JBO") )
Local cFilJAE := Iif(!Empty(cFildes), cFildes, xFilial("JAE") )

lRet := AcaVerJAR( cCurso, cPerLet, cHabilitacao, 4 )	// Verifica se existe vaga no curso, periodo e turma

If ! lRet
	// Nao ha vagas disponiveis para o curso e periodo letivo selecionados.
	Help( " ",1,"ACAXFUN_04	" )
Else
	
	If Empty( cTurma )
		
		aTurmas := {}		// Turmas com vagas disponiveis
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Seleciona apenas as turmas com vaga no curso e periodo informados ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JBO->( dbSetOrder( 1 ) )
		JBO->( dbSeek( cFilJBO + cCurso + cPerLet + cHabilitacao) )
		
		Do While JBO->( ! EoF() .and. JBO_CODCUR + JBO_PERLET + JBO_HABILI == cCurso + cPerLet + cHabilitacao)
			If JBO->( AcaVerJBO( JBO_CODCUR, JBO_PERLET, JBO_HABILI, JBO_TURMA, 4 ) )
				AAdd( aTurmas, JBO->JBO_TURMA )
			EndIf
			JBO->( dbSkip() )
		EndDo
		
		// Tem vaga em pelo menos uma turma
		lRet := ( Len( aTurmas ) > 0 )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Utiliza a primeira turma com vaga em todas as disciplinas da grade ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRet
			For nCont := 1 to Len( aTurmas )
				lRet := ACVagaDis( cCurso, cPerLet, cHabilitacao, aTurmas[nCont], @cDiscip )
				If lRet
					cTurma := aTurmas[nCont]
					Exit
				EndIf
			Next nCont
			If ! lRet
				// Nao ha vagas disponiveis para o curso, periodo letivo e turma selecionados. Disciplina : XXXXXXXX
				Help( " ",1,"ACAXFUN_05",,STR0023 + AllTrim( cNumReq ) + CRLF + STR0022 +;
				Posicione( "JAE", 1, cFilJAE + cDiscip, "JAE_DESC" ),4,0 )
			EndIf
		Else
			// Nao ha vagas disponiveis para o curso, periodo letivo e turma selecionados.
			Help( " ",1,"ACAXFUN_05",,STR0023 + AllTrim( cNumReq ), 4, 0 )
		EndIf
		
	Else
		
		JBO->( dbSetOrder( 1 ) )
		JBO->( dbSeek( cFilJBO + cCurso + cPerLet + cHabilitacao + cTurma ) )
		
		lRet := JBO->( AcaVerJBO( JBO_CODCUR, JBO_PERLET, JBO_HABILI, JBO_TURMA, 4 ) )
		
		If ! lRet
			// Nao ha vagas disponiveis para o curso, serie e turma selecionados.
			Help( " ",1,"ACAXFUN_05	",,STR0023 + AllTrim( cNumReq ), 4, 0  )
		Else
			lRet := ACVagaDis( cCurso, cPerLet, cHabilitacao, cTurma, @cDiscip )
			If ! lRet
				// Nao ha vagas disponiveis para o curso, periodo letivo e turma selecionados. Disciplina : XXXXX
				Help( " ",1,"ACAXFUN_05",,STR0023 + AllTrim( cNumReq ) + CRLF + STR0022 +;
				Posicione( "JAE", 1, cFilJAE + cDiscip, "JAE_DESC" ),4,0 )
			EndIf
		EndIf
		
	EndIf
	
EndIf

Return( lRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACVagaDis   ³ Autor ³ Gustavo Henrique           ³ Data ³ 01/04/02   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna .T. se existe vaga em todas as disciplinas do curso, periodo ³±±
±±³          ³ e turma. Caso nao exista vaga em uma das disciplinas da grade,  		³±±
±±³          ³ retorna .F.                                                      	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Codigo do curso pretendido 									|±±
±±³          ³ ExpC2 : Codigo do periodo letivo pretendido							³±±
±±³          ³ ExpC3 : Codigo da Habilitacao pretendida                             ³±±
±±³          ³ ExpC4 (Opcional) : Codigo da turma no curso e periodo letivo.        ³±±
±±³          ³ ExpC5 : Disciplina que nao tem vaga disponivel (referencia).         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAC                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACVagaDis( cCurso, cPerLet, cHabilitacao, cTurma, cDiscip )

Local nInd
Local nDisVaga
Local nDisSemVaga
Local lRet
Local aDisVaga		// Disciplinas com vaga
Local aDisSemVaga	// Disciplinas sem vaga

aDisVaga    := {}
aDisSemVaga := {}
lRet		:= .T.

JBL->( dbSetOrder( 1 ) )
JBL->( dbSeek( xFilial( "JBL" ) + cCurso + cPerLet + cHabilitacao + cTurma ) )

Do While JBL->( ! EoF() .and. JBL_FILIAL + JBL_CODCUR + JBL_PERLET + JBL_HABILI + JBL_TURMA == xFilial("JBL") + cCurso + cPerLet + cHabilitacao + cTurma )
	
	If Posicione("JAS",2,xFilial("JAS") + JBL->JBL_CODCUR + JBL->JBL_PERLET + JBL->JBL_HABILI + JBL->JBL_CODDIS,"JAS_ESCDIA") == "1"
		nDisVaga := aScan( aDisVaga, { |x| x[1] + x[2] + x[3] + x[4] + x[5] + x[6] + x[7] + x[8] == JBL->JBL_CODDIS + JBL->JBL_CODLOC + JBL->JBL_CODPRE + JBL->JBL_ANDAR + JBL->JBL_CODSAL + JBL->JBL_DIASEM + JBL->JBL_HORA1 + JBL->JBL_HORA2 })
	Else
		nDisVaga := aScan( aDisVaga, { |x| x[1] + x[2] + x[3] + x[4] + x[5] == JBL->JBL_CODDIS + JBL->JBL_CODLOC + JBL->JBL_CODPRE + JBL->JBL_ANDAR + JBL->JBL_CODSAL })
	EndIf
	
	If Empty( nDisVaga )
		
		If JBL->( AcaVerJCE( JBL_CODCUR, JBL_PERLET, JBL_HABILI, JBL_TURMA, JBL_CODDIS, JBL_CODLOC, JBL_CODPRE, JBL_ANDAR, JBL_CODSAL, JBL_DIASEM, JBL_HORA1, JBL_HORA2, 4 ) )
			AAdd( aDisVaga, { JBL->JBL_CODDIS, JBL->JBL_CODLOC, JBL->JBL_CODPRE, JBL->JBL_ANDAR, JBL->JBL_CODSAL, JBL->JBL_DIASEM, JBL->JBL_HORA1, JBL->JBL_HORA2 })
		Else
			If Posicione("JAS",2,xFilial("JAS") + JBL->JBL_CODCUR + JBL->JBL_PERLET + JBL->JBL_HABILI + JBL->JBL_CODDIS,"JAS_ESCDIA") == "1"
				nDisSemVaga := aScan( aDisSemVaga, { |x| x[1] + x[2] + x[3] + x[4] + x[5] + x[6] + x[7] + x[8] == JBL->JBL_CODDIS + JBL->JBL_CODLOC + JBL->JBL_CODPRE + JBL->JBL_ANDAR + JBL->JBL_CODSAL + JBL->JBL_DIASEM + JBL->JBL_HORA1 + JBL->JBL_HORA2 })
			Else
				nDisSemVaga := aScan( aDisSemVaga, { |x| x[1] + x[2] + x[3] + x[4] + x[5] == JBL->JBL_CODDIS + JBL->JBL_CODLOC + JBL->JBL_CODPRE + JBL->JBL_ANDAR + JBL->JBL_CODSAL })
			EndIf
			
			If Empty(nDisSemVaga)
				AAdd( aDisSemVaga, { JBL->JBL_CODDIS, JBL->JBL_CODLOC, JBL->JBL_CODPRE, JBL->JBL_ANDAR, JBL->JBL_CODSAL, JBL->JBL_DIASEM, JBL->JBL_HORA1, JBL->JBL_HORA2 })
			EndIf
		EndIf
		
	EndIf
	
	JBL->( dbSkip() )
	
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Percorre o vetor com as disciplinas sem vaga do curso, periodo e   ³
//³ turma verificando se existe correspondente no vetor de disciplinas ³
//³ com vaga. Caso nao exista, nao ha vaga para a disciplina.          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len( aDisSemVaga ) # 0
	For nInd := 1 to Len( aDisSemVaga )
		If Empty( aScan( aDisVaga, { |x| x[1] == aDisSemVaga[nInd][1] }) )
			cDiscip := aDisSemVaga[nInd][1]
			lRet := .F.
		EndIf
	Next nInd
EndIf

Return( lRet )







/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AcaX3Combo     ³ Autor ³ Marco Aurelo    ³ Data ³ 19/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna o conteudo do campo X3_Combo referente ao campo    ³±±
±±³          ³ passado como parametro.                     				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpC1 := AcaX3Combo(ExpC2, ExpC3)                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC2 : Nome do campo                                      ³±±
±±³          ³ ExpC3 : Conteudo a ser pesquisado                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpC1 : String referente a ExpC3                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo Academico                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AcaX3Combo(cCampo,cConteudo)
Local aSx3Box   := RetSx3Box( Posicione("SX3", 2, cCampo, "X3CBox()" ),,, 1 )
REturn Upper(AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = cConteudo } )][3] ))

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AcaPesqReg     ³ Autor ³ Marco Aurelo    ³ Data ³ 06/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Pesquisa registro em uma determinada tabela retornando o   ³±±
±±³          ³ conteurdo do campo solicitado.              				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpC1 := AcaPesqReg(ExpC2, ExpN1, ExpC3, ExpC4)            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC2 : Alias do arquivo                                   ³±±
±±³          ³ ExpN3 : Ordem do indice                                    ³±±
±±³          ³ ExpC3 : Chave para pesquisa                                ³±±
±±³          ³ ExpC4 : Campo a ser retornado                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpC1 : String referente a ExpC3                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo Academico                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AcaPesqReg(cAlias,nOrdem, cKey, cCampo)
Local cAreaAnt := If(Alias()=="SX3",X3_ARQUIVO,Alias())
Local nOrdAnt  := (cAreaAnt)->(IndexOrd())
Local nRegAnt  := (cAreaAnt)->(Recno())

dbSelectArea(cAlias)
dbSetOrder(nOrdem)

MsSeek(cKey)

cCampo := FieldGet( FieldPos((cAlias)->(cCampo)) )

dbSelectArea(cAreaAnt)
dbSetOrder(nOrdAnt)
dbGoto(nRegAnt)

Return(cCampo)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ACReqFin    ³ Autor ³ Luiz Eduardo Fael   ³ Data ³ 17/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Gera matrix com informacao para o combo box na web          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cNumReq -  Numero do Protocolo                              ³±±
±±³          ³ nCodIde -  Codigo ou Matricula do Requerente                ³±±
±±³          ³ dData   -  Data da Emissao                                  ³±±
±±³          ³ nValor  -  Valor da Requisicao                              ³±±
±±³          ³ lWeb    -  Tratamento de Funcao especifica para Web         ³±±
±±³          ³ cOrigem -  Conteudo do campo E1_ORIGEM.                     ³±±
±±³          ³ lExterno-  Indica se e'requerimento de externos.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Retorna Array contendo Informcao para emissao do boleto     ³±±
±±³          ³ aGeraSE1[n,01]  NUM                                         ³±±
±±³          ³ aGeraSE1[n,02]  PARCELA                                     ³±±
±±³          ³ aGeraSE1[n,03]  TIPO                                        ³±±
±±³          ³ aGeraSE1[n,04]  CLIENTE                                     ³±±
±±³          ³ aGeraSE1[n,05]  NOMCLI                                      ³±±
±±³          ³ aGeraSE1[n,06]  LOJA                                        ³±±
±±³          ³ aGeraSE1[n,07]  EMISSAO                                     ³±±
±±³          ³ aGeraSE1[n,08]  VENCTO                                      ³±±
±±³          ³ aGeraSE1[n,09]  VENCREA                                     ³±±
±±³          ³ aGeraSE1[n,10]  VALOR                                       ³±±
±±³          ³ aGeraSE1[n,11]  NATUREZ                                     ³±±
±±³          ³ aGeraSE1[n,12]  HIST                                        ³±±
±±³          ³ aGeraSE1[n,13]  EMIS1                                       ³±±
±±³          ³ aGeraSE1[n,14]  SALDO                                       ³±±
±±³          ³ aGeraSE1[n,15]  VENCORI                                     ³±±
±±³          ³ aGeraSE1[n,16]  MOEDA                                       ³±±
±±³          ³ aGeraSE1[n,17]  VLCRUZ                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAESP                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Rafael Rodr.³03/07/02³------³Inclusao do tratamento de Externos, que nao³±±
±±³            ³        ³      ³possuem registro no JA2.                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACReqFin(cNumReq,cCodIde,dData,nValor,lWeb,cOrigem,lExterno)

Local cTitulo
Local cParcela    := GetMV( "MV_1DUP" )
Local aReturn     := {}
Local cCodBco     := ""
Local cAgencia    := ""
Local cConta      := ""
Local nBolPrz     := GetMv("MV_ACRVENC")
Local nCont       := 0
Local aRespons    := {}         
Local cQuery      := " "

Default cOrigem   := "WEB410"
Default lExterno  := .F.

if aPrefixo == nil
	aPrefixo    := ACPrefixo()
endif                         


if !lExterno
	if JA2->( FieldPos("JA2_CODFAM") ) > 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Efetua Verificações relacionando Aluno aos responsáveis Financeiros encontrados na JC1 para posterior geração de Títulos.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JC1->( dbSetOrder(1) )
		JC1->( dbSeek(xFilial("JC1") + cCodIde ) )
		
		while JC1->( !eof() .and. JC1_FILIAL + JC1_NUMRA == xFilial("JC1") + cCodIde )
			// Adiciona valores relacionados a responsáveis Financeiros no Array
			AaDD( aRespons, { JC1->JC1_NUMRA,;  // 1  RA do Aluno
			JC1->JC1_NOME,;                     // 2  Nome do Responsavel
			JC1->JC1_EMAIL,;                    // 3  EMAIL do responsavel
			JC1->JC1_RG,;						// 4  RG do responsavel
			JC1->JC1_CPF,;						// 5  CPF do responsavel
			JC1->JC1_CEP,;                      // 6  CEP
			JC1->JC1_END,;                      // 7  END
			JC1->JC1_NUMEND,;                   // 8  NUMERO
			JC1->JC1_BAIRRO,;                   // 9  BAIRRO
			JC1->JC1_CIDADE,;                   // 10 CIDADE
			JC1->JC1_EST,;                      // 11 ESTADO
			JC1->JC1_DTNASC,;                   // 12 DT. NASCIMENTO
			JC1->JC1_PERC,;                     // 13 PERCENTUAL PARA GERACAO DE TITULOS
			JC1->JC1_PERREQ,;                   // 14 PERCENTUAL DE RESPONSABILIDADE SOBRE REQUERIMENTOS
			JC1->JC1_CLIENT,;                   // 15 CLIENTE - SA1
			JC1->JC1_LOJA,;                     // 16 LOJA    - SA1
			cParcela,;                          // 17 PARCELA
			nBolPrz,;                           // 18 PRAZO
			aPrefixo } )		                // 19 PREFIXO BOLETOS
			nCont++
			JC1->( dbSkip() )
		end
		
		if nCont > 0
			nValor := AGerTitRes( cNumReq, cCodIde, aRespons, nValor, dData, lWeb, cOrigem, lExterno )
		endif
		
	endif
	JA2->(dbSetOrder(1))
	JA2->(dbSeek(xFilial("JA2") + cCodIde))
	
	SA1->(dbSetOrder(1))
	SA1->(dbSeek(xFilial("SA1") + JA2->JA2_CLIENT + JA2->JA2_LOJA))
else
	JCR->(dbSetOrder(1))
	JCR->(dbSeek(xFilial("JCR") + cCodIde))
	
	SA1->(dbSetOrder(3))
	SA1->(dbSeek(xFilial("SA1") + JCR->JCR_CPF))
endif

if nValor > 0

	cCodBco  := Padr(GetMv("MV_ACRBCO"),TamSx3("A6_COD")[1])
	cAgencia := Padr(GetMv("MV_ACRAGEN"),TamSx3("A6_AGENCIA")[1])
	cConta   := Padr(GetMv("MV_ACRCON"),TamSx3("A6_NUMCON")[1])
	cTitulo  := GetSxeNum("SE1", "E1_NUM") // Obtem o numero do Titulo.
	
	If ExistBlock ("AC680ALT")
		U_AC680ALT(@nBolPrz,@cCodBco,@cAgencia,@cConta)
	endif	
		
	dbSelectArea("SA6")
	dbSetOrder(1)
	dbSeek(xFilial("SA6")+cCodBco+cAgencia+cConta)
	
	begin transaction
	
	dbSelectArea("SE1")
	dbSetOrder(1)
	While dbSeek(xFilial("SE1")+aPrefixo[__REQ]+cTitulo+cParcela)
		cTitulo := GetSxeNum("SE1", "E1_NUM") // Obtem o numero do Titulo.
	EndDo
	
	ConfirmSX8()
	
	Reclock("SE1",.T.)
	
	JBH->(dbSetOrder(1))
	JBH->(dbSeek( xFilial( "JBH" ) + cNumReq ))
	
	Replace     E1_FILIAL   With xFilial("SE1")
	Replace     E1_PREFIXO  With aPrefixo[__REQ]
	Replace     E1_NUM      With cTitulo
	Replace     E1_PARCELA  With cParcela
	Replace     E1_TIPO     With "BOL"
	Replace     E1_CLIENTE  With SA1->A1_COD
	Replace     E1_NOMCLI   With SA1->A1_NREDUZ
	Replace     E1_LOJA     With SA1->A1_LOJA
	Replace     E1_EMISSAO  With dData
	Replace     E1_VENCTO   With dData+nBolPrz
	Replace     E1_VENCREA  With DataValida(dData+nBolPrz, .T.)
	Replace     E1_VALOR    With nValor
	Replace     E1_NATUREZ  With GetNewPar( "MV_ACNTREQ", STR0195 ) //"REQUERIMEN"
	Replace     E1_HIST     With Posicione("JBF",1,xFilial("JBF")+JBH->(JBH_TIPO+JBH_VERSAO),"JBF_DESC")
	Replace     E1_EMIS1    With dData
	Replace     E1_SALDO    With nValor
	Replace     E1_VENCORI  With dData+nBolPrz
	Replace     E1_MOEDA    With 1
	Replace     E1_VLCRUZ   With xMoeda(nValor,1,1,dData)
	Replace     E1_STATUS   With "A"
	Replace     E1_ORIGEM   With cOrigem
	Replace     E1_FLUXO    With "S"
	Replace     E1_FILORIG  With xFilial("SE1")
	Replace     E1_NRDOC    With cNumReq
	Replace     E1_PORTADO  With cCodBco
	Replace     E1_AGEDEP   With cAgencia
	Replace     E1_CONTA    With cConta
		
	if !lExterno
	   	Replace E1_NUMRA    With cCodIde
	endif
	if !Empty( E1_PORTADO )
		Replace     E1_SITUACA  With "1"
	else
		Replace     E1_SITUACA  With "0"
	endif
	
	If ExistBlock ("AC410VCT")
		U_AC410VCT()
	endif
	
	SE1->( MsUnlock() )
	
	
	// Ponto de entrada para calculo do nosso numero, codigo de barras e linha de digitacao
	if ExistBlock("ger_se1")
		dbSelectArea("SE1")
		aArea2 := GetArea()
		U_ger_se1(aPrefixo[__REQ], cTitulo,cParcela,"BOL")
		RestArea(aArea2)
	endif
	
	AtuSalDup("+",SE1->E1_VALOR,SE1->E1_MOEDA,SE1->E1_TIPO,,SE1->E1_EMISSAO)
	
	end transaction

endif

	If lWeb
	dbSelectArea("SE1")
	dbSetOrder(1)
	if !lExterno
		While dbSeek(xFilial("SE1")+aPrefixo[__REQ]+cTitulo+cParcela)
			Reclock("SE1",.f.)
	   		Replace E1_NUMRA    With cCodIde 
	   		SE1->( MsUnlock() )	
	   		exit
	   	EndDo	   		
	endif
	
			cQuery := "select E1_NUM, E1_PARCELA, E1_VALOR, E1_CLIENTE, E1_NOMCLI, E1_LOJA, E1_TIPO "
   			cQuery += "  from "
			cQuery += RetSQLName("SE1") + " SE1 "
			cQuery += " where E1_FILIAL = '"+xFilial("SE1")+"' "
			cQuery += "   and E1_NRDOC  = '"+cNumReq+"' "
			cQuery += "   and E1_NUMRA  = '"+cCodIde+"' "
			cQuery += "   and SE1.D_E_L_E_T_ <> '*' "
	
			cQuery	:= ChangeQuery( cQuery )
			cArqTrb	:= CriaTrab(,.F.)
			dbUseArea( .T., "TopConnect", TCGenQry(,,cQuery), cArqTrb, .F., .F. )  
			
			nValor   := (cArqTrb)->E1_VALOR
			cTitulo  := (cArqTrb)->E1_NUM  
			cParcela := (cArqTrb)->E1_PARCELA
          	          
	   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta o array para a inclusao do titulo da Pre-Matricula.                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   
		While (cArqTrb)->( !Eof() )		
			AaDd(aReturn,{cNumReq,;
	    	(cArqTrb)->E1_VALOR,;
			aPrefixo[__REQ],;
    		(cArqTrb)->E1_NUM, ;
	    	(cArqTrb)->E1_PARCELA, ;
			"BOL",;
			(cArqTrb)->E1_CLIENTE,;
			(cArqTrb)->E1_NOMCLI,;
			(cArqTrb)->E1_LOJA,;
			dData,;
			dData+2,;
			DataValida(dData+2, .T.),;
			SA1->A1_NATUREZ,;
			"REQUISICAO",;
			dData,;
			nValor,;
			dData+2,;
			1,;
			xMoeda(nValor,1,1,dData),;
			"A",;
			"WEB410",;
			"S",;
			xFilial("SE1"),;
			ACAWCrip( aPrefixo[__REQ]+(cArqTrb)->E1_NUM+(cArqTrb)->E1_PARCELA+(cArqTrb)->E1_TIPO)})
		 
	   (cArqTrb)->(	dbSkip() )
	   
   	   EndDo		
	EndIf
			
Return aReturn


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACSepara    ³ Autor ³ Gustavo Henrique   ³ Data ³ 24/05/02   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna um vetor a partir de uma string separada pelo carac- ³±±
±±³          ³ ter passado como parãmetro, o default é "|"                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : String                                               ³±±
±±³          ³ ExpC2 : Caracter a ser retirado. Default "|"                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAC                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACSepara( cString, cCaracter )

Local nPos
Local cChar
Local cCampo
Local aRet := {}
Default cCaracter := "|"

nPos 	:= 1
cChar   := ""
cCampo	:= ""
aRet    := {}

Do While nPos <= Len(cString)
	Do While nPos <= Len(cString) .and. cChar # cCaracter
		cChar  := SubStr(cString, nPos,1)
		If cChar # cCaracter
			cCampo += cChar
		EndIf
		nPos++
	EndDo
	AAdd( aRet, cCampo )
	cChar  := ""
	cCampo := ""
EndDo

Return( aRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAWCheck ºAutor  ³Rafael Rodrigues    º Data ³  07/Jun/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera uma string hexadecimal randomica para ser usado em     º±±
±±º          ³links de Hypersites.                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParam.    ³ExpN01 : Tamanho da string desejada                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³String: Chave Randomica Gerada                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional - Hypersite                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAWCheck( nLen )
local cReturn	:= ""
local i			:= 0

for i := 1 to nLen
	cReturn += ntoc( randomize(0,16), 16, 1 )
next i

Return cReturn

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAWCrip  ºAutor  ³Rafael Rodrigues    º Data ³  10/Jun/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Criptografa uma string utilizando bases hexadecimal e       º±±
±±º          ³octadecimais e digitos de controle                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParam.    ³ExpC01 : String a ser encriptada                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³String: String encriptada                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional - Hypersite                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAWCrip( cText )
local cReturn	:= ""
local nDigito	:= 0
local i			:= 0

if len(cText) == 0
	Return cReturn
endif

for i := 1 to len( cText )
	nDigito += asc(subs(cText, i, 1))
	cReturn += ntoc(asc(subs(cText, i, 1)), 32, 2)
next i

for i := 1 to 4
	cReturn := ntoc(asc(subs(strzero(nDigito, 4, 0), i, 1)), 8, 2) + cReturn
next i

Return cReturn

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAWDecripºAutor  ³Rafael Rodrigues    º Data ³  10/Jun/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Descriptografa uma string criptografada pela funcao         º±±
±±º          ³ACAWDecrip                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParam.    ³ExpC01 : String a ser decriptada                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³String: String decriptada                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional - Hypersite                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAWDecrip( cText )
local cReturn	:= ""
local cDigito	:= ""
local nDigito	:= 0
local i			:= 0

if len(cText) == 0
	Return cReturn
endif

for i := 1 to 8 step 2
	cDigito := chr(cton(subs(cText, i, 2), 8)) + cDigito
next i

for i := 9 to len( cText ) step 2
	cReturn += chr(cton(subs(cText, i, 2), 32))
	nDigito += cton(subs(cText, i, 2), 32)
next i

if nDigito <> val(cDigito)		// Digito invalido
	cReturn := ""
endif

Return cReturn

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AcaConsDP      ³ Autor ³ Marcos Cesar    ³ Data ³ 21/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se a promocao do aluno tem que ser barrada.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1 := AcaConsDP(ExpC1, ExpC2, ExpC3, ExpL1)             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Numero do RA                                       ³±±
±±³          ³ ExpC2 : Codigo do Curso Vigente                            ³±±
±±³          ³ ExpC3 : Codigo do Periodo Letivo                           ³±±
±±³          ³ ExpC4 : Codigo da Habilitacao                              ³±±
±±³          ³ ExpL1 : Indica se e final de curso                         ³±±
±±³          ³ ExpL2 : Indica se estah sendo chamada pela Web             ³±±
±±³          ³ ExpN1 : Numero maximo de disciplinas em Exame no Per.Letivo³±±
±±³          ³ ExpN2 : Nota minima na disciplina para o Periodo Letivo    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA1 : Array contendo o retorno da verificacao. Estrutura:³±±
±±³          ³         array[1] : Total de Dependencias                   ³±±
±±³          ³         array[2] : Total de disciplinas a cursar           ³±±
±±³          ³         array[3] : Array com as disciplinas em Dependencia ³±±
±±³          ³         array[4] : Numero de disciplinas em Exame          ³±±
±±³          ³         array[5] : Indica se existe alguma disciplina com  ³±±
±±³          ³                    media abaixo da nota minima             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo Academico                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AcaConsDP(cNumRA, cCurso, cPerLet, cHabilitacao, lFimCurso, lWeb, nMaxEX, nNotMin )

Local aArea        := GetArea()
Local aDiscProc    := {}
Local aDiscDP      := {}
Local nElem        := 0
Local nNroDep      := 0
Local nNroCursando := 0
Local nNroExame	   := 0
Local lRepNotMin   := .F.
Local lNotMin      := .T.
Local lMaxEx	   := .T.
Local cAnoPer	:= Posicione( "JAR", 1, xFilial("JAR")+cCurso+cPerLet+cHabilitacao, "JAR_ANOLET" )+JAR->JAR_PERIOD
Local cTurma := ""
Local lAprovComp := .f.
Local aDiscRp :={}
Local nCont 

JBE->( dbSetOrder(3) )
if JBE->( dbSeek( xFilial("JBE")+"1"+cNumRA+cCurso+cPerlet+cHabilitacao ) )
	cTurma := JBE->JBE_TURMA
elseif JBE->( dbSeek( xFilial("JBE")+"5"+cNumRA+cCurso+cPerlet+cHabilitacao ) )
	cTurma := JBE->JBE_TURMA
elseif JBE->( dbSeek( xFilial("JBE")+"2"+cNumRA+cCurso+cPerlet+cHabilitacao ) )
	cTurma := JBE->JBE_TURMA
else
	JBE->( dbSetOrder(3) )
	JBE->( dbSeek( xFilial("JBE")+cNumRA+cCurso+cPerlet ) )
	cTurma := JBE->JBE_TURMA
endif

Default lWeb	:= .F.
Default nNotMin	:= 0                                                
Default nMaxEx  := 0

lNotMin	:= ( nNotMin # 0 )
lMaxEX  := ( nMaxEX  # 0 )
cNumRA	:= PADR(cNumRA,TamSX3( "JC7_NUMRA" )[1])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa todas as disciplinas de um aluno.              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JC7->( dbSetOrder(1) )
JC7->( dbSeek( xFilial("JC7")+cNumRA+cCurso+cPerLet+cHabilitacao+cTurma ) )

While JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA == xFilial("JC7")+cNumRA+cCurso+cPerLet+cHabilitacao+cTurma )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a disciplina ja foi processada.             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nElem := Ascan(aDiscProc, JC7->JC7_DISCIP)
	
	If Empty(nElem)
		Aadd(aDiscProc, JC7->JC7_DISCIP)
		
		JAH->(dbSetOrder(1))
		JAH->(dbSeek(xFilial("JAH") + JC7->JC7_CODCUR))
		
		JAY->(dbSetOrder(3))
		JAY->(dbSeek(xFilial("JAY") + JC7->JC7_DISCIP + JAH->JAH_CURSO + JAH->JAH_VERSAO))
		
		//verifica se disciplina pertence a componente e se esta aprovado
		lAprovComp := ACVerDPComp(JC7->JC7_NUMRA, JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_HABILI,  JC7->JC7_DISCIP )                                                                 
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Reprovado, disciplina em dependencias, somente para as  ³
		//³ disciplinas do tipo = normal.                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If JC7->JC7_SITUAC $ "3|4|5|A" .And. JC7->JC7_DPBAIX <> "1" .And. JAY->JAY_CONSDP == "1" .and. !lAprovComp .and. JAY->JAY_STATUS == "1"
			nNroDep++
			
			if lWeb
				Aadd(aDiscDp, {JC7->JC7_PERLET,;
				Posicione("JAE",1,xFilial("JAE")+JC7->JC7_DISCIP,"JAE_DESC"),;
				Posicione("JAS",2,xFilial("JAS")+JC7->JC7_CODCUR+JC7->JC7_PERLET+JC7->JC7_HABILI+JC7->JC7_DISCIP,"JAS_CARGA"),;
				JC7->JC7_DISCIP})
			Else
				Aadd(aDiscDp, JC7->JC7_DISCIP)
			EndIf

			// adiciona as disciplinas aprovadas porem reprovada pelo componente
			aDiscRp := ACVerRPComp(JC7->JC7_NUMRA, JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_HABILI,  JC7->JC7_DISCIP )
			nCont := 1
			While nCont <= Len(aDiscRp)
				nElem := Ascan( aDiscProc, aDiscRp[nCont][1] )
				If Empty( nElem )
					if lWeb
						Aadd(aDiscDp, {aDiscRp[nCont][2],;
						Posicione("JAE",1,xFilial("JAE")+aDiscRp[nCont][1],"JAE_DESC"),;
						Posicione("JAS",2,xFilial("JAS")+aDiscRp[nCont][4]+aDiscRp[nCont][2]+aDiscRp[nCont][5]+aDiscRp[nCont][1],"JAS_CARGA"),;
						aDiscRp[nCont][1]})
					Else
						Aadd(aDiscDp, aDiscRp[nCont][1])
					EndIf       
				EndIf	
				nCont++
			EndDo
			
		ElseIf 	JC7->JC7_SITUAC$"1/6" 
			if lFimCurso
				nNroCursando++
			elseif JC7->JC7_PERLET <= cPerLet .and. ( Empty( JC7->JC7_OUTCUR ) .or. cAnoPer == Posicione( "JAR", 1, xFilial("JAR")+JC7->(JC7_OUTCUR+JC7_OUTPER+JC7_OUTHAB), "JAR_ANOLET" ) + JAR->JAR_PERIOD )
				nNroCursando++
			endif
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Acumula disciplinas em exame                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lMaxEX .and. JC7->JC7_SITUAC == "5"
			nNroExame ++
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a media final de alguma das disciplinas     ³
		//³ estah abaixo da nota minima para o Periodo Letivo.      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lNotMin .and. JC7->JC7_MEDFIM < nNotMin .and. JC7->JC7_PERLET <= cPerLet .and. !lAprovComp
			lRepNotMin := .T.
		EndIf
		
	EndIf
	JC7->(dbSkip())
EndDo

RestArea(aArea)

Return { nNroDep, nNroCursando, aDiscDP, (nNroExame > nMaxEX), lRepNotMin }

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACFilCurOri ³ Autor ³ Gustavo Henrique     ³ Data ³ 03/07/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Filtra os cursos de origem em que o aluno estah matriculado   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ACFilCurOri     					    						³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpL1 : Indica se esta sendo chamado do valid do script       ³±±
±±³          ³ExpL2 : Indica se deve considerar apenas alunos ativos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ACAA410	        										    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACFilCurOri( lScript, lAtivo, lValPer, nRequi )

Local lRet		:= .T.
Local cAluno	:= Left( M->JBH_CODIDE, TamSX3( "JBE_NUMRA" )[1] )

Default lAtivo	:= .T.
Default lScript := .F.
Default lValPer := .F. 
Default nRequi  := 0	

If lScript
	
	lRet := ExistCpo( "JBE", M->JBH_SCP01, 2 )
	
	If lRet
		
		If lAtivo
			
			JBE->( dbSetOrder( 3 ) )
			lRet := JBE->( dbSeek( xFilial( "JBE" ) + "1" + cAluno + M->JBH_SCP01 ) ) 
			If lRet .And. lValPer
				If nRequi == 1
			   		M->JBH_SCP03 := JBE->JBE_PERLET	
			   		M->JBH_SCP04 := JBE->JBE_HABILI
			   		M->JBH_SCP05 := Posicione("JDK",1,xFilial("JDK") + JBE->JBE_HABILI,"JDK_DESC")
			   		M->JBH_SCP06 := JBE->JBE_TURMA
			   		M->JBH_SCP07 := JBE->JBE_ANOLET
			   		M->JBH_SCP08 := JBE->JBE_PERIOD
			   		M->JBH_SCP09 := JBE->JBE_SUBTUR
			   		M->JBH_SCP10 := Posicione("JAH",1,xFilial("JAH") + JBE->JBE_CODCUR,"JAH_CURSO")
			   	
			  	Elseif nRequi == 2
			       	M->JBH_SCP03 := JBE->JBE_PERLET	
			   		M->JBH_SCP04 := JBE->JBE_HABILI
			   		M->JBH_SCP05 := Posicione("JDK",1,xFilial("JDK") + JBE->JBE_HABILI,"JDK_DESC")
			   		M->JBH_SCP06 := JBE->JBE_TURMA
			   		M->JBH_SCP07 := JBE->JBE_ANOLET
			   		M->JBH_SCP08 := JBE->JBE_PERIOD
			   		M->JBH_SCP09 := Posicione("JA2",1,xFilial("JA2") + JBE->JBE_NUMRA,"JA2_FRESID")
			   		M->JBH_SCP10 := Posicione("JAH",1,xFilial("JAH") + JBE->JBE_CODCUR,"JAH_UNIDAD")
			   		M->JBH_SCP11 := Posicione("JA3",1,xFilial("JA3") + Posicione("JAH",1,xFilial("JAH") + JBE->JBE_CODCUR,"JAH_UNIDAD"),"JA3_DESLOC")
			   		M->JBH_SCP12 := Posicione("JAH",1,xFilial("JAH") + JBE->JBE_CODCUR,"JAH_CURSO")
			   		M->JBH_SCP13 := Posicione("JAF",1,xFilial("JAF") + Posicione("JAH",1,xFilial("JAH") + JBE->JBE_CODCUR,"JAH_CURSO"),"JAF_DESC")
			   		M->JBH_SCP14 := Posicione("JAH",1,xFilial("JAH") + JBE->JBE_CODCUR,"JAH_VERSAO")
			  	Endif 			
			Endif	
		Else
			
			JBE->( dbSetOrder( 1 ) )
			lRet := JBE->( dbSeek( xFilial( "JBE" ) + cAluno + M->JBH_SCP01 ) )
			
		EndIf
		
		If ! lRet
			// O aluno não está matriculado neste curso
			MsgStop( STR0025 )
		EndIf
		
	EndIf
	
Else
	
	// Seleciona os cursos em que o aluno estah ativo.
	If lAtivo
		lRet := ( JBE->JBE_NUMRA == cAluno .and. JBE->JBE_ATIVO == "1" )
	Else
		lRet := ( JBE->JBE_NUMRA == cAluno )
	EndIf
	
EndIf

Return( lRet )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACRetDep    ³ Autor ³ Gustavo Henrique     ³ Data ³ 29/10/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Retorna o departamento referente a expressao informada na     ³±±
±±³          ³Configuracao de Requerimentos.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ACRetDep        					    						³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ACAA410	        										    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACRetDep()

Return( Eval( &( "{ || " + JBG->JBG_CODDEP + " }" ) ) )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ AcaCurPad³ Autor ³ Rafael Rodrigues      ³ Data ³ 29/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Converte curso vigente em curso padrao.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACaCurPad     					    					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 : Nome do campo a ser pesquisado.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso 	     ³ Relatorios com filtro pelo curso padrao.	                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AcaCurPad( cCurVig )
Local aArea := JAH->( GetArea() )
Local cRet	:= Posicione("JAH", 1, xFilial("JAH")+cCurVig, "JAH_CURSO")
JAH->( RestArea( aArea ) )
Return cRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ AcaCurVer³ Autor ³ Fernando Gomes        ³ Data ³ 09/10/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Converte curso vigente em curso padrao, campo versao.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACaCurVer     					    					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 : Nome do campo a ser pesquisado.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso 	     ³ Relatorios com filtro pelo curso padrao.	                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AcaCurVer( cCurVig )
Local aArea := JAH->( GetArea() )
Local cRet	:= Posicione("JAH", 1, xFilial("JAH")+cCurVig, "JAH_VERSAO")
JAH->( RestArea( aArea ) )
Return cRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACNomeProf³ Autor ³ Rafael Rodrigues      ³ Data ³ 25/11/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Retorna o nome do professor, tratando a excessão de filiais ³±±
±±³          ³quando o parametro MV_ACFILPR estiver ativo.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ACNomeProf( cMatPrf )                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 : Matricula do Professor.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso 	     ³Relatorios que exibem o nome do professor.                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³           ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luis        ³16/08/05³----- ³Projeto de Customizacoes no Gestao Educa- ³±±
±±³Ricardo     ³        ³      ³cional (Supletivos):                      ³±±
±±³Cinalli     ³        ³      ³- Tratamento em paralelo das Tabelas:     ³±±
±±³            ³        ³      ³    JH3-Professores e SRA-Funcionarios.   ³±±
±±³------------³--------³------³------------------------------------------³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACNomeProf( cMatPrf, cRetorno )
local cRet		:= ""									// Cria a variavel de retorno
local cEmpAntes	:= SM0->M0_CODIGO
local cFilAntes	:= SM0->M0_CODFIL

Local cAlias	:= "   "							// Cria a variavel para a Tabela Ativa
Local lTabJH3	:= TCCanOpen(RetSqlName('JH3'))		// Valida Existencia da Tabela JH3 - Cad. de Professores

cAlias   := IIf( lTabJH3, "JH3"     , "SRA"     )	// Atualiza variavel com a Tabela Ativa
If Empty(cRetorno)
	cRetorno := IIf( lTabJH3, "JH3_NOME", "RA_NOME" )	// Atualiza variavel com nome do campo da Tabela Ativa
Endif

if &cAlias.->( dbSeek( xFilial( cAlias ) + cMatPrf ) )
	cRet := &cAlias.->( FieldGet( FieldPos( cRetorno ) ) )
elseif GetMV( "MV_ACFILPR" ) == "1"	.and. !Empty( xFilial( cAlias ) )	// 0 = Nao; 1 = Sim
	
	SM0->( dbSeek( SM0->M0_CODIGO ) )
	
	while SM0->( !eof() ) .and. SM0->M0_CODIGO == cEmpAntes
		if SM0->M0_CODFIL <> cFilAntes .and. &cAlias.->( dbSeek( SM0->M0_CODFIL + cMatPrf ) )
			cRet := &cAlias.->( FieldGet( FieldPos( cRetorno ) ) )
			exit
		endif
		SM0->( dbSkip() )
	end
	
	SM0->( dbSeek( cEmpAntes + cFilAntes ) )
	
endif

Return cRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACBrkLin  ³ Autor ³ Rafael Rodrigues      ³ Data ³ 26/11/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Retorna um array com as subfrases da frase passada no       ³±±
±±³          ³primeiro parametro, quebrando esta frase em frases com      ³±±
±±³          ³tamanho maximo menor ou igual ao segundo parametro.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ACBrkLin( cMessage, nLineSize )                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 : Frase a ser tratada.                                ³±±
±±³          ³ExpN1 : Tamanho maximo das linhas de retorno.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA1 : Array unidimensional com as linhas de texto.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Generico.                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACBrkLin( cMessage, nLineSize )
local aResult := {}
local nPos

// Elimina as quebras forcadas de linha e os espacos nas extremidades
cMessage := AllTrim( StrTran( cMessage, Chr(13)+Chr(10), ' ' ) )

if len( Alltrim( cMessage ) ) > nLineSize
	
	while len( Alltrim( cMessage ) ) > nLineSize
		
		nPos := Rat( ' ', Left( cMessage, nLineSize ) )
		
		nPos := if( nPos > nLineSize, nLineSize, if( nPos == 0, nLineSize + 1, nPos ) )
		
		aAdd( aResult, LTrim( Left( cMessage, nPos - 1 ) ) )
		cMessage := Alltrim( Subs( cMessage, nPos , len( cMessage ) ) )
		
	end
	
	if len( Alltrim( cMessage ) ) > 0
		aAdd( aResult, LTrim( cMessage ) )
	endif
	
else
	aAdd( aResult, cMessage )
endif

Return aResult


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACDlgDisp   ³ Autor ³ Gustavo Henrique     ³ Data ³ 08/01/03  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Dialogo para dispensa de disciplinas.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ACDlgDisp       					    						³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPC1 - Codigo da instituicao                                ³±±
±±³          ³ EXPC2 - Nome da instituicao                                  ³±±
±±³          ³ EXPC3 - Conceito informado                                   ³±±
±±³          ³ EXPC4 - Ano                                                  ³±±
±±³          ³ EXPC5 - Nome da disciplina                                   ³±±
±±³          ³ EXPN6 - Nota informada                                       ³±±
±±³          ³ EXPL7 - Indica se escolheu nota                              ³±±
±±³          ³ EXPL8 - Indica se escolheu conceito                          ³±±
±±³          ³ EXPL9 - Retorna .T. se confirmou a dispensa                  ³±±
±±³          ³ EXPL10- Indica se dispensou a disciplina                     ³±±
±±³          ³ EXPC11- Descricao do conceito                                ³±±
±±³          ³ EXPC12- Tipo de Curso                                        ³±±
±±³          ³ EXPC13- Descricao do Tipo de Curso                           ³±±
±±³          ³ EXPC14- Descricao da justificativa                           ³±±
±±³          ³ EXPC15- Indica se dispensou com aproveitamento de estudos    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ACAA670, ACAA060											    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACDlgDisp( cCodIns, cNomIns, cConceito, cAno, cNomDis, nNota, lNota, lConceito, lRet, lDispensa, cDesMCo, cTipCur, cDTipCu, lGeraConfl, nOper, cJustif, lAproveitamento, lMoviment, cCodDiscip, cNumra, cCurso, cPerlet, cHabili )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definição de variáveis³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local oDlg
Local oGrpDiscip
Local oGrpDados
Local oSayOper
Local oOper
Local oSayInst
Local oCodIns
Local oNomIns
Local oChkNota
Local oNota
Local oChkConceito
Local oConceito
Local oDesMCo
Local oSayPCon
Local oAno
Local oSayTCur
Local oTipCur
Local oDTipCu
Local oSayJust
Local oJustif
Local oBtOk
Local oBtCancel
Local oNomDis
Local cOper   	:= ""
Local aOper   	:= { STR0068, STR0069, STR0070 } //"Dispensa simples"###"Dispensa por Aproveitamento de Estudos"###"Não Dispensado"
Local lTipCur 	:= JCO->( FieldPos( "JCO_TIPCUR" ) ) > 0 .and. JCT->( FieldPos( "JCT_TIPCUR" ) ) > 0
Local lMemoJust 	:= If (If(Posicione("SX3",2,"JCT_JUSTIF","X3_CAMPO" )=="JCT_JUSTIF",.T.,.F.) .and. If(Posicione("SX3",2,"JCO_JUSTIF","X3_CAMPO" )=="JCO_JUSTIF",.T.,.F.),.T.,.F.)
Local nTop    	:= 0
Local oBtnBar

Default cTipCur    := Space(3)
Default cDTipCu    := Space(30)
Default cJustif    := Space(80)
Default lGeraConfl := .F.
Default nOper      := 0				// 1 = Dispensa Simples; 2 = Dispensa por Aproveitamento de Estudos; 3 = Não Dispensado
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Informações de Dispensa relativas ao Aproveitamento de Estudos ³
//³disponível na tela de Movimentação de Alunos.                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Default lMoviment  := .F.
Default cCodDiscip := ""
Default cNumra     := ""
Default cCurso     := ""
Default cPerlet    := ""
Default cHabili    := ""

If nOper == 0
	cOper := Iif( lDispensa, aOper[2], aOper[3] )
	nOper := Iif( lDispensa, 2, 3 )
Else
	cOper := aOper[nOper]
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria Dialog³
//ÀÄÄÄÄÄÄÄÄÄÄÄÙ
oDlg := MSDIALOG():Create()
oDlg:cName := "oDlg"
oDlg:cCaption := STR0039
oDlg:nLeft := 0
oDlg:nTop := 0
oDlg:nWidth	:= 545
oDlg:nHeight := iif( lMemoJust, 383, 283 )
oDlg:lShowHint := .F.
oDlg:lCentered := .T.

oGrpDiscip := TGROUP():Create(oDlg)
oGrpDiscip:cName := "oGrpDiscip"
oGrpDiscip:cCaption := STR0075
oGrpDiscip:nLeft := 11
oGrpDiscip:nTop := 4
oGrpDiscip:nWidth := 516
oGrpDiscip:nHeight := 41
oGrpDiscip:lShowHint := .F.
oGrpDiscip:lReadOnly := .F.
oGrpDiscip:Align := 0
oGrpDiscip:lVisibleControl := .T.

oNomDis := TGET():Create(oDlg)
oNomDis:cName := "oNomDis"
oNomDis:nLeft := 18
oNomDis:nTop := 19
oNomDis:nWidth := 501
oNomDis:nHeight := 21
oNomDis:lShowHint := .F.
oNomDis:lReadOnly := .F.
oNomDis:Align := 0
oNomDis:cVariable := "cNomDis"
oNomDis:bSetGet := {|u| If(PCount()>0,cNomDis:=u,cNomDis) }
oNomDis:lVisibleControl := .T.
oNomDis:lPassword := .F.
oNomDis:Picture := "@S59"
oNomDis:lHasButton := .F.
oNomDis:bWhen := {|| .F. }

oGrpDados := TGROUP():Create(oDlg)
oGrpDados:cName := "oGrpDados"
oGrpDados:nLeft := 11
oGrpDados:nTop := 48
oGrpDados:nWidth := 516
oGrpDados:nHeight := if(lMemoJust,264,164)
oGrpDados:lShowHint := .F.
oGrpDados:lReadOnly := .F.
oGrpDados:Align := 0
oGrpDados:lVisibleControl := .T.

oSayOper := TSAY():Create(oDlg)
oSayOper:cName := "oSayOper"
oSayOper:cCaption := STR0092
oSayOper:nLeft := 17
oSayOper:nTop := 57
oSayOper:nWidth := 65
oSayOper:nHeight := 17
oSayOper:lShowHint := .F.
oSayOper:lReadOnly := .F.
oSayOper:Align := 0
oSayOper:lVisibleControl := .T.
oSayOper:lWordWrap := .F.
oSayOper:lTransparent := .F.

oOper := TCOMBOBOX():Create(oDlg)
oOper:cName := "oOper"
oOper:nLeft := 87
oOper:nTop := 55
oOper:nWidth := 225
oOper:nHeight := 21
oOper:lShowHint := .F.
oOper:lReadOnly := .F.
oOper:Align := 0
oOper:cVariable := "cOper"
oOper:bSetGet := {|u| If(PCount()>0, cOper:=u, cOper) }
oOper:lVisibleControl := .T.
oOper:aItems := aOper
oOper:nAt := nOper
oOper:bValid := {|| ACDlgValid( cOper, @lDispensa, lGeraConfl ) }
oOper:bChange := {|| ACDlgChkDisp( cOper, oNota, @nNota, oCodIns, @cCodIns, oNomIns, @cNomIns, oConceito, @cConceito, oAno, @cAno, oChkNota, oChkConceito, lNota, oDesMCo, @cDesMCo, @oJustif ) }

oSayInst := TSAY():Create(oDlg)
oSayInst:cName := "oSayInst"
oSayInst:cCaption := STR0040
oSayInst:nLeft := 17
oSayInst:nTop := 84
oSayInst:nWidth := 64
oSayInst:nHeight := 17
oSayInst:lShowHint := .F.
oSayInst:lReadOnly := .F.
oSayInst:Align := 0
oSayInst:lVisibleControl := .T.
oSayInst:lWordWrap := .F.
oSayInst:lTransparent := .F.

oCodIns := TGET():Create(oDlg)
oCodIns:cF3 := "JCL"
oCodIns:cName := "oCodIns"
oCodIns:nLeft := 87
oCodIns:nTop := 81
oCodIns:nWidth := 66
oCodIns:nHeight := 21
oCodIns:lShowHint := .F.
oCodIns:lReadOnly := .F.
oCodIns:Align := 0
oCodIns:cVariable := "cCodIns"
oCodIns:bSetGet := {|u| If(PCount()>0,cCodIns:=u,cCodIns) }
oCodIns:lVisibleControl := .T.
oCodIns:lPassword := .F.
oCodIns:Picture := PesqPict("JCL","JCL_CODIGO")
oCodIns:lHasButton := .F.
oCodIns:bValid := {|| AC060VrIns(cCodIns,@cNomIns) }

oNomIns := TGET():Create(oDlg)
oNomIns:cName := "oNomIns"
oNomIns:nLeft := 161
oNomIns:nTop := 81
oNomIns:nWidth := 357
oNomIns:nHeight := 21
oNomIns:lShowHint := .F.
oNomIns:lReadOnly := .F.
oNomIns:Align := 0
oNomIns:cVariable := "cNomIns"
oNomIns:bSetGet := {|u| If(PCount()>0,cNomIns:=u,cNomIns) }
oNomIns:lVisibleControl := .T.
oNomIns:lPassword := .F.
oNomIns:Picture := "@S42"
oNomIns:lHasButton := .F.
oNomIns:bWhen := {|| .F. }

oChkNota := TCHECKBOX():Create(oDlg)
oChkNota:cName := "oChkNota"
oChkNota:cCaption := STR0041
oChkNota:nLeft := 16
oChkNota:nTop := 109
oChkNota:nWidth := 64
oChkNota:nHeight := 17
oChkNota:lShowHint := .F.
oChkNota:lReadOnly := .F.
oChkNota:Align := 0
oChkNota:cVariable := "lNota"
oChkNota:bSetGet := {|u| If(PCount()>0,lNota:=u,lNota) }
oChkNota:lVisibleControl := .T.
oChkNota:bChange := {|| ACDlgChkNota(@lConceito,lNota,oConceito,@cConceito,oChkConceito,oNota,oDesMCo,@cDesMCo) }

oNota := TGET():Create(oDlg)
oNota:cName := "oNota"
oNota:nLeft := 86
oNota:nTop := 106
oNota:nWidth := 66
oNota:nHeight := 21
oNota:lShowHint := .F.
oNota:lReadOnly := .F.
oNota:Align := 0
oNota:cVariable := "nNota"
oNota:bSetGet := {|u| If(PCount()>0,nNota:=u,nNota) }
oNota:lVisibleControl := .T.
oNota:lPassword := .F.
oNota:Picture := ACPicture("JBS_NOTA")
oNota:lHasButton := .F.

oChkConceito := TCHECKBOX():Create(oDlg)
oChkConceito:cName := "oChkConceito"
oChkConceito:cCaption := STR0042
oChkConceito:nLeft := 16
oChkConceito:nTop := 133
oChkConceito:nWidth := 66
oChkConceito:nHeight := 17
oChkConceito:lShowHint := .F.
oChkConceito:lReadOnly := .F.
oChkConceito:Align := 0
oChkConceito:cVariable := "lConceito"
oChkConceito:bSetGet := {|u| If(PCount()>0,lConceito:=u,lConceito) }
oChkConceito:lVisibleControl := .T.
oChkConceito:bChange := {|| ACDlgChkCon(lConceito,@lNota,oNota,@nNota,oChkNota,oConceito,oDesMCo) }

oConceito := TGET():Create(oDlg)
oConceito:cName := "oConceito"
oConceito:nLeft := 86
oConceito:nTop := 131
oConceito:nWidth := 66
oConceito:nHeight := 21
oConceito:lShowHint := .F.
oConceito:lReadOnly := .F.
oConceito:Align := 0
oConceito:cVariable := "cConceito"
oConceito:bSetGet := {|u| If(PCount()>0,cConceito:=u,cConceito) }
oConceito:lVisibleControl := .T.
oConceito:lPassword := .F.
oConceito:Picture := "@!"
oConceito:lHasButton := .F.

oDesMCo := TGET():Create(oDlg)
oDesMCo:cName := "oDesMCo"
oDesMCo:nLeft := 160
oDesMCo:nTop := 130
oDesMCo:nWidth := 358
oDesMCo:nHeight := 21
oDesMCo:lShowHint := .F.
oDesMCo:lReadOnly := .F.
oDesMCo:Align := 0
oDesMCo:cVariable := "cDesMCo"
oDesMCo:bSetGet := {|u| If(PCount()>0,cDesMCo:=u,cDesMCo) }
oDesMCo:lVisibleControl := .T.
oDesMCo:lPassword := .F.
oDesMCo:Picture := "@S42"
oDesMCo:lHasButton := .F.

oSayPCon := TSAY():Create(oDlg)
oSayPCon:cName := "oSayPCon"
oSayPCon:cCaption := STR0043
oSayPCon:nLeft := 17
oSayPCon:nTop := 159
oSayPCon:nWidth := 64
oSayPCon:nHeight := 17
oSayPCon:lShowHint := .F.
oSayPCon:lReadOnly := .F.
oSayPCon:Align := 0
oSayPCon:lVisibleControl := .T.
oSayPCon:lWordWrap := .F.
oSayPCon:lTransparent := .F.

oAno := TGET():Create(oDlg)
oAno:cName := "oAno"
oAno:nLeft := 86
oAno:nTop := 155
oAno:nWidth := 431
oAno:nHeight := 21
oAno:lShowHint := .F.
oAno:lReadOnly := .F.
oAno:Align := 0
oAno:cVariable := "cAno"
oAno:bSetGet := {|u| If(PCount()>0,cAno:=u,cAno) }
oAno:lVisibleControl := .T.
oAno:lPassword := .F.
oAno:Picture := "@S51"
oAno:lHasButton := .F.

nTop := 182

oSayTCur := TSAY():Create(oDlg)
oSayTCur:cName := "oSayTCur"
oSayTCur:cCaption := STR0065
oSayTCur:nLeft := 17
oSayTCur:nTop := nTop
oSayTCur:nWidth := 65
oSayTCur:nHeight := 17
oSayTCur:lShowHint := .F.
oSayTCur:lReadOnly := .F.
oSayTCur:Align := 0
oSayTCur:lVisibleControl := lTipCur
oSayTCur:lWordWrap := .F.
oSayTCur:lTransparent := .F.

oTipCur := TGET():Create(oDlg)
oTipCur:cName := "oTipCur"
oTipCur:nLeft := 86
oTipCur:nTop := nTop
oTipCur:nWidth := 66
oTipCur:nHeight := 21
oTipCur:lShowHint := .F.
oTipCur:lReadOnly := .F.
oTipCur:Align := 0
oTipCur:cVariable := "cTipCur"
oTipCur:bSetGet := {|u| If(PCount()>0,cTipCur:=u,cTipCur) }
oTipCur:lVisibleControl := lTipCur
oTipCur:lPassword := .F.
oTipCur:Picture := "@!"
oTipCur:lHasButton := .F.
oTipCur:bValid := {|| cDTipCu := Tabela("FC",cTipCur,.F.), Empty(cTipCur) .or. ExistCpo("SX5", "FC"+cTipCur) }
If lTipCur
	oTipCur:cF3 := "FC"
EndIf

oDTipCu := TGET():Create(oDlg)
oDTipCu:cName := "oDTipCu"
oDTipCu:nLeft := 160
oDTipCu:nTop := nTop
oDTipCu:nWidth := 357
oDTipCu:nHeight := 21
oDTipCu:lShowHint := .F.
oDTipCu:lReadOnly := .F.
oDTipCu:Align := 0
oDTipCu:cVariable := "cDTipCu"
oDTipCu:bSetGet := {|u| If(PCount()>0,cDTipCu:=u,cDTipCu) }
oDTipCu:lVisibleControl := lTipCur
oDTipCu:lPassword := .F.
oDTipCu:Picture := "@S42"
oDTipCu:lHasButton := .F.

oSayJust:= TSAY():Create(oDlg)
oSayJust:cName := "oSayJust"
oSayJust:cCaption := STR0104	// Justificativa
oSayJust:nLeft := 17
oSayJust:nTop := nTop+25
oSayJust:nWidth := 65
oSayJust:nHeight := 17
oSayJust:lShowHint := .F.
oSayJust:lReadOnly := .F.
oSayJust:Align := 0
oSayJust:lVisibleControl := lMemoJust
oSayJust:lWordWrap := .F.
oSayJust:lTransparent := .F.

if lMemoJust
	@ 105, 043 GET oJustif VAR cJustif MEMO OF oDlg PIXEL SIZE 213,40
endif

oBtOk := SBUTTON():Create(oDlg)
oBtOk:cName := "oBtOk"
oBtOk:nLeft := 413
oBtOk:nTop := if(lMemoJust,320,220)
oBtOk:nWidth := 52
oBtOk:nHeight := 22
oBtOk:lShowHint := .F.
oBtOk:lReadOnly := .F.
oBtOk:Align := 0
oBtOk:lVisibleControl := .T.
oBtOk:nType := 1
oBtOk:bAction := {|| ACDlgVerNota(@lRet,oDlg,lNota,nNota,cConceito,lDispensa, cOper) }

oBtCancel := SBUTTON():Create(oDlg)
oBtCancel:cName := "oBtCancel"
oBtCancel:nLeft := 474
oBtCancel:nTop := if(lMemoJust,320,220)
oBtCancel:nWidth := 52
oBtCancel:nHeight := 22
oBtCancel:lShowHint := .F.
oBtCancel:lReadOnly := .F.
oBtCancel:Align := 0
oBtCancel:lVisibleControl := .T.
oBtCancel:nType := 2
oBtCancel:bAction := {|| lRet := .F., oDlg:End() }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chamada efetuada pela rotina de Aproveitamento de Estudos na ACAA060  ³
//³Botão responsável pela montagem de oDlg, responsável pela Dispensa de ³
//³Disciplinas externas.                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lMoviment // Se for chamada pela Movimentação de Alunos
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tratamento para tema "Flat"³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (Alltrim(GetTheme()) == "FLAT").Or. SetMdiChild()
		oBtDisp := SBUTTON():Create(oDlg)
		oBtDisp:cName := "oBtDisp"
		oBtDisp:cCaption := STR0111
		oBtDisp:nLeft := 329
		oBtDisp:nTop := if(lMemoJust,320,220)
		oBtDisp:nWidth := 76
		oBtDisp:nHeight := 22
		oBtDisp:lShowHint := .F.
		oBtDisp:lReadOnly := .F.
		oBtDisp:Align := 0
		oBtDisp:lVisibleControl := .T.
		if FunName() == "ACAA241"
			oBtDisp:bAction := {|| AC010DiExt(cCodIns, cNomIns, cConceito, cAno, cNomDis, nNota, lNota, lConceito, lRet, lDispensa, cDesMCo, cTipCur, cDTipCu, lGeraConfl, nOper, cJustif, lAproveitamento, lMoviment, cCodDiscip, cNumra, cCurso, cPerlet, cHabili, cOper) }
		else
			oBtDisp:bAction := {|| AC060DiExt(cCodIns, cNomIns, cConceito, cAno, cNomDis, nNota, lNota, lConceito, lRet, lDispensa, cDesMCo, cTipCur, cDTipCu, lGeraConfl, nOper, cJustif, lAproveitamento, lMoviment, cCodDiscip, cNumra, cCurso, cPerlet, cHabili, cOper) }
		endif
	else
		if FunName() == "ACAA241"
			DEFINE 	SBUTTON 	oBntBar							;// Nome do objeto
			FROM		110, 160 							;// Coordenadas de posicionamento
			TYPE    	11 									;// Tipo do botao - Edicao
			ENABLE OF 	oDlg  								;// Janela a qual pertence
			ACTION 		AC010DiExt(cCodIns, cNomIns, cConceito, cAno, cNomDis, nNota, lNota, lConceito, lRet, lDispensa, cDesMCo, cTipCur, cDTipCu, lGeraConfl, nOper, cJustif, lAproveitamento, lMoviment, cCodDiscip, cNumra, cCurso, cPerlet, cHabili, cOper)	 // Acao a ser executada
		else
			DEFINE 	SBUTTON 	oBntBar							;// Nome do objeto
			FROM		110, 160 							;// Coordenadas de posicionamento
			TYPE    	11 									;// Tipo do botao - Edicao
			ENABLE OF 	oDlg  								;// Janela a qual pertence
			ACTION 		AC060DiExt(cCodIns, cNomIns, cConceito, cAno, cNomDis, nNota, lNota, lConceito, lRet, lDispensa, cDesMCo, cTipCur, cDTipCu, lGeraConfl, nOper, cJustif, lAproveitamento, lMoviment, cCodDiscip, cNumra, cCurso, cPerlet, cHabili, cOper)	 // Acao a ser executada
		endif
	endif
endif

If lNota
	oNota:Enable()
	oConceito:Disable()
	oConceito:Refresh()
	oDesMCo:Disable()
	oDesMCo:Refresh()
Else
	oConceito:Enable()
	oDesMCo:Enable()
	oNota:Disable()
	oNota:Refresh()
EndIf

Eval( oOper:bChange )

oDlg:Activate()

lDispensa := If( cOper == STR0068 .or. cOper == STR0069, .T., .F. ) //Dispensa Simples ou Dispensa por Aproveitamento de Estudos
lAproveitamento := If( cOper == STR0069, .T., .F. )	// Dispensa por Aproveitamento de Estudos

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAXFUN   ºAutor  ³Microsiga           º Data ³  08/13/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACDlgValid( cOper, lDispensa, lGeraConfl )
Local lRet := .T.

if lGeraConfl .and. cOper == STR0070
	lDispensa := .T.
	lRet 	  := .F.
	Aviso( STR0093, STR0094, {"Ok"} )
endif

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACDlgChkDisp  ³ Autor ³Marco Aurelio     ³ Data ³ 20/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao auxiliar para tratamento da CheckBox quando clicado ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACDlgChkDisp(lExp1,oExp2,nExp3)                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPL1 - Determina se dispensou a disciplina                ³±±
±±³          ³ EXPO2 - Objeto referente a nota                            ³±±
±±³          ³ EXPN3 - Nota referente a dispensa da disciplina            ³±±
±±³          ³ EXPO4 - Objeto referente ao codigo da instituicao          ³±±
±±³          ³ EXPC5 - Codigo da instituicao                              ³±±
±±³          ³ EXPO6 - Objeto referente ao nome da instituicao            ³±±
±±³          ³ EXPC7 - Nome da instituicao                                ³±±
±±³          ³ EXPO8 - Objeto referente ao conceito                       ³±±
±±³          ³ EXPC9 - Conceito atribuido                                 ³±±
±±³          ³ EXPO10- Objeto referente ao ano                            ³±±
±±³          ³ EXPC11- Ano atribuido                                      ³±±
±±³          ³ EXPO12- Objeto referente a nota                            ³±±
±±³          ³ EXPO13- Objeto referente ao conceito                       ³±±
±±³          ³ EXPL14- Indica se selecionou nota                          ³±±
±±³          ³ EXPO15- Objeto referente a descricao do conceito           ³±±
±±³          ³ EXPC16- Descricao do conceito                              ³±±
±±³          ³ EXPC17- Objeto referente a justificativa de dispensa       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060, Acaa670                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function ACDlgChkDisp(cOper,oNota,nNota,oCodIns,cCodIns,oNomIns,cNomIns,oConceito,cConceito,oAno,cAno,oChkNota,oChkConceito,lNota,oDesMCo,cDesMCo,oJustif)

Local lMemoJust 	:= If (If(Posicione("SX3",2,"JCT_JUSTIF","X3_CAMPO" )=="JCT_JUSTIF",.T.,.F.) .and. If(Posicione("SX3",2,"JCO_JUSTIF","X3_CAMPO" )=="JCO_JUSTIF",.T.,.F.),.T.,.F.)

If cOper == STR0069 //Dispensa por Aproveitamento de Estudos
	If lNota
		oNota:Enable()
		oConceito:Disable()
		oConceito:Refresh()
		oDesMCo:Disable()
		oDesMCo:Refresh()
	Else
		oConceito:Enable()
		oDesMCo:Enable()
		oNota:Disable()
		oNota:Refresh()
	EndIf
	
	oCodIns:Enable()
	oNomIns:Enable()
	oAno:Enable()
	oChkConceito:Enable()
	oChkNota:Enable()
	if lMemoJust
		oJustif:Enable()
	endif
	oCodIns:SetFocus()
Else
	cConceito := Space( TamSX3("JCO_MEDCON")[1] )
	cDesMCo   := Space( TamSX3("JCO_DESMCO")[1] )
	cCodIns   := Space( TamSX3("JCO_CODINS")[1] )
	cNomIns   := Space(40)
	cAno      := Space( TamSX3("JC7_ANOINS")[1] )
	nNota     := 0
	
	oNota:Disable()
	oNota:Refresh()
	oCodIns:Disable()
	oCodIns:Refresh()
	oNomIns:Disable()
	oNomIns:Refresh()
	oConceito:Disable()
	oConceito:Refresh()
	oDesMCo:Disable()
	oDesMCo:Refresh()
	oAno:Disable()
	oAno:Refresh()
	oChkConceito:Disable()
	oChkNota:Disable()
	if lMemoJust
		oJustif:Disable()
		oJustif:Refresh()
	endif
Endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACDlgChkNota  ³ Autor ³Marco Aurelio     ³ Data ³ 20/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao auxiliar para tratamento da CheckBox quando clicado ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACDlgChkNota()                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPL1 - Determina se o checkbox de conceito esta marcado   ³±±
±±³          ³ EXPL2 - Determina se o checkbox de nota esta marcado       ³±±
±±³          ³ EXPO3 - Objeto referente a conceito                        ³±±
±±³          ³ EXPC4 - Conceito atribuido                                 ³±±
±±³          ³ EXPO5 - Indica se selecionou conceito                      ³±±
±±³          ³ EXPO6 - Indica se selecionou nota                          ³±±
±±³          ³ EXPO7 - Objeto referente a descricao do conceito           ³±±
±±³          ³ EXPC8 - Descricao do conceito atribuido                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060, Acaa670                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ACDlgChkNota(lConceito,lNota,oConceito,cConceito,oChkConceito,oNota,oDesMCo,cDesMCo)

If lNota
	
	lConceito := .f.
	cConceito := Space( TamSX3("JCO_MEDCON")[1] )
	cDesMCo   := Space( TamSX3("JCO_DESMCO")[1] )
	
	oChkConceito:Refresh()
	oConceito:Disable()
	oConceito:Refresh()
	oDesMCo:Disable()
	oDesMCo:Refresh()
	oNota:Enable()
	oNota:SetFocus()
	
Else
	
	oNota:Disable()
	oNota:Refresh()
	
Endif

Return( NIL )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACDlgChkCon   ³ Autor ³Marco Aurelio     ³ Data ³ 20/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao auxiliar para tratamento da CheckBox quando clicado ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ADlgChkCon()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPL1 - Indica se selecionou conceito                      ³±±
±±³          ³ EXPL2 - Indica se selecionou nota                          ³±±
±±³          ³ EXPO3 - Objeto referente a nota                            ³±±
±±³          ³ EXPN4 - Nota referente a dispensa da disciplina            ³±±
±±³          ³ EXPO5 - Objeto referente a nota                            ³±±
±±³          ³ EXPO6 - Objeto referente ao conceito                       ³±±
±±³          ³ EXPO7 - Objeto referente a descricao do conceito           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060, Acaa670                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ACDlgChkCon (lConceito,lNota,oNota,nNota,oChkNota,oConceito,oDesMCo)

If lConceito
	
	lNota := .f.
	nNota := 0
	
	oNota:Refresh()
	oNota:Disable()
	oChkNota:Refresh()
	oConceito:Enable()
	oDesMCo:Enable()
	oConceito:SetFocus()
	
Else
	oConceito:Disable()
	oConceito:Refresh()
	oDesMCo:Disable()
	oDesMCo:Refresh()
Endif

Return( NIL )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACDlgVerNota   ³ Autor ³ Marco Aurelio   ³ Data ³ 17/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o curso pode ser selecionado.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACDlgVerNota()                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPL1 - Verificacao de nota OK                             ³±±
±±³          ³ EXPO2 - Objeto do dialogo                                  ³±±
±±³          ³ EXPL3 - Indica se foi avaliado por Nota                    ³±±
±±³          ³ EXPN4 - Nota atribuida                                     ³±±
±±³          ³ EXPC5 - Conceito atribuido                                 ³±±
±±³          ³ EXPL6 - Indica se dispensa a disciplina                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060, Acaa670                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ACDlgVerNota(lRet,oDlg,lNota,nNota,cConceito,lDispensa, cOper)

lRet := ! ( lDispensa .and. ( ( !lNota .and. Empty(cConceito) ) .or. ( lNota .and. Empty(nNota) )) )

If ! lRet .and. cOper == STR0069
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Para efetivar a dispensa e necessario informar a nota ou conceito ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Help(" ",1,"ACAA060_26")
Else
	lRet := .T.
	oDlg:End()
EndIf


Return( NIL )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AcFMTSQL  ºAutor  ³Wagner Manfre       º Data ³  02/17/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Formata uma variavel texto recebe um parametro separado porº±±
±±º          ³ uma constante remonta no formato utilizado pela clausula inº±±
±±º          ³ do SQL                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6/AP7 cVarRet := FMTSQL(cPAR1,cConst1)                   º±±
±±º          ³ onde    cPAR1 = parametro de entrada ex. "001/002"         º±±
±±º          ³         cconst1 = Contante a procurar ex. "/"              º±±
±±º          ³         cVarRet = retorno  ex. '001','002'                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±º          ³ se omitido o parametro cConst1 sera assumido "/"           º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function AcFmtSql(cTexto,cBusca)
Local cRet := ""
Local nPosAtu := 0
Local cTemp := ""
Local cInicio := ""

default cBusca := "/"

while len(cTexto) > 0
	nPosAtu := at(cBusca,cTexto)
	if nPosAtu > 0
		cTemp := alltrim(substr(cTexto,1,nposAtu-1))
		cTexto := substr(cTexto,nPosAtu+1)
	else
		cTemp := alltrim(cTexto)
		cTexto := ""
	endif
	if !empty(cTemp)
		cRet += cInicio + "'" + cTemp + "'"
		cInicio = ","
	endif
end
Return(cRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACTabelaSRX º Autor ³ Edney S. souza     º Data ³ 03/01/02 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Monta um array com uma tabela do SRX                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACTabelaSRX(cTabela)
Local aArray := {}
Local aArea  := GetArea()
SR5->(dbSetOrder(1))
dbSelectArea("SRX")
SRX->(dbSetOrder(1))
SRX->(dbSeek(xFilial("SRX")+cTabela))
While SRX->RX_TIP == cTabela .and. ! SRX->(Eof())
	If SR5->(dbSeek(xFilial("SR5")+"X"+cTabela+"01"))
		aadd(aArray,{})
		While SR5->R5_ARQUIVO == "X"+cTabela .and. ! SR5->(Eof())
			If ! Empty(SR5->R5_POSICAO)
				xCampo := Substr(&(SR5->R5_DEONDE),SR5->R5_DE,SR5->R5_QUANTOS)
				If  SR5->R5_TIPO == "N"
					aadd(aArray[len(aArray)],val(xCampo))
				Else
					aadd(aArray[len(aArray)],xCampo)
				EndIf
			EndIf
			SR5->(dbSkip())
		End
	EndIf
	SRX->(dbSkip())
End
RestArea( aArea )
Return aArray

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACPrefixo º Autor ³ Gustavo Henrique   º Data ³ 03/17/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Retorna os possiveis prefixos para um titulo no SE1        º±±
±±º          ³ gerados a partir do modulo de Gestao Educacional.          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Vetor com os possiveis prefixos:                           º±±
±±º          ³ aPrf[1] - "ADA" - Adaptacao                                º±±
±±º          ³ aPrf[2] - "DEP" - Dependencia                              º±±
±±º          ³ aPrf[3] - "TUT" - Tutoria                                  º±±
±±º          ³ aPrf[4] - "MES" - Mensalidade                              º±±
±±º          ³ aPrf[5] - "MAT" - Matricula                                º±±
±±º          ³ aPrf[6] - "REQ" - Requerimento                             º±±
±±º          ³ aPrf[7] - "NEG" - Negociacao                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACPrefixo()

Static aPrf

If aPrf == NIL
	
	aPrf := { "ADA", "DEP", "TUT", "MES", "MAT", "REQ", "NEG", "DIS" }
	
	If ExistBlock( "AC680PRE" )
		aPrf := ExecBlock( "AC680PRE", .f., .f., aPrf ) // Modifica prefixos
	EndIf
	
EndIf

Return( aPrf )




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AcBloq         ³ Autor ³ Marco Aurelio   ³ Data ³ 04/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o aluno estah bloqueado por ter ultrapassado o ³±±
±±³          ³ numero maximo permitido para DPs e ou não ter cursado      ³±±
±±³          ³ obrigatorias.                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1 := AcBloq(ExpC1, ExpC2, ExpC3, ExpC4, ExpN1, @ExpA1) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Numero do RA                                       ³±±
±±³          ³ ExpC2 : Codigo do Curso Vigente                            ³±±
±±³          ³ ExpC3 : Codigo do Periodo Letivo                           ³±±
±±³          ³ ExpC4 : Codigo da Habilitacao                              ³±±
±±³          ³ ExpN1 : Numero maximo de DPs                               ³±±
±±³          ³ ExpA1 : Array com dados das disciplinas que determinaram o ³±±
±±³          ³         bloqueio do aluno.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 : .t. = Bloqueado                                    ³±±
±±³          ³         .f. = Normal                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Educacional                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AcBloq(cNumRA, cCodCur, cPerLet, cHabili, nDpMax, aDisBloq, cFildes, lRequer )
Local lRet      := .f. // Conteudo de retorno
Local nTotDP    := 0
Local i         := 0
Local nTamJBE   := 0
Local cQuery    := "" // Condicao de filtro para a SQL
Local lCumpriu  := .f.
Local cCurPdr   := ""
Local cVerPdr   := ""
Local aAreaJAH  := JAH->( GetArea() )
Local aAreaJAR  := JAR->( GetArea() )
Local aAreaJBE  := JBE->( GetArea() )
Local cArqTrb   := CriaTrab(,.F.)
Local aTempJBE  := {} // guarda todas as ocorrencias de transferencia dentro da JBE
Local cCurAux   := "" // string com os códigos de cursos concatenados
Local cTipCur	:= "" // Guarda o tipo do curso para diferenciar tratamento de DP para 005-Grade Livre
Local cCurAnt   := ""
Local nX
Local cUltPer	:= ""
Local nDP		:= 0
Local nADA		:= 0
Local lAprovComp := .f. 
Local aDiscRp   := {}
Local ncont                       
Local cFilJAR := Iif(!Empty(cFildes),cFildes, xFilial("JAR"))
Local cFilJC7 := Iif(!Empty(cFildes),cFildes, xFilial("JC7"))
Local cFilJAY := Iif(!Empty(cFildes),cFildes, xFilial("JAY"))
Local cFilJBE := Iif(!Empty(cFildes),cFildes, xFilial("JBE"))
Local cFilJAH := Iif(!Empty(cFildes),cFildes, xFilial("JAH"))
Local cFilJCO := Iif(!Empty(cFildes),cFildes, xFilial("JCO"))

DEFAULT aDisBloq := {}
Default lRequer  := .f.

cNumRa := Padr(cNumra,TamSx3("JA2_NUMRA")[1])

if !lRequer .and. Posicione( "JAR", 1, cFilJAR+cCodCur+cPerLet+cHabili, "JAR_DEPREP" ) <> "1"	// Curso nao usa DP
	Return .F.
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o aluno possui transferência em outro curso³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JBE->( dbsetorder(3) ) // filial + ativo + numra

if JBE->( dbseek(cFilJBE+"3"+cNumRa) )
	
	While JBE->( JBE_FILIAL+JBE_ATIVO+JBE_NUMRA   ) == cFilJBE+"3"+cNumra  .AND. ! JBE->( Eof() )
		AADD(aTempJBE,JBE->JBE_CODCUR )
		JBE->(dbskip())
	End
	
	nTamJBE := len(aTempJBE)
	
	if nTamJBE > 0
		for i := 1 to nTamJBE
			if cCurAnt <> aTempJBE[i]
				cCurAux += "'"+aTempJBE[i]+"',"
			endif
			cCurAnt := aTempJBE[i]
		next i
		
		//retirar a ultima virgula
		cCurAux := Substr(cCurAux,1,len(cCurAux)-1)
	endif
	
endif

JAH->( dbSetOrder(1) )
JAH->( dbSeek(xFilial("JAH")+cCodcur) )
cCurPdr := JAH->JAH_CURSO
cVerPdr := if(lJARVer,Posicione("JAR",1,xFilial("JAR")+cCodCur+cPerlet+cHabili,"JAR_VERSAO"),JAH->JAH_VERSAO)//Quando estiver utilizando o campo JAR_VERSAO considera a versao preenchida na JAR
cTipCur := JAH->JAH_TIPO


cQuery := " SELECT JAY_CODDIS, JC7_PERLET, JC7_TURMA, JAY_CONSDP, '001' JC7_SITDIS, 'A' JC7_SITUAC, JAY_HABILI "
cQuery += "   FROM " + RetSqlName("JAY") + " JAY, "
cQuery += "        " + RetSqlName("JAH") + " JAH, "
cQuery += "        " + RetSqlName("JC7") + " JC7 "
cQuery += "  WHERE JAY_FILIAL = '"+cFilJAY+"' "
cQuery += "    AND JAH_FILIAL = '"+cFilJAH+"' "
cQuery += "    AND JC7_FILIAL = '"+cFilJC7+"' "
cQuery += "    AND JAY_STATUS = '1' "
cQuery += "    AND JAY_CURSO  = '"+cCurPdr+"'"
cQuery += "    AND JAY_VERSAO = '"+cVerPdr+"'"

If cTipCur == "005"
	cQuery += "    AND JC7_PERLET  = '"+cPerLet+"'"
Else
	cQuery += "    AND JC7_PERLET <= '"+cPerLet+"'"
EndIf

cQuery += "    AND JAY_HABILI = '"+cHabili+"'"
cQuery += "    AND JAH_CURSO  = '"+cCurPdr+"'"
cQuery += "    AND JAH_VERSAO = '"+cVerPdr+"'"
cQuery += "    AND JC7_NUMRA  = '"+cNumRa+"' "

if Empty( cCurAux )
	cQuery += "                               AND JC7_CODCUR = '"+cCodCur+"'"
else
	cQuery += "                               AND JC7_CODCUR IN ( '"+cCodCur+"',"+cCurAux+" ) "
endif

cQuery += "    AND JAY_CURSO  = JAH_CURSO "
cQuery += "    AND JAY_VERSAO = JAH_VERSAO "
cQuery += "    AND JC7_CODCUR = JAH_CODIGO "
cQuery += "    AND JC7_DISCIP = JAY_CODDIS "
cQuery += "    AND JAY.D_E_L_E_T_ <> '*' "
cQuery += "    AND JAH.D_E_L_E_T_ <> '*' "
cQuery += "    AND JC7.D_E_L_E_T_ <> '*' "
cQuery += "    AND JC7_SITDIS NOT IN ('002') "
cQuery += "    AND JC7_DPBAIX <> '1' "
cQuery += "    AND JAY_CODDIS not in ( SELECT JCO_DISCIP  "
cQuery += "                              FROM "+RetSqlName("JCO")+" JCO "
cQuery += "                             WHERE JCO_FILIAL = '"+cFilJCO+"' "
cQuery += "                               AND JCO_NUMRA  = '"+cNumRa+"' "
cQuery += "                               AND JCO_CODCUR = '"+cCodcur+"' "
cQuery += "                               AND JCO_DISCIP = JAY_CODDIS "
cQuery += "                               AND JCO.D_E_L_E_T_ <> '*' ) "
cQuery += "    AND JAY_CODDIS not in ( SELECT JC7_DISCIP  "
cQuery += "                              FROM "+RetSqlName("JC7")+" JC7 "
cQuery += "                             WHERE JC7_FILIAL = '"+cFilJC7+"' "
cQuery += "                               AND JC7_NUMRA  = '"+cNumRa+"'"

// verifica se este aluno possui transferencia
if Empty( cCurAux )
	cQuery += "                               AND JC7_CODCUR = '"+cCodCur+"'"
else
	cQuery += "                               AND JC7_CODCUR IN ( '"+cCodCur+"',"+cCurAux+" ) "
endif

cQuery += "                               AND JC7_DISCIP = JAY_CODDIS "
cQuery += "                               AND ( JC7_SITUAC in ('1','2','8') or ( JC7_SITDIS = '010' and JC7_SITUAC = 'A' ) ) "
cQuery += "                               AND JC7.D_E_L_E_T_ <> '*' ) "
cQuery += " UNION "
cQuery += " SELECT JAY_CODDIS, JC7_PERLET, JC7_TURMA, JAY_CONSDP, '002' JC7_SITDIS, '1' JC7_SITUAC, JAY_HABILI "
cQuery += "   FROM " + RetSqlName("JAY") + " JAY, "
cQuery += "        " + RetSqlName("JAH") + " JAH, "
cQuery += "        " + RetSqlName("JC7") + " JC7 "
cQuery += "  WHERE JAY_FILIAL = '"+cFilJAY+"' "
cQuery += "    AND JAH_FILIAL = '"+cFilJAH+"' "
cQuery += "    AND JC7_FILIAL = '"+cFilJC7+"' "
cQuery += "    AND JAY_STATUS = '1' "
cQuery += "    AND JAY_CURSO  = '"+cCurPdr+"'"
cQuery += "    AND JAY_VERSAO = '"+cVerPdr+"'"

If cTipCur == "005"
	cQuery += "    AND JC7_PERLET  = '"+cPerLet+"'"
Else
	cQuery += "    AND JC7_PERLET <= '"+cPerLet+"'"
EndIf

cQuery += "    AND JAY_HABILI = '"+cHabili+"'"
cQuery += "    AND JAH_CURSO  = '"+cCurPdr+"'"
cQuery += "    AND JAH_VERSAO = '"+cVerPdr+"'"
cQuery += "    AND JC7_NUMRA  = '"+cNumRa+"' "

if Empty( cCurAux )
	cQuery += "                               AND JC7_CODCUR = '"+cCodCur+"'"
else
	cQuery += "                               AND JC7_CODCUR IN ( '"+cCodCur+"',"+cCurAux+" ) "
endif

cQuery += "    AND JAY_CURSO  = JAH_CURSO "
cQuery += "    AND JAY_VERSAO = JAH_VERSAO "
cQuery += "    AND JC7_CODCUR = JAH_CODIGO "
cQuery += "    AND JC7_DISCIP = JAY_CODDIS "
cQuery += "    AND JC7_SITUAC in ('3','4','5','A') "
cQuery += "    AND NOT ( JC7_SITDIS = '001' and JC7_SITUAC = 'A' ) "
cQuery += "    AND JC7_DPBAIX <> '1' "
cQuery += "    AND JAY.D_E_L_E_T_ <> '*' "
cQuery += "    AND JAH.D_E_L_E_T_ <> '*' "
cQuery += "    AND JC7.D_E_L_E_T_ <> '*' "
cQuery += "    AND JAY_CODDIS not in ( SELECT JCO_DISCIP  "
cQuery += "                              FROM "+RetSqlName("JCO")+" JCO "
cQuery += "                             WHERE JCO_FILIAL = '"+cFilJCO+"' "
cQuery += "                               AND JCO_NUMRA  = '"+cNumRa+"' "
cQuery += "                               AND JCO_CODCUR = '"+cCodCur+"' "
cQuery += "                               AND JCO_DISCIP = JAY_CODDIS "
cQuery += "                               AND JCO.D_E_L_E_T_ <> '*' ) "
//verifica se aluno nao cursou essa disciplina e está como aprovada
cQuery += "    AND JAY_CODDIS not in ( SELECT JC7_DISCIP  "
cQuery += "                              FROM "+RetSqlName("JC7")+" JC7 "
cQuery += "                             WHERE JC7_FILIAL = '"+cFilJC7+"' "
cQuery += "                               AND JC7_NUMRA  = '"+cNumRa+"'"
// verifica se este aluno possui transferencia
if Empty( cCurAux )
	cQuery += "                               AND JC7_CODCUR = '"+cCodCur+"'"
else
	cQuery += "                               AND JC7_CODCUR IN ( '"+cCodCur+"',"+cCurAux+" ) "
endif
cQuery += "                               AND JC7_DISCIP = JAY_CODDIS "
cQuery += "                               AND JC7_SITUAC in ('2','8')  "
cQuery += "                               AND JC7.D_E_L_E_T_ <> '*' ) "
cQuery += " UNION "
cQuery += " SELECT JAY_CODDIS, JC7_PERLET, JC7_TURMA, JAY_CONSDP, '002' JC7_SITDIS, '1' JC7_SITUAC, JAY_HABILI "
cQuery += "   FROM " + RetSqlName("JAY") + " JAY, "
cQuery += "        " + RetSqlName("JAH") + " JAH, "
cQuery += "        " + RetSqlName("JC7") + " JC7 "
cQuery += "  WHERE JAY_FILIAL = '"+cFilJAY+"' "
cQuery += "    AND JAH_FILIAL = '"+cFilJAH+"' "
cQuery += "    AND JC7_FILIAL = '"+cFilJC7+"' "
cQuery += "    AND JAY_STATUS = '1' "
cQuery += "    AND JAY_CURSO  = '"+cCurPdr+"'"
cQuery += "    AND JAY_VERSAO = '"+cVerPdr+"'"
If cTipCur == "005"
	cQuery += "    AND JC7_PERLET  = '"+cPerLet+"'"
Else
	cQuery += "    AND JC7_PERLET <= '"+cPerLet+"'"
EndIf

cQuery += "    AND JAY_HABILI = '"+cHabili+"'"
cQuery += "    AND JAH_CURSO  = '"+cCurPdr+"'"
cQuery += "    AND JAH_VERSAO = '"+cVerPdr+"'"
cQuery += "    AND JC7_NUMRA  = '"+cNumRa+"' "

if Empty( cCurAux )
	cQuery += "                               AND JC7_CURORI = '"+cCodCur+"'"
else
	cQuery += "                               AND JC7_CURORI IN ( '"+cCodCur+"',"+cCurAux+" ) "
endif

cQuery += "    AND JAY_CURSO  = JAH_CURSO "
cQuery += "    AND JAY_VERSAO = JAH_VERSAO "
cQuery += "    AND JC7_CURORI = JAH_CODIGO "
cQuery += "    AND JC7_DISORI = JAY_CODDIS "
cQuery += "    AND JC7_DISORI <> JC7_DISCIP "
cQuery += "    AND JC7_SITUAC in ('3','4','5','A') "
cQuery += "    AND NOT ( JC7_SITDIS = '001' and JC7_SITUAC = 'A' ) "
cQuery += "    AND JC7_DPBAIX <> '1' "
cQuery += "    AND JAY.D_E_L_E_T_ <> '*' "
cQuery += "    AND JAH.D_E_L_E_T_ <> '*' "
cQuery += "    AND JC7.D_E_L_E_T_ <> '*' "
cQuery += "    AND JAY_CODDIS not in ( SELECT JCO_DISCIP  "
cQuery += "                              FROM "+RetSqlName("JCO")+" JCO "
cQuery += "                             WHERE JCO_FILIAL = '"+cFilJCO+"' "
cQuery += "                               AND JCO_NUMRA  = '"+cNumRa+"' "
cQuery += "                               AND JCO_CODCUR = '"+cCodCur+"' "
cQuery += "                               AND JCO_DISCIP = JAY_CODDIS "
cQuery += "                               AND JCO.D_E_L_E_T_ <> '*' ) "
cQuery += "    AND JAY_CODDIS not in ( SELECT JC7_DISCIP  "
cQuery += "                              FROM "+RetSqlName("JC7")+" JC7 "
cQuery += "                             WHERE JC7_FILIAL = '"+cFilJC7+"' "
cQuery += "                               AND JC7_NUMRA  = '"+cNumRa+"'"

// verifica se este aluno possui transferencia
if Empty( cCurAux )
	cQuery += "                               AND JC7_CODCUR = '"+cCodCur+"'"
else
	cQuery += "                               AND JC7_CODCUR IN ( '"+cCodCur+"',"+cCurAux+" ) "
endif

cQuery += "                               AND JC7_DISCIP = JAY_CODDIS "
cQuery += "                               AND JC7_SITUAC in ('2','8') "
cQuery += "                               AND JC7.D_E_L_E_T_ <> '*' ) "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb, .F., .F. )

While (cArqTrb)->( !eof() )
	lCumpriu := ACEquiv( cNumRA, (cArqTrb)->JAY_CODDIS, .T., .T., .F. )
    //  verifica se disciplina pertence a componente curricular
    lAprovComp := ACVerDPComp(cNumRA, cCodCur, (cArqTrb)->JC7_PERLET, (cArqTrb)->JAY_HABILI,  (cArqTrb)->JAY_CODDIS )
	if !lCumpriu
		nPos := aScan( aDisBloq, {|x| x[1] == cNumRA .and. x[5] == (cArqTrb)->JAY_CODDIS } )
		if nPos == 0
			// se for aprovacao item a item ou não existir componente ou componente reprovado, realizar bloqueio normalmente
			If !lAprovComp
				aAdd( aDisBloq,{ cNumRA, cCodCur, (cArqTrb)->JC7_PERLET, (cArqTrb)->JC7_TURMA, (cArqTrb)->JAY_CODDIS, (cArqTrb)->JC7_SITUAC, (cArqTrb)->JC7_SITDIS, (cArqTrb)->JAY_HABILI } )
				if (cArqTrb)->JAY_CONSDP == "1"
					nTotDP++
				endif            
			EndIf	
		elseif aDisBloq[nPos,7] == "001" .and. aDisBloq[nPos,7] <> (cArqTrb)->JC7_SITDIS
			aDisBloq[nPos,2] := cCodCur
			aDisBloq[nPos,3] := (cArqTrb)->JC7_PERLET
			aDisBloq[nPos,4] := (cArqTrb)->JC7_TURMA
			aDisBloq[nPos,6] := (cArqTrb)->JC7_SITUAC
			aDisBloq[nPos,7] := (cArqTrb)->JC7_SITDIS
			aDisBloq[nPos,8] := (cArqTrb)->JAY_HABILI
		endif

		aDiscRp := ACVerRPComp(cNumRA, cCodCur, (cArqTrb)->JC7_PERLET, (cArqTrb)->JAY_HABILI,  (cArqTrb)->JAY_CODDIS )
		ncont := 1
		While nCont <= Len(aDiscRp)
			nPos := aScan( aDisBloq, {|x| x[1] == cNumRA .and. x[5] == aDiscRp[nCont][1] } )
			if nPos == 0
				aAdd( aDisBloq,{ cNumRA, cCodCur, aDiscRp[nCont][2], aDiscRp[nCont][3], aDiscRp[nCont][1], aDiscRp[nCont][6], aDiscRp[nCont][7], aDiscRp[nCont][5] } )
				if (cArqTrb)->JAY_CONSDP == "1"
					nTotDP++
				endif            
			EndIf	
		    nCont++
		EndDo
		
		
	endif
	(cArqTrb)->( dbSkip() )
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se ultrapassou o limite maximo de disciplinas determinadas para bloqueio permite ³
//³ algum outro possivel tratamento por ponto de entrada.                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nTotDP > nDpMax
	// Retorna .T. quando excedeu
	lRet := .T.
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Se existir disciplinas em dependencia o sistema tratara ³
	³pelo FOR/NEXT. Caso contrario o sistema ira verificar   ³
	³a tabela JC7 procurando as disciplinas que o aluno esta ³
	³cursando para verificar se a Situacao esta como         ³
	³aprovado (2).                                           ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	*/
	cUltPer		:= "00"
	nDP			:= 0  // acumula DP
	nADA		:= 0  // acumula Adaptacao
	aArea 		:= GetArea() 
	aAreaJAR 	:= GetArea()
		
	If Len(aDisBloq) > 0
		nDP		:= 0  // acumula DP
		nADA	:= 0  // acumula Adaptacao
		For nX:= 1 to Len(aDisBloq)
			If aDisBloq[nX,7] == "001"
				nADA++
			Endif
			If aDisBloq[nX,7] == "002"
				nDP++
			Endif
		Next nX
		If nDP > nDpMax
			lRet := .T.
		Else
			lRet := .F.
		ENDIF
		
	ENDIF

	JAR->(DBSETORDER(1))//JAR_FILIAL+JAR_CODCUR+JAR_PERLET
	JAR->(DBSEEK(xFILIAL("JAR")+cCodCur))
	WHILE JAR->(!EOF()) .AND. xFILIAL("JAR")+cCodCur == JAR->JAR_FILIAL+JAR->JAR_CODCUR
	
		cUltPer	:=	JAR->JAR_PERLET //posiciona até o ultimo periodo
		
		JAR->(DBSKIP())                                                                 
	END

	IF cPerlet == cUltPer//Se o periodo do aluno for igual ao ultimo periodo deve bloquar o aluno se existir disciplinas a cursar.
		IF (nADA + nDP) > 0
			lRET := .T.
			if alltrim(FunName()) != "ACAA350"
				MsgAlert(STR0196) //"Aluno bloqueado para formação, pois existem disciplinas a cursar." 
			EndIf
		ENDIF
	ENDIF

	RestArea(aAreajar)
	RestArea(aArea)
	
	// Antes de bloquear, permite que um P.E. interfira na decisão
	if ExistBlock("ACBloqPE")
		lRet := U_ACBloqPE( cNumRA, cCodCur, cPerLet, cHabili, aDisBloq, nDpMax )
	endif
Else
	// Retorna .F. quando nao excedeu
	lRet := .F.
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Se existir disciplinas em dependencia o sistema tratara ³
	³pelo FOR/NEXT. Caso contrario o sistema ira verificar   ³
	³a tabela JC7 procurando as disciplinas que o aluno esta ³
	³cursando para verificar se a Situacao esta como         ³
	³aprovado (2).                                           ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	*/
	cUltPer		:= "00"
	nDP			:= 0  // acumula DP
	nADA		:= 0  // acumula Adaptacao
	aArea 		:= GetArea() 
	aAreaJAR 	:= GetArea()
		
	If Len(aDisBloq) > 0
		nDP		:= 0  // acumula DP
		nADA	:= 0  // acumula Adaptacao
		For nX := 1 to Len(aDisBloq)
			If aDisBloq[nX,7] == "001"
				nADA++
			Endif
			If aDisBloq[nX,7] == "002"
				nDP++
			Endif
		Next nX
		If nDP > nDpMax
			lRet := .T.
		Else
			lRet := .F.
		ENDIF
		
	ENDIF

	JAR->(DBSETORDER(1))//JAR_FILIAL+JAR_CODCUR+JAR_PERLET
	JAR->(DBSEEK(xFILIAL("JAR")+cCodCur))
	WHILE !EOF() .AND. xFILIAL("JAR")+cCodCur == JAR->JAR_FILIAL+JAR->JAR_CODCUR
	
		cUltPer	:=	JAR->JAR_PERLET //posiciona até o ultimo periodo
	
		JAR->(DBSKIP())                                                                 
	END

	IF cPerlet == cUltPer//Se o periodo do aluno for igual ao ultimo periodo deve bloquar o aluno se existir disciplinas a cursar.
		IF	(nADA + nDP) > 0
			lRET := .T.
			MsgAlert(STR0196) //"Aluno bloqueado para formação, pois existem disciplinas a cursar."
		ENDIF
	ENDIF

	RestArea(aAreajar)
	RestArea(aArea)

	// Antes de desbloquear, permite que outro P.E. interfira
	if ExistBlock("ACBloqP2")
		lRet := U_ACBloqP2( cNumRA, cCodCur, cPerLet, cHabili, aDisBloq, nDpMax )
	endif
EndIf

(cArqTrb)->(dbCloseArea()) // fecha area do arquivo de trabalho aberto para a query

dbSelectArea("JA2") // abre o JA2 para garantir que fique uma area aberta

JAH->( RestArea(aAreaJAH) )
JAR->( RestArea(aAreaJAR) )
JBE->( RestArea(aAreaJBE) )

Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACConflit ºAutor  ³Rafael Rodrigues    º Data ³  10/Abr/03  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica conflitos de horarios e datas.                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³cHoraI1 - Hora Inicio da primeira aula                      º±±
±±º          ³cHoraF1 - Hora Final da primeira aula                       º±±
±±º          ³cHoraI2 - Hora Inicio da segunda aula                       º±±
±±º          ³cHoraF2 - Hora Final da segunda aula                        º±±
±±º          ³cDiaSem1- Dia da semana da primeira aula                    º±±
±±º          ³cDiaSem2- Dia da semana da segunda aula                     º±±
±±º          ³dDataI1 - Data inicio da primeira aula                      º±±
±±º          ³dDataF1 - Data final da primeira aula                       º±±
±±º          ³dDataI2 - Data inicio da segunda aula                       º±±
±±º          ³dDataF2 - Data final da segunda aula                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Generico                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACConflit( cHoraI1, cHoraF1, cHoraI2, cHoraF2, cDiaSem1, cDiaSem2, dDataI1, dDataF1, dDataI2, dDataF2, lDiaria, cDisAtu, cDisAnt )

local lReturn 	:= .f.

default lDiaria := .f.
default cDisAtu := ""
default cDisAnt := "" 

if cDiaSem1 <> nil .and. cDiaSem2 <> nil .and. cDiaSem1 <> cDiaSem2
	lReturn := .f.
elseif dDataI1 == nil .or. Empty( dDataI1 )
	lReturn := !( cHoraF1 <= cHoraI2 .or. cHoraI1 >= cHoraF2 )	
endif
                                                                                                                                                                                                                        		
if lDiaria
	if cDisAtu == cDisAnt                                                                                                           
		lReturn := !( (cHoraF1 <= cHoraI2) .or. (cHoraI1 >= cHoraF2) .or. (dDataF1 < dDataI2) .or. (dDataI1 > dDataF2) )
	endif
else       
	lReturn := !( (cHoraF1 <= cHoraI2) .or. (cHoraI1 >= cHoraF2) .or. (dDataF1 < dDataI2) .or. (dDataI1 > dDataF2) )
endif

Return lReturn

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AcFerias       ³ Autor ³ Marco Aurelio   ³ Data ³  04/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Determina se o curso referente a uma disciplina de outra    ³±±
±±³          ³ grade que um aluno esteja matriculado eh um curso especial  ³±±
±±³          ³ de ferias.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1 := AcFerias(ExpC1, ExpC2, ExpC3, ExpC4, ExpC5, ExpC6) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Codigo do curso regular                             ³±±
±±³          ³ ExpC2 : Periodo do curso regular                            ³±±
±±³          ³ ExpC3 : Habilitacao do curso regular                        ³±±
±±³          ³ ExpC4 : Codigo do curso de outra grade                      ³±±
±±³          ³ ExpC5 : Periodo do curso de outra grade                     ³±±
±±³          ³ ExpC6 : Habilitacao do curso de outra grade                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 : .t. = Bloqueado                                     ³±±
±±³          ³         .f. = Normal                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo Academico                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AcFerias(cCodCur,cPerLet,cHabilitacao,cOutCur,cOutPer,cOutHab)
Local lRet     := .f.		// Conteudo de retorno
Local dDataIni1
Local dDataFim1
Local dDataIni2
Local dDataFim2

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nenhum dos parametros podera estar vazio para a validacao. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If 	!Empty(cCodCur) .and. !Empty(cPerLet) .and. !Empty(cOutCur) .and. !Empty(cOutPer)
	
	dDataIni1 := Posicione("JAR",1,xFilial("JAR")+cCodCur+cPerLet+cHabilitacao,"JAR_DATA1")
	dDataFim1 := JAR->JAR_DATA2
	dDataIni2 := Posicione("JAR",1,xFilial("JAR")+cOutCur+cOutPer+cOutHab,"JAR_DATA1")
	dDataFim2 := JAR->JAR_DATA2
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso a data final do curso passado como outro curso, for menor que a data inicial do ³
	//³ curso passado como curso regular, considera-se este outro curso como sendo especial  ³
	//³ de ferias.                                                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lRet := dDataFim1 < dDataIni2 .or. dDataIni1 > dDataFim2
EndIf

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AcJubila       ³ Autor ³ Marcos Cesar    ³ Data ³  17/04/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Determina se o aluno jubilou no curso.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := AcJubila(ExpC1, ExpC2, ExpD1)                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Numero do RA                                        ³±±
±±³          ³ ExpC2 : Codigo do curso vigente                             ³±±
±±³          ³ ExpD1 : Data de comparacao para verificar se jubilou.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 : .T. (Jubilado) ou .F.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Educacional                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AcJubila(cNumRA, cCurso, dDataComp)

Local aAreaAnt   := GetArea()
Local aAreaJA2   := { JA2->(IndexOrd()), JA2->(Recno()) }
Local aAreaJAH   := { JAH->(IndexOrd()), JAH->(Recno()) }
Local aAreaJBE   := { JBE->(IndexOrd()), JBE->(Recno()) }
Local cTrancado  := "4"
Local dDataTranc := Ctod("  /  /  ")
Local dDtJubila  := Ctod("  /  /  ")
Local dInicioJAR := Ctod("  /  /  ")
Local dFimJAR    := Ctod("  /  /  ")
Local lRet       := .F.
Local nTmpJubila := 0
Local nDiasTranc := 0
Local nDiferenca := 0
Local dInicioJA2
Local cQuery
Local cArqTrb

JA2->( dbSetOrder(1) )
JA2->( dbSeek( xFilial("JA2")+cNumRA ) )
if Empty( JA2->JA2_TEMPOJ )
	cQuery := "select Min( JAR_DATA1 ) as JAR_DATA1 "
	cQuery += "  from "
	cQuery += RetSQLName("JAR") + " JAR, "
	cQuery += RetSQLName("JBE") + " JBE "
	cQuery += " where JAR_FILIAL = '"+xFilial("JAR")+"' "
	cQuery += "   and JBE_FILIAL = '"+xFilial("JBE")+"' "
	cQuery += "   and JBE_NUMRA  = '"+cNumRA+"' "
	cQuery += "   and JBE_CODCUR = JAR_CODCUR "
	cQuery += "   and JBE_PERLET = JAR_PERLET "
	cQuery += "   and JBE_HABILI = JAR_HABILI "
	cQuery += "   and JBE.D_E_L_E_T_ <> '*' "
	cQuery += "   and JAR.D_E_L_E_T_ <> '*' "
	
	cQuery	:= ChangeQuery( cQuery )
	cArqTrb	:= CriaTrab(,.F.)
	dbUseArea( .T., "TopConnect", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
	TCSetField( cArqTrb, "JAR_DATA1", "D" )
	
	JA2->( RecLock("JA2", .F.) )
	JA2->JA2_TEMPOJ := ( cArqTrb )->JAR_DATA1
	JA2->( msUnlock() )
	
	( cArqTrb )->( dbCloseArea() )
endif
dInicioJA2 := JA2->JA2_TEMPOJ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Le o Arquivo JBE para considerar os periodos trancados.        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JBE->(dbSetOrder(1))
JBE->(dbSeek(xFilial("JBE") + cNumRA + cCurso))

While JBE->JBE_FILIAL == xFilial("JBE") .And.;
	JBE->JBE_NUMRA  == cNumRA         .And.;
	JBE->JBE_CODCUR == cCurso         .And. JBE->(!Eof())
	
	If JBE->JBE_ATIVO == cTrancado
		dDataTranc := JBE->JBE_DTMATR
		
	ElseIf JBE->JBE_ATIVO <> cTrancado .And. !Empty(dDataTranc)
		nDiferenca := JBE->JBE_DTMATR - dDataTranc
		nDiasTranc += Iif(nDiferenca < 0, 0, nDiferenca)
		dDataTranc := Ctod("  /  /  ")
	EndIf
	
	JBE->(dbSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o periodo trancado ultrapassa o maximo.            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (nDiasTranc / 365) > GetMv("MV_ACTRANC")
	nDiasTranc := GetMv("MV_ACTRANC") * 365
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtem a data inicial e final do curso.                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JAR->(dbSetOrder(1))
JAR->(dbSeek(xFilial("JAR") + cCurso))

While JAR->JAR_FILIAL == xFilial("JAR") .And.;
	JAR->JAR_CODCUR == cCurso         .And. JAR->(!Eof())
	dInicioJAR := Iif(JAR->JAR_PERLET == StrZero(1, TamSX3("JAR_PERLET")[1]), JAR->JAR_DATA1, dInicioJAR)
	dFimJAR    := Iif(JAR->JAR_DATA2 > dFimJAR, JAR->JAR_DATA2, dFimJAR)
	
	JAR->(dbSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtem o numero de dias entre a data inicial e final do curso,  ³
//³ somando o tempo de jubilamento.                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTmpJubila := dFimJAR - dInicioJAR
nTmpJubila += Posicione("JAH",1,xFilial("JAH") + cCurso,"JAH_TEMPOJ") * 365

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula a data de jubilamento do aluno.                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dDtJubila := dInicioJA2 + nTmpJubila + nDiasTranc

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Usando a data de comparacao, verifica se o aluno esta jubilado.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lRet := Iif( !Empty(dInicioJA2), Iif(dDtJubila <= dDataComp, .T., .F.), .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna o ponteiro dos arquivos.                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JA2->(dbSetOrder(aAreaJA2[1]))
JA2->(dbGoTo(aAreaJA2[2]))

JAH->(dbSetOrder(aAreaJAH[1]))
JAH->(dbGoTo(aAreaJAH[2]))

JBE->(dbSetOrder(aAreaJBE[1]))
JBE->(dbGoTo(aAreaJBE[2]))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna a area anterior.                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aAreaAnt)

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACScriptPs  ³ Autor ³ Edney Souza        ³ Data ³ 29/04/03   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Busca a posicao de um dado gravado no script do Requerimento ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Codigo do Requerimento                               ³±±
±±³          ³ ExpC2 : Identificacao do dado                                ³±±
±±³          ³ ExpC3 : Campo a ser analisado                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAC                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACScriptPs( cNumReq, cConteudo, cCampo )

Local nRet := 0

JBH->( dbSetOrder( 1 ) )
If JBH->( dbSeek( xFilial( "JBH" ) + cNumReq ) )
	
	JC3->( dbSetOrder( 1 ) )
	JC3->( dbSeek( xFilial( "JC3" )  + JBH->JBH_TIPO + JBH->JBH_VERSAO ) )
	While xFilial( "JC3" )  + JBH->JBH_TIPO + JBH->JBH_VERSAO == JC3->(JC3_FILIAL+JC3_COD+JC3_VERSAO) .and. ! JC3->(EOF())
		If JC3->(FieldGet(FieldPos(cCampo))) == cConteudo
			nRet := Val(JC3->JC3_SEQ)
			Exit
		EndIf
		JC3->(dbSkip())
	EndDo
	
EndIf

Return( nRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AcVerHab       ³ Autor ³ Marcos Cesar    ³ Data ³  01/05/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o proximo periodo letivo possui Habilitacao.    ³±±
±±³          ³ Caso tenha, verifica se o aluno ja optou.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1 := AcVerHab(ExpC1, ExpC2, ExpC3, ExpC4, ExpC5)        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Numero do RA                                        ³±±
±±³          ³ ExpC2 : Codigo do Curso Vigente                             ³±±
±±³          ³ ExpC3 : Periodo Letivo atual                                ³±±
±±³          ³ ExpC4 : Codigo da Habilitacao                               ³±±
±±³          ³ ExpC5 : Proximo Periodo Letivo                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA1 : [1] .T. (Liberado para matricula ou pre-matricula)  ³±±
±±³          ³         [2] Codigo da Habilitacao                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Educacional                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AcVerHab(cNumRA, cCurso, cPerLet, cHabilitacao, cProxPerLet)

Local aAreaAnt  := GetArea()
Local aAreaJAH  := { JAH->(IndexOrd()), JAH->(Recno()) }
Local aAreaJAR  := { JAR->(IndexOrd()), JAR->(Recno()) }
Local aRetorno  := {}
Local cReqHab   := GetMv("MV_ACRQHAB")
Local cHabObrig := Posicione("JAH",1,xFilial("JAH") + cCurso,"JAH_HABOBR")
Local lHabAtual := .F.
Local lHabProx  := .F.
Local lRet      := .F.
Local lFormar   := .F.

Default cProxPerLet := TamSX3("JAR_PERLET")[1]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Le o Arquivo JAR para verificar se existe habilitacao no periodo  ³
//³ letivo atual.                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JAR->(dbSetOrder(1))
JAR->(dbSeek(xFilial("JAR") + cCurso + cPerLet))

While JAR->JAR_FILIAL == xFilial("JAR") .And.;
	JAR->JAR_CODCUR == cCurso         .And.;
	JAR->JAR_PERLET == cPerLet        .And. JAR->(!Eof())
	lHabAtual := Iif(Empty(JAR->JAR_HABILI), lHabAtual, .T.)
	
	JAR->(dbSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Le o Arquivo JAR para verificar se existe habilitacao no proximo  ³
//³ periodo letivo.                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(cProxPerLet)
	lHabProx := .T.
Else
	JAR->(dbSetOrder(1))
	JAR->(dbSeek(xFilial("JAR") + cCurso + cProxPerLet))
	
	While JAR->JAR_FILIAL == xFilial("JAR") .And.;
		JAR->JAR_CODCUR == cCurso         .And.;
		JAR->JAR_PERLET == cProxPerLet    .And. JAR->(!Eof())
		lHabProx := Iif(Empty(JAR->JAR_HABILI), lHabProx, .T.)
		JAR->(dbSkip())
	EndDo
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a variavel de retorno.                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lRet := Iif(lHabAtual .Or. (!lHabAtual .And. !lHabProx), .T., .F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o aluno optou por uma Habilitacao.                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lRet .And. lHabProx .And. Empty(cHabilitacao)
	cNumRA := PadR( cNumRA, TamSX3("JBH_CODIDE")[1] )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa os Requerimentos.                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JBH->(dbSetOrder(5))  // JBH_CODIDE + JBH_TIPSOL
	JBH->(dbSeek(xFilial("JBH") + cNumRA + "2"))
	
	While JBH->( !eof() .and. JBH_FILIAL+JBH_CODIDE+JBH_TIPSOL == xFilial("JBH")+cNumRA+"2" )
		If JBH->JBH_TIPO == cReqHab .And. JBH->JBH_STATUS == "1"
			cHabilitacao := AcScriptReq(JBH->JBH_NUM)[1]
			lRet         := .T.
			lFormar      := Empty(cHabilitacao) .And. cHabObrig <> "1"
		EndIf
		
		JBH->(dbSkip())
	End
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de Entrada criado por Icaro Queiroz em 18/Julho/2006        ³
//³ Retorna a habilitação do próximo período letivo, pode ser usado   ³
//³ quando cada período letivo tiver habilitações diferentes.         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
cHabilitacao := Iif(ExistBlock("Ac480Hab"), ExecBlock("Ac480Hab", .F., .F.,{JAR->JAR_CODCUR, cPerlet, cProxPerLet, cNumRa}), cHabilitacao)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o array de retorno.                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRetorno := { lRet, cHabilitacao, lFormar }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna o ponteiro do arquivo.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JAH->(dbSetOrder(aAreaJAH[1]))
JAH->(dbGoto(aAreaJAH[2]))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna o ponteiro do arquivo.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JAR->(dbSetOrder(aAreaJAR[1]))
JAR->(dbGoto(aAreaJAR[2]))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna a area anterior.                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aAreaAnt)

Return aRetorno

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AcTrazHab      ³ Autor ³ Marcos Cesar    ³ Data ³  01/05/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna a Habilitacao do Periodo Letivo anterior.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpC1 := AcTrazHab(ExpC2, ExpC3, ExpC4)                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC2 : Codigo do Curso Vigente                             ³±±
±±³          ³ ExpC3 : Periodo Letivo anterior                             ³±±
±±³          ³ ExpC4 : Codigo da Habilitacao do periodo letivo atual       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpC1 : Codigo da Habilitacao do periodo letivo anterior    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Educacional                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AcTrazHab(cCurso, cPerLetAnt, cHabiliAtu, cNumra, cOpcao)

Local aAreaAnt   := GetArea()
Local aAreaJAR   := { JAR->(IndexOrd()), JAR->(Recno()) }
Local cHabiliAnt := Space( TamSX3("JAR_HABILI")[1] )

Default cNumra := ""
Default cOpcao := ""

if cOpcao == "1" //Pesquisa a habilitacao anterior do aluno
	JBE->( dbSetOrder(3) ) //JBE_FILIAL+JBE_ATIVO+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA
	JBE->( dbSeek( xFilial("JBE")+"2"+cNumra+cCurso+cPerLetAnt ) )
	cHabiliAnt := JBE->JBE_HABILI
else

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa o Arquivo JAR p/ obter a habilitacao do periodo letivo   ³
	//³ anterior do curso.                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JAR->(dbSetOrder(1))
	If JAR->(!dbSeek(xFilial("JAR") + cCurso + cPerLetAnt + cHabiliAtu))
		JAR->(dbSeek(xFilial("JAR") + cCurso + cPerLetAnt))
	EndIf
	
	cHabiliAnt := Iif(JAR->(Found()), JAR->JAR_HABILI, cHabiliAnt)

endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna o ponteiro do arquivo.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JAR->(dbSetOrder(aAreaJAR[1]))
JAR->(dbGoto(aAreaJAR[2]))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna a area anterior.                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aAreaAnt)

Return cHabiliAnt
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AcDesbloq   ³ Autor ³ Edney Souza        ³ Data ³ 29/04/03   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Busca a posicao de um dado gravado no script do Requerimento ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Numero do RA do aluno                                ³±±
±±³          ³ ExpC2 : Codigo do curso                                      ³±±
±±³          ³ ExpC3 : Periodo letivo                                       ³±±
±±³          ³ ExpC4 : Turma                                                ³±±
±±³          ³ ExpC5 : Tipo a ser gravado no campo JBE_TIPO                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAC                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AcDesbloq(cNumRa,cCurso,cPerLet,cHabilitacao,cTurma,cTipo,ltes, cFildes, lTransFil)

Local lChange   	:= .T.
Local nRegJC7 		:= 0
Local aRegJC7 		:= {}
Local cDiscip   	:= ""
Local nInd          := 0
Local dDataI1, dDataF1, dDataI2, dDataF2
Local cHoraI1, cHoraF1, cHoraI2, cHoraF2
Local cCurso1, cCurso2, cDiscip1, cDiscip2
Local cDiaSem		:= ""
Local cCurDis, cPerDis
Local cFilJC7 := Iif(!Empty(cFildes),cFildes, xFilial("JC7"))
Local cFilJBL := Iif(!Empty(cFildes),cFildes, xFilial("JBL"))
Local cFilJAR := Iif(!Empty(cFildes),cFildes, xFilial("JAR"))

Default cTipo := "1"
Default lTransFil := .F.
              
If !lTransFil
	JBE->(RecLock("JBE",.F.))
	JBE->JBE_TIPO := cTipo // 1=Regular;2=Dependencia;3=Regular-Acao Judicial
	JBE->(MsUnlock())
EndIf

JC7->(dbSetOrder(1)) // JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_TURMA+JC7_DISCIP+JC7_CODLOC+JC7_CODPRE+JC7_ANDAR+JC7_CODSAL+JC7_DIASEM+JC7_HORA1
JC7->(dbSeek(cFilJC7 + cNumRa + cCurso + cPerLet + cHabilitacao + cTurma ))
While cFilJC7 + cNumRa + cCurso + cPerLet + cHabilitacao + cTurma == JC7->(JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA) .And. ! JC7->(Eof())
	cDiscip := JC7->JC7_DISCIP
	cCurDis := if( !Empty( JC7->JC7_OUTCUR ), JC7->JC7_OUTCUR, JC7->JC7_CODCUR )
	cPerDis := if( !Empty( JC7->JC7_OUTPER ), JC7->JC7_OUTPER, JC7->JC7_PERLET )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existe conflito de horarios nas disciplinas A Cursar,  ³
	//³regularmente matriculadas que não possuem pre-requisitos pendentes.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If JC7->JC7_SITUAC == "A" .and. JC7->JC7_SITDIS == "010" .and. Empty(A350PreReq(cNumRa, cCurso, cCurDis, cPerDis, cHabilitacao, cDiscip))
		
		cHoraI1 := JC7->JC7_HORA1
		cHoraF1 := JC7->JC7_HORA2
		cDiaSem := JC7->JC7_DIASEM
		
		If Empty(JC7->JC7_OUTCUR)
			JBL->(dbSetOrder(1)) // JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_TURMA+JBL_CODDIS+JBL_MATPRF
			JBL->(dbSeek(cFilJBL+JC7->JC7_CODCUR+JC7->JC7_PERLET+JC7->JC7_HABILI+JC7->JC7_TURMA+JC7->JC7_DISCIP))
			
			JAR->(dbSetOrder(1)) // JAR_FILIAL+JAR_CODCUR+JAR_PERLET
			JAR->(dbSeek(cFilJAR+JC7->JC7_CODCUR+JC7->JC7_PERLET+JC7->JC7_HABILI))
			cCurso1 := JC7->JC7_CODCUR
		Else
			JBL->(dbSetOrder(1)) // JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_TURMA+JBL_CODDIS+JBL_MATPRF
			JBL->(dbSeek(cFilJBL+JC7->JC7_OUTCUR+JC7->JC7_OUTPER+JC7->JC7_OUTHAB+JC7->JC7_OUTTUR+JC7->JC7_DISCIP))
			
			JAR->(dbSetOrder(1)) // JAR_FILIAL+JAR_CODCUR+JAR_PERLET
			JAR->(dbSeek(cFilJAR+JC7->JC7_OUTCUR+JC7->JC7_OUTPER+JC7->JC7_OUTHAB))
			cCurso1 := JC7->JC7_OUTCUR
		EndIF
		cDiscip1 := JC7->JC7_DISCIP
		
		dDataI1 := If(Empty(JBL->JBL_DATA1),JAR->JAR_DATA1,JBL->JBL_DATA1)
		dDataF1 := If(Empty(JBL->JBL_DATA2),JAR->JAR_DATA2,JBL->JBL_DATA2)
		
		nRegJc7 := JC7->(Recno())
		aadd(aRegJC7,JC7->(Recno()))
		JC7->(dbSetOrder(12)) // JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_TURMA+JC7_DIASEM+JC7_HORA1+JC7_HORA2+JC7_CODLOC+JC7_CODPRE+JC7_ANDAR+JC7_CODSAL
		JC7->(dbSeek(cFilJC7 + cNumRa + cCurso + cPerLet + cHabilitacao + cTurma + cDiaSem ))
		While cFilJC7 + cNumRa + cCurso + cPerLet + cHabilitacao + cTurma + cDiaSem == JC7->(JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7->JC7_DIASEM) .And. ! JC7->(Eof()) .and. lChange
			If ! nRegJC7 == JC7->(Recno()) .and. ! JC7->JC7_SITUAC $ "789A" .and. JC7->JC7_SITDIS $ "001/002/010"
				
				cHoraI2 := JC7->JC7_HORA1
				cHoraF2 := JC7->JC7_HORA2
				
				If Empty(JC7->JC7_OUTCUR)
					JBL->(dbSetOrder(1)) // JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_TURMA+JBL_CODDIS+JBL_MATPRF
					JBL->(dbSeek(cFilJBL+JC7->JC7_CODCUR+JC7->JC7_PERLET+JC7->JC7_HABILI+JC7->JC7_TURMA+JC7->JC7_DISCIP))
					
					JAR->(dbSetOrder(1)) // JAR_FILIAL+JAR_CODCUR+JAR_PERLET
					JAR->(dbSeek(cFilJAR+JC7->JC7_CODCUR+JC7->JC7_PERLET+JC7->JC7_HABILI))
					cCurso2 := JC7->JC7_CODCUR
				Else
					JBL->(dbSetOrder(1)) // JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_TURMA+JBL_CODDIS+JBL_MATPRF
					JBL->(dbSeek(cFilJBL+JC7->JC7_OUTCUR+JC7->JC7_OUTPER+JC7->JC7_OUTHAB+JC7->JC7_OUTTUR+JC7->JC7_DISCIP))
					
					JAR->(dbSetOrder(1)) // JAR_FILIAL+JAR_CODCUR+JAR_PERLET
					JAR->(dbSeek(cFilJAR+JC7->JC7_OUTCUR+JC7->JC7_OUTPER+JC7->JC7_OUTHAB))
					cCurso2 := JC7->JC7_OUTCUR
				EndIF
				cDiscip2 := JC7->JC7_DISCIP
				
				dDataI2 := If(Empty(JBL->JBL_DATA1),JAR->JAR_DATA1,JBL->JBL_DATA1)
				dDataF2 := If(Empty(JBL->JBL_DATA2),JAR->JAR_DATA2,JBL->JBL_DATA2)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se existe conflito de horário e se um dos cursos ou uma das disciplinas comparadas nao é presencial³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ACConflit( cHoraI1, cHoraF1, cHoraI2, cHoraF2, , , dDataI1, dDataF1, dDataI2, dDataF2 ) .and.;
					! AC060NPres( cCurso1, cCurso2, cDiscip1, cDiscip2 )
					lChange := .F.
					Exit
				EndIf
			EndIf
			JC7->(dbSkip())
		EndDo
		JC7->(dbSetOrder(1)) // JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_TURMA+JC7_DISCIP+JC7_CODLOC+JC7_CODPRE+JC7_ANDAR+JC7_CODSAL+JC7_DIASEM+JC7_HORA1
		JC7->(DbGoto(nRegJc7))
	EndIf
	If ! lChange
		While cFilJC7 + cNumRa + cCurso + cPerLet + cHabilitacao + cTurma + cDiscip == JC7->(JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP) .And. ! JC7->(Eof())
			JC7->(dbSkip())
		EndDo
		lChange := .T.
		aRegJC7 := {}
	Else
		JC7->(dbSkip())
		If ! cDiscip == JC7->JC7_DISCIP .and. ! Empty(aRegJC7)
			nRegJc7 := JC7->(Recno())
			For nInd := 1 To Len(aRegJC7)
				JC7->(DbGoto(aRegJc7[nInd]))
				JC7->(RecLock("JC7",.F.))
				JC7->JC7_SITUAC := "1"
				JC7->(MsUnlock())
			Next nInd
			JC7->(DbGoto(nRegJc7))
		EndIf
	EndIf
EndDo
If Select("JBE") == 0 
 DbselectArea("JBE")
EndIf

cQuery := " Select JC7_DISCIP, JBQ_TIPO "
cQuery += "FROM " + RetSQLName("JBQ")+ " JBQ, " +  RetSQLName("JC7") + " JC7 "
cQuery += "WHERE  JC7_CODCUR = JBQ_CODCUR "
cQuery += "  AND JC7_PERLET = JBQ_PERLET  "
cQuery += "  AND JC7_HABILI = JBQ_HABILI  "
cQuery += "  AND JC7_CODCUR = '" + cCurso  + "'"
cQuery += "  AND JC7_PERLET = '"+cPerLet + "'"
cQuery += "  AND JC7_HABILI = '"+cHabilitacao + "'"
cQuery += "  AND JC7_TURMA = '" +cTurma + "'" 

If JC7->(FieldPos("JC7_SEQ")) > 0 
	cQuery += "  AND JC7_SEQ  = '"+ Posicione("JBE", 1, xfilial("JBE")+ cNumRa + cCurso + cPerLet + cHabilitacao +cTurma, "JBE_SEQ") + "'"
EndIf

cQuery += "  AND JC7.D_E_L_E_T_ <> '*'" 
cQuery += "  AND JBQ.D_E_L_E_T_ <> '*' "        
cQuery += "GROUP BY JC7_DISCIP, JBQ_TIPO" 

dbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), "cArq1", .F., .F. )   
  While cArq1->(!Eof())
	AcaCalcMedia(cCurso, cPerLet, cHabilitacao, cTurma, cArq1->JC7_DISCIP, {{JBE->JBE_NUMRA, "",""}}, cArq1->JBQ_TIPO ,, 3)
	cArq1->(dbskip()) 
  End	
 cArq1->(Dbclosearea()) 

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACVerBol º Autor ³ Gustavo Henrique   º Data ³  09/05/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Apaga ou Gera os titulos para o aluno no curso e periodo   º±±
±±º          ³ letivo informados.                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPC1 - Numero do RA do aluno.                             º±±
±±º          ³ EXPC2 - Curso de origem                                    º±±
±±º          ³ EXPC3 - Periodo letivo de origem                           º±±
±±º          ³ EXPC4 - Curso de destino                                   º±±
±±º          ³ EXPC5 - Periodo letivo de destino                          º±±
±±º          ³ EXPC6 - Turma de destino                                   º±±
±±º          ³ EXPL7 - Indica se deve gerar titulo                        º±±
±±º          ³ EXPL8 - Habilitacao de origem                              º±±
±±º          ³ EXPL9 - Habilitacao de destino                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Requerimentos                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACVerBol( cSolic, cCurOri, cPerOri, cCurDes, cPerDes, cTurDes, lGera, cHabOri, cHabDes, lGrade )
Local aAreaJBE  := JBE->( GetArea() )
Local aAreaJC7  := JC7->( GetArea() )
Local aAreaJA2  := JA2->( GetArea() )
Local cOutPref  := ""
Local lAcBolFun := ExistBlock("AcBolFun")
Local lTPParc   := JAH->( FieldPos("JAH_TPPARC") ) > 0 //Verifica a existencia do campo na base - [FORMAS DE PAGAMENTO]
Local lExcBol	:= .T. //Valor para ponto de entrada - realmente excluir ou nao
Local cNrDoc	:= ""
Local cPrefixo  := ""
Local nParcela  := 0

Default lGera	:= .T.
Default cTurDes	:= ""
Default lGrade	:= .F.

if aPrefixo	== nil
	aPrefixo := ACPrefixo()
endif

if ! lGera
	
	SE1->( dbSetOrder(18) ) // Ordem: RA + Vencimento + Prefixo
	SE1->( dbSeek( xFilial("SE1") + cSolic ) )
	
	while SE1->( ! eof() .And. E1_FILIAL + E1_NUMRA == xFilial("SE1") + cSolic )
		If ExistBlock("AcBolExc")
			lExcBol := ExecBlock( "AcBolExc", .f., .f., lExcBol )
		Endif
		If  Substr( SE1->E1_NRDOC, 1, TamSX3("JBE_CODCUR")[1] + TamSX3("JBE_PERLET")[1] ) = AllTrim( cCurOri + cPerOri ) .And. ( lGrade .or. AllTrim( cCurOri + cPerOri ) # AllTrim( cCurDes + cPerDes ) )
			if val(SE1->E1_PARCELA) == 0
				if GetMV("MV_1DUP") == "1"
					nParcela := ASC(SE1->E1_PARCELA)-55
				Else
					nParcela := ASC(SE1->E1_PARCELA)-64
				EndIf
			Else
				nParcela := val(SE1->E1_PARCELA)
			EndIf
			
			cNrDoc   := SE1->( E1_NUMRA + Alltrim( cCurDes + cPerDes + Subs( E1_NRDOC, TamSX3("JBE_CODCUR")[1] + TamSX3("JBE_PERLET")[1] + 1 ) ) )
			cPrefixo := SE1->E1_PREFIXO
				
			If SE1->E1_VENCREA > dDataBase .And. ! Empty( SE1->E1_SALDO ) .and. ACCanExBol() .and. Empty(SE1->E1_PORTADO) .and. lExcBol
				
				//Verifica se o Parcelamento do curso estah configurado como "2=Forma Pagto" [FORMAS DE PAGAMENTO]
				//Se o Curso de Origem estiver configurado como "Forma de Pagto." e o titulo sera excluido da SE1, entao
				//limpa os campos (JIF_PRFTIT, JIF_NUMTIT, JIF_PARTIT, JIF_TIPTIT) para que seja possivel gerar o titulo novamente
				//pela rotina de geracao de titulos de "Formas de Pagamento"
				if lTPParc .and. Posicione("JAH", 1, xFilial("JAH")+cCurOri, "JAH_TPPARC") == "2"
					dbSelectArea("JIF")
					JIF->( dbSetOrder(2) ) //Ordem: JIF_FILIAL+JIF_PRFTIT+JIF_NUMTIT+JIF_PARTIT+JIF_TIPTIT
					JIF->( dbSeek(xFilial("JIF")+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO) )
					RecLock("JIF", .F.)
					JIF->JIF_PRFTIT := ""
					JIF->JIF_NUMTIT := ""
					JIF->JIF_PARTIT := ""
					JIF->JIF_TIPTIT := ""
					JIF->(MsUnLock())
				Endif
				
				RecLock("SE1", .F.)
				SE1->( dbDelete() )
				SE1->( msUnLock() )
				
				//-- Ponto de Entrada para verificar prefixo especifico de matricula
				//-- Fabiana Leal Pereira - 19/07/06
				If ExistBlock("ACXFUPRE")
					cOutPref := ExecBlock("ACXFUPRE")
				EndIf
		
				If cPrefixo $ aPrefixo[__MAT]+"/"+aPrefixo[__MES]+IIf(!Empty(cOutPref), "/"+cOutPref, "")
					if nParcela > 0 .and. nParcela <= len(JBE->JBE_BOLETO)
						JBE->(dbSetOrder(3))
						If JBE->(dbSeek(xFilial("JBE")+"1"+cNrDoc))
							JBE->(RecLock("JBE",.F.))
							JBE->JBE_BOLETO := Substr(JBE->JBE_BOLETO,1,nParcela-1)+" "+Substr(JBE->JBE_BOLETO,nParcela+1)
							JBE->(MsUnLock())
						EndIf
					EndIf
				ElseIf cPrefixo $ aPrefixo[__ADA]+"/"+aPrefixo[__TUT]+"/"+aPrefixo[__DEP]
					If nParcela > 0 .and. nParcela <= len(JC7->JC7_BOLETO)
						JC7->(dbSetOrder(1))
						IF JC7->(dbSeek(xFilial("JC7")+cNrDoc))
							While ! JC7->(Eof()) .and. JC7->(JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7->JC7_DISCIP) == xFilial("JC7")+cNrDoc
								If  (cPrefixo == aPrefixo[__ADA] .and. ! JC7->JC7_SITDIS == "001") .or.;
									(cPrefixo == aPrefixo[__DEP] .and. ! JC7->JC7_SITDIS == "002") .or.;
									(cPrefixo == aPrefixo[__TUT] .and. ! JC7->JC7_SITDIS == "006")
									JC7->(dbSkip())
									Loop
								EndIf
								JC7->(RecLock("JC7",.F.))
								JC7->JC7_BOLETO := Substr(JC7->JC7_BOLETO,1,nParcela-1)+" "+Substr(JC7->JC7_BOLETO,nParcela+1)
								JC7->(MsUnLock())
								JC7->(dbSkip())
							EndDo
						EndIf
					EndIf
				EndIf
			Else
				if ! Empty( cCurDes ) .and. ! Empty( cPerDes )
					RecLock( "SE1", .F. )
					SE1->E1_NRDOC := cCurDes + cPerDes
					SE1->( MsUnlock() )
				endif
				If cPrefixo $ aPrefixo[__MAT]+"/"+aPrefixo[__MES]+IIf(!Empty(cOutPref), "/"+cOutPref, "")
					if nParcela > 0 .and. nParcela <= len(JBE->JBE_BOLETO)
						JBE->(dbSetOrder(3))
						If JBE->(dbSeek(xFilial("JBE")+"1"+cNrDoc))
							JBE->(RecLock("JBE",.F.))
							JBE->JBE_BOLETO := Substr(JBE->JBE_BOLETO,1,nParcela-1)+"X"+Substr(JBE->JBE_BOLETO,nParcela+1)
							JBE->(MsUnLock())
						EndIf
					EndIf
				ElseIf cPrefixo $ aPrefixo[__ADA]+"/"+aPrefixo[__TUT]+"/"+aPrefixo[__DEP]
					If nParcela > 0 .and. nParcela <= len(JC7->JC7_BOLETO)
						JC7->(dbSetOrder(1))
						IF JC7->(dbSeek(xFilial("JC7")+cNrDoc))
							While ! JC7->(Eof()) .and. JC7->(JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7->JC7_DISCIP) == xFilial("JC7")+cNrDoc
								If  (cPrefixo == aPrefixo[__ADA] .and. ! JC7->JC7_SITDIS == "001") .or.;
									(cPrefixo == aPrefixo[__DEP] .and. ! JC7->JC7_SITDIS == "002") .or.;
									(cPrefixo == aPrefixo[__TUT] .and. ! JC7->JC7_SITDIS == "006")
									JC7->(dbSkip())
									Loop
								EndIf
								JC7->(RecLock("JC7",.F.))
								JC7->JC7_BOLETO := Substr(JC7->JC7_BOLETO,1,nParcela-1)+"X"+Substr(JC7->JC7_BOLETO,nParcela+1)
								JC7->(MsUnLock())
								JC7->(dbSkip())
							EndDo
						EndIf
					EndIf
				EndIf
			EndIf 
		EndIf
		SE1->( dbSkip() )
	enddo
	
	//Verifica se o Parcelamento do curso estah configurado como "2=Forma Pagto" [FORMAS DE PAGAMENTO]
	//Se o Curso de Origem estiver configurado como "Forma de Pagto.", entao altera o codigo do curso
	//para todos os planos associados ao aluno, da mesma forma como eh feito para o E1_NRDOC
	if !Empty(cCurDes) .and. !Empty(cPerDes) .and. lTPParc .and. Posicione("JAH", 1, xFilial("JAH")+cCurOri, "JAH_TPPARC") == "2"
        If cCurOri+cPerOri+cHabOri <> cCurDes+cPerDes+cHabDes
			Ac830Plan(cSolic, cCurOri, cCurDes, cPerOri, cPerDes, cHabOri, cHabDes)
		EndIf
	endif

	If lAcBolFun
		ExecBlock( "AcBolFun", .F., .F., { cSolic, cCurOri, cPerOri, cHabOri, cCurDes, cPerDes, cHabDes, cTurDes } )
	Endif
else
	JA2->( dbSetOrder( 1 ) )
	JA2->( dbSeek( xFilial( "JA2" ) + cSolic ) ) 

	If (lTPParc .and. Posicione("JAH", 1, xFilial("JAH")+cCurDes, "JAH_TPPARC") <> "2")	
		// Se aluno era de plano de pagamento e está sendo transferido para curso com calendario financeiro
		//Verifica se existe o titulo de matricula pago gerado pelo plano de pagamento
		SE1->( dbSetOrder(18) ) // Ordem: RA + Vencimento + Prefixo
		SE1->( dbSeek( xFilial("SE1") + cSolic ) )
	
		If SE1->(!Eof())
			cNrDoc := padr(cCurDes + cPerDes,tamsx3("E1_NRDOC")[1]) 
			SE1->( dbSetOrder(9) ) // Ordem: E1_FILIAL, E1_NRDOC, E1_PREFIXO, E1_CLIENTE, E1_LOJA, R_E_C_N_O_, D_E_L_E_T_
			If SE1->( dbSeek( xFilial("SE1") + cNrDoc + aPrefixo[__MAT] + E1_CLIENTE + E1_LOJA ) ) .and. SE1->E1_SALDO == 0       
				// Se existir o título de matricula pago, marca JBE_BOLETO para nao gerar novamente
				JBE->(dbSetOrder(3)) //JBE_FILIAL, JBE_ATIVO, JBE_NUMRA, JBE_CODCUR, JBE_PERLET, JBE_HABILI, JBE_TURMA, R_E_C_N_O_, D_E_L_E_T_
				If JBE->(dbSeek(xFilial("JBE")+"1"+cSolic + cCurDes + cPerDes ))
					JBE->(RecLock("JBE",.F.))
					JBE->JBE_BOLETO := If(Empty(JBE->JBE_BOLETO),"X",JBE->JBE_BOLETO)
					JBE->(MsUnLock())
				
				EndIf
		
			EndIf
		
		EndIf
		
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	Soh gera os titulos de acordo com o calendario financeiro se "nao" possuir a implementacao de "Formas de Pagamento" ou se o   ³
	//³	curso de destino "nao" estiver configurado como "Forma de Pagamento"                                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if !lTPParc .or. (lTPParc .and. Posicione("JAH", 1, xFilial("JAH")+cCurDes, "JAH_TPPARC") <> "2")
		AC680BOLET(JA2->JA2_PROSEL,"010",JA2->JA2_NUMRA,JA2->JA2_NUMRA,cCurDes,cCurDes,0,cPerDes,cTurDes,,,,,,,cHabDes)
	endif
endif

JBE->( RestArea( aAreaJBE ) )
JC7->( RestArea( aAreaJC7 ) )
JA2->( RestArea( aAreaJA2 ) )

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACTransfNotFal º Autor ³ Gustavo Henrique º Data ³ 15/05/03º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Transfere as notas e faltas do aluno de um curso para o    º±±
±±º          ³ outro.                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPC01 - Numero do RA do aluno							  º±±
±±º          ³ EXPC02 - Curso de origem                                   º±±
±±º          ³ EXPC03 - Periodo do curso de origem                        º±±
±±º          ³ EXPC04 - Turma do curso de origem                          º±±
±±º          ³ EXPC05 - Curso de destino                                  º±±
±±º          ³ EXPC06 - Periodo do curso de destino                       º±±
±±º          ³ EXPC07 - Turma do curso de destino                         º±±
±±º          ³ EXPC08 - Habilitacao Origem                                º±±
±±º          ³ EXPC09 - Habilitacao Destino                               º±±
±±º          ³ EXPC10 - Tem Analise de Grade (.T.)                        º±±
±±º          ³ EXPC11 - Numero do requerimento                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Requerimentos de Transferencia                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACTransfNotFal( cAluno, cCurOri, cPerOri, cTurOri, cCurDes, cPerDes, cTurDes, cHabOri, cHabDes, lTemGrade, cNumReq )

local dData
local nInd  	:= 0
local nLen	 	:= 0
local lRet		:= .T.
local lAchou	:= .T.
local cMsgFalta	:= ""
local cMsgNota	:= ""
local cMsgNotAt := ""
local cAtivid	:= ""
local cAvaOri	:= ""
local cAvaDes	:= ""
local cCodDis   := ""
local cCodTipo	:= ""
local aFaltas	:= {}
local aNotas	:= {}
local aAula		:= {}
local aAulas1	:= {}
local aAulas2	:= {}
local nAula		:= 0
local lDiario	:= Posicione( "JAR", 1, xFilial("JAR")+cCurDes+cPerDes+cHabDes, "JAR_APFALT" ) == "1"
local dDataJCH
local lExstMat	:= JCG->(FieldPos("JCG_MATPRF")) > 0
Local cSeekJCH  := ""
Local cItem		:= ""       
Local cQuery    := ""       
Local cArqTrb 	:= CriaTrab(,.F.)
Local cArqTrbD2 := CriaTrab(,.F.) 
Local cQuery2   := ""
Local cAlias    := GetNextAlias() 
Local cMatPrf   := Space(tamsx3("jbl_matprf")[1])
Local aDiscip   := {}
Local dData1
Local cItemAnt  := ""
Local dDataAnt
Local dData2
Local cItem2  	:= ""
Local cItemChave:= ""  
Local lExistITEM := JCH->(FieldPos('JCH_ITEM')) > 0
Local cTipGrd 	:= "" 
Local cQry		:= "" 
Local cDeljch	:= ""  
Local nRecjch	:= 0     
Local cRecjch	:= ""
Local cPerMat	:= ""     

Default lTemGrade := .F.     
Default cNumReq   := Space(TamSX3("JBH_NUM")[1])

If lTemGrade
	// Se houver analise de grade
	// e for o perlet para qual o aluno está sendo transferido, se na análise estiver como 010, não transferir notas e faltas
	// pois o mesmo deve estar cursando
	JCS->( dbSetOrder(1) )		// JCT_FILIAL+JCT_NUMREQ+JCT_PERLET+JCT_DISCIP
	JCT->( DBSetOrder(1) ) //JCT_FILIAL, JCT_NUMREQ, JCT_PERLET, JCT_HABILI, JCT_DISCIP, R_E_C_N_O_, D_E_L_E_T_
	JCS->( dbSeek(xFilial("JCT")+cNumReq ) )
	cPerMat := JCS->JCS_SERIE
				
EndIf

JAH->(DbSetOrder(1))
JAH->(DbSeek(xFilial("JAH") + cCurDes))
cTipGrd 	:= Iif(JAF->( FieldPos( "JAF_TIPGRD" ) ) > 0, Posicione("JAF",1,xFilial("JAF") + JAH->(JAH_CURSO + JAH_VERSAO), "JAF_TIPGRD"), "1")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Transfere as faltas do aluno ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JAS->( dbSetOrder( 2 ) )
JCG->( dbSetOrder( 1 ) )
JCH->( dbSetOrder( 1 ) ) //		"JCH_FILIAL+JCH_NUMRA+JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA+DTOS(JCH_DATA)+JCH_ITEM+JCH_DISCIP+JCH_CODAVA+JCH_MATPRF",;//Chave

if JCH->( dbSeek( xFilial("JCH") + cAluno + cCurOri + cPerOri + cHabOri + Posicione("JBE",1,xfilial("JBE") + cAluno + cCurOri + cPerOri + cHabOri, "JBE_TURMA" ) ) )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Guarda no array todas as faltas apontadas para o aluno no curso e periodo letivo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	do while JCH->( ! EoF() .And. JCH_FILIAL + JCH_NUMRA + JCH_CODCUR + JCH_PERLET + JCH_HABILI + JCH_TURMA ==;
		xFilial("JCH") + cAluno + cCurOri + cPerOri + cHabOri + Posicione("JBE",1,xfilial("JBE") + cAluno + cCurOri + cPerOri + cHabOri, "JBE_TURMA" ) )
		
		If lTemGrade
        	JCT->( DBSeek( xFilial("JCT") +  cNumReq + cPerDes + cHabDes + JCH->JCH_DISCIP ) )
			If JCT->( !Eof() )
				If cPerMat == cPerDes .and. JCT->JCT_SITUAC == "010"
					// SE  o periodo para qual o aluno está indo é o mesmo recebido do parametro
					// e estiver configurado como 010, não transferir notas e faltas
					JCH->( dbSkip() )
					Loop			
				EndIf			
			EndIf
        Endif
		
		nAula := 0
		if lDiario
			if aScan( aAulas1, {|x| x[1] == JCH->JCH_DISCIP } ) == 0
				aAdd( aAulas1, { JCH->JCH_DISCIP, ACAulas( cCurOri, cPerOri, Posicione("JBE",1,xfilial("JBE") + cAluno + cCurOri + cPerOri + cHabOri, "JBE_TURMA" ), cHabOri, JCH->JCH_DISCIP ) } )
				aAdd( aAulas2, { JCH->JCH_DISCIP, ACAulas( cCurDes, cPerDes, cTurDes, cHabDes, JCH->JCH_DISCIP ) } )
			endif
			aAula := aAulas1[aScan( aAulas1, {|x| x[1] == JCH->JCH_DISCIP } )][2]
			nAula := aScan( aAula, {|x| x[2] == JCH->JCH_DATA } )
		endif
		
		AAdd( aFaltas, { JCH->( Recno() ), nAula  } )
		
		JCH->( dbSkip() )
		
	end
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera novo apontamento de faltas no curso e periodo letivo de destino ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JCH->( dbSetOrder( 3 ) )
	
	nLen := Len( aFaltas )
	aDiscip := {}
	
	for nInd := 1 To nLen
		
		JCH->( dbGoTo( aFaltas[ nInd, 1 ] ) )
		cItemChave := iif(lExistITEM,JCH->JCH_ITEM,'')
		dDataJCH := JCH->JCH_DATA
		lRet    := .T.
		cAvaOri := JCH->JCH_CODAVA
		cAvaDes	:= cAvaOri
		cItem   := Iif(lExistITEM,JCH->JCH_ITEM,"")
		cItemAnt:= cItem
		if lDiario
			aAula	:= aAulas2[aScan( aAulas2, {|x| x[1] == JCH->JCH_DISCIP .and. len(x) > 1 } )]
			nAula	:= Min( aFaltas[nInd, 2], len(aAula[2]) )
		endif
		
		if ! Empty( cAvaDes )
			
			lRet := ACVerAva( cCurOri, cPerOri, cCurDes, cPerDes, @cAvaDes, cHabOri, cHabDes )
			
			if ! lRet .And. Empty( cMsgFalta )
				// Não foram transferidas todas as faltas do aluno para o novo curso vigente, pois existem
				// avaliações no curso de origem que diferem das avaliações no curso de destino.
				cMsgFalta := STR0045 + STR0047
			endif
			
		endif
		
		if lRet .And. JAS->( dbSeek( xFilial( "JAS" ) + cCurDes + cPerDes + cHabDes + JCH->JCH_DISCIP ) )
			
			If lExstMat				
				//Efetua busca de registro com mesma data no Curso de Destino para posterior criação de apontamento de Faltas
				cQuery := " select * "
				cQuery += "    from "+retsqlname("JD2")+" "
				cQuery += "   WHERE JD2_FILIAL = '"+xFilial("JD2")+"' "
				cQuery += "     AND D_E_L_E_T_ = ' ' "
				cQuery += "     AND JD2_CODCUR = '"+cCurDes+"' "
				cQuery += "     AND JD2_PERLET = '"+cPerDes+"' "
				cQuery += "     AND JD2_HABILI = '"+cHabDes+"' "
				cQuery += "     AND JD2_TURMA  = '"+cTurDes+"' "
				cQuery += "     AND JD2_DATA   = '"+Dtos(dDataJCH)+"' "
				cQuery += "     AND JD2_CODDIS = '"+jch->jch_discip+"' "
				cQuery += " ORDER BY "
				cQuery += "     JD2_ITEM "
				cQuery := changeQuery(cQuery)
				if select(cArqTrbD2) > 0
					(cArqTrbD2)->( dbCloseArea() )	
				endif
				dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cArqTrbD2, .F., .T.)
				(cArqTrbD2)->( dbgotop() )
				if (cArqTrbD2)->( Eof() ) .and. lDiario .and.  cTipGrd == '2'
					cMsgFalta	:= STR0045 + STR0215
					//Nos casos onde não exista a Data no curso de Destino para a Disciplina 
					//não gera apontamento
					loop				  
				elseif (cArqTrbD2)->( !Eof() ) .and. lDiario
					cItem 	:= (cArqTrbD2)->jd2_aula
					dData1  := StoD((cArqTrbD2)->jd2_data)
				endif
				(cArqTrbD2)->( dbCloseArea() )
				// localiza o professor da grade de destino
				cQuery := " SELECT DISTINCT JBL_MATPRF "
				cQuery += " FROM " + RetSQLName("JBL") 
				cQuery += " WHERE JBL_FILIAL = '" + xFilial("JBL") + "' "
				cQuery += " AND JBL_CODCUR = '" + cCurDes + "' " 
				cQuery += " AND JBL_PERLET = '" + cPerDes + "' "
				cQuery += " AND JBL_HABILI = '" + cHabDes + "' "
				cQuery += " AND JBL_TURMA  = '" + cTurDes + "' "
				cQuery += " AND JBL_CODDIS = '" + JCH->JCH_DISCIP + "' "
				if !empty(dData1)
					cQuery += " AND JBL_DIASEM = '" + Str(Dow(dData1),1) + "' "
				elseif lDiario
					cQuery += " AND JBL_DIASEM = '" + Str(Dow(dDataJCH),1) + "' "				
				endif
				cQuery += " AND D_E_L_E_T_ = ' ' "                    
				cQuery := changeQuery(cQuery)
				dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cArqTrb, .F., .T.)
				If ( cArqTrb )->( Eof() ) .and.  lDiario .and.  cTipGrd == '1'
					cMsgFalta	:= STR0045 + STR0215
					lRet	:= .F.			
				Endif			
				
				If ( cArqTrb )->( !Eof() ) .and. ( cArqTrb )->( Fcount() ) == 1 .and. !Empty(( cArqTrb )->JBL_MATPRF)
					cMatPrf := ( cArqTrb )->JBL_MATPRF
				Else                        
					If Empty(cMsgFalta)
						//"Não foram transferidas todas as faltas do aluno para o novo curso vigente, pois existem " 
						//"dados referente ao professor a serem informados no apontamento de faltas." 
						cMsgFalta := STR0045 + STR0214
						lRet := .F.
					EndIf
				EndIf
				( cArqTrb )->( DBCloseArea() )
				
			EndIf
			cCodDis := JCH->JCH_DISCIP
			lAchou  := .F.
			
				//Procurando por cabeçalho de Faltas
				cQuery2 := " select   jcg.r_e_c_n_o_ recnojcg "
				cQuery2 += "     from "+retsqlname("jcg")+" jcg "
				cQuery2 += "    where jcg.jcg_filial='"+xfilial("JCG")+"' "
				cQuery2 += "      and jcg.d_e_l_e_t_=' ' "
				cQuery2 += "      and jcg.jcg_codcur='"+cCurDes+"'	 "
				cQuery2 += "      and jcg.jcg_perlet='"+cPerDes+"' "
				cQuery2 += "      and jcg.jcg_habili='"+cHabDes+"' "
				cQuery2 += "      and jcg.jcg_turma ='"+cTurDes+"' "
				cQuery2 += "      and jcg.jcg_discip='"+cCodDis+"' " 
		        cQuery2 += "      and jcg.jcg_data  ='"+Dtos(dDataJCH)+"' " 
				If JCG->( FieldPos("JCG_ITEM") ) > 0
					cQuery2 += "      and jcg.jcg_item	='"+cItem+"' "
				Endif
				cQuery2 := ChangeQuery(cQuery2)  
				if select(cAlias) > 0
					(cAlias)->( dbCloseArea() )	
				endif
				dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery2),cAlias, .F., .T.)
				
				(cAlias)->( dbgotop() )
				if (cAlias)->( !eof() )
					lAchou   := .T.
					jcg->( dbgoto( (cAlias)->recnojcg ) )	
					if lExstMat
					cMatPrf  := jcg->jcg_matprf
					endif
				else
					lAchou  := .f.	
				endif 
				if select(cAlias) > 0
					(cAlias)->( dbCloseArea() )	
				endif
			
			If lRet
				if ! lAchou 
				
					JCG->( dbSeek( xFilial( "JCG" ) + cCurOri + cPerOri + cHabOri + Posicione("JBE",1,xfilial("JBE") + cAluno + cCurOri + cPerOri + cHabOri, "JBE_TURMA" ) ) )
					
					cCodTipo := JCG->JCG_TIPO
					if lDiario .and. nAula > 0 .and. Len( aAula[2] ) >= nAula
						dData	 := aAula[ 2, nAula, 2 ]
						dDataAnt := dData
					else
						dData	 := dDataJCH 
						dDataAnt := dData
					endif
				    
				    if !empty(dData1)     				    	
				    	dData 	 := dData1				    	
				    endif
				
					RecLock( "JCG", .T. )
					JCG->JCG_FILIAL := xFilial("JCG")
					JCG->JCG_CODCUR := cCurDes
					JCG->JCG_PERLET := cPerDes
					JCG->JCG_HABILI := cHabDes
					JCG->JCG_TURMA  := cTurDes
					JCG->JCG_DISCIP := cCodDis
					JCG->JCG_TIPO   := posicione("jar",1,xfilial("JAR")+cCurDes+cPerDes+cHabDes,"jar_apfalt")
					JCG->JCG_CODAVA := cAvaDes
					JCG->JCG_DATA   := dData
				    If lExstMat
				    	JCG->JCG_ITEM   := cItem
				    	JCG->JCG_MATPRF := cMatPrf
				    EndIf
					JCG->( MsUnlock() )
				else                   
					dData	 := dDataJCH
					dDataAnt := dData
					cCodTipo := JCG->JCG_TIPO
					RecLock("JCG", .f.)					
				    JCG->JCG_FILIAL := xFilial("JCG")
					JCG->JCG_CODCUR := cCurDes
					JCG->JCG_PERLET := cPerDes
					JCG->JCG_HABILI := cHabDes
					JCG->JCG_TURMA  := cTurDes
					JCG->JCG_DISCIP := cCodDis
					JCG->JCG_TIPO   := cCodTipo
					JCG->JCG_CODAVA := cAvaDes
					JCG->JCG_DATA   := dData
					If lExstMat
				    	JCG->JCG_ITEM   := cItem
				    	JCG->JCG_MATPRF := cMatPrf
				    EndIf
					JCG->( MsUnlock() )
				endif
			    dData2 	:= dData
			  	cItem2  := cItem
			  	dData 	:= dDataAnt
			  	cItem   := cItemAnt
				If lExstMat
					//		"JCH_FILIAL+JCH_NUMRA+JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA+DTOS(JCH_DATA)+JCH_ITEM+JCH_DISCIP+JCH_CODAVA+JCH_MATPRF",;//Chave
					cSeekJCH := xFilial("JCH") + cAluno + cCurOri + cPerOri + cHabOri + Posicione("JBE",1,xfilial("JBE") + cAluno + cCurOri + cPerOri + cHabOri, "JBE_TURMA" ) + Dtos(dData) + cItemChave +cCodDis+ cAvaOri
				Else       
					//JCH_FILIAL+JCH_NUMRA+JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA+DTOS(JCH_DATA)+JCH_DISCIP+JCH_CODAVA+JCH_HORA1                                                  
					cSeekJCH :=	xFilial("JCH") + cAluno + cCurOri + cPerOri + cHabOri + Posicione("JBE",1,xfilial("JBE") + cAluno + cCurOri + cPerOri + cHabOri, "JBE_TURMA" ) + Dtos(dData) + cCodDis + cAvaOri
				EndIf
				dData  := dData2
			  	cItem  := cItem2
				JCH->( dbSetOrder( 1 ) ) 
				if JCH->( dbSeek( cSeekJCH ) )
					Reclock( "JCH", .F. )
				
					JCH->JCH_CODCUR := cCurDes
					JCH->JCH_PERLET := cPerDes
					JCH->JCH_HABILI := cHabDes
					JCH->JCH_TURMA  := cTurDes
					JCH->JCH_CODAVA := cAvaDes
					JCH->JCH_DATA   := dData
				    If lExstMat
				    	JCH->JCH_ITEM   := iif(lExistITEM,cItem,'')
				    	JCH->JCH_MATPRF := cMatPrf
				    EndIf
				    cDeljch	:= JCH->( RECNO() )
					JCH->( MsUnlock() )
				Endif
 				                              
				cQry := " SELECT JCH.R_E_C_N_O_ REC"
				cQry += " FROM "+RETSQLNAME("JCH")+" JCH "
				cQry += " WHERE JCH.JCH_FILIAL ='"+xfilial("JCH")+"' "
				cQry += " AND JCH.D_E_L_E_T_=' ' "
				cQry += " AND JCH.JCH_CODCUR='"+cCurOri+"'	 "
				cQry += " AND JCH.JCH_PERLET='"+cPerOri+"' "
				cQry += " AND JCH.JCH_HABILI='"+cHabOri+"' "
				cQry += " AND JCH.JCH_TURMA ='"+cTurOri+"' "
				cQry += " AND JCH.JCH_DISCIP='"+cCodDis+"' " 
			    cQry += " AND JCH.JCH_DATA  ='"+Dtos(dDataJCH)+"' " 
	   		    cQry += " AND JCH.JCH_CODAVA='"+cAvaOri+"' " 
				If JCG->( FieldPos("JCH_ITEM") ) > 0
					cQry += "      AND JCH.JCH_JCH_ITEM ='"+cItem+"' "
				Endif
				cQry := ChangeQuery(cQry)  
				dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQry),"JCHORI", .F., .T.)
                cRecjch	:= JCHORI->REC
				JCHORI->( dbEval( {|| nRecjch++ } ) )

                If nRecjch < 1
					lAchou	:= .F.			
				Elseif nRecjch == 1 
					If cDeljch == cRecjch 
						lAchou	:= .F.					 					
					Endif
				ElseIf  nRecjch > 1
             		lAchou	:= .T.
                Endif		
				JCHORI->(dbCloseArea())
				nRecjch := 0
				If !lAchou			    					
					JCG->( dbSetOrder( 1 ) )					
					IF JCG->( dbSeek( xFilial("JCG") + cCurOri + cPerOri + cHabOri + Posicione("JBE",1,xfilial("JBE") + cAluno + cCurOri + cPerOri + cHabOri, "JBE_TURMA" ) + Dtos(dDataJCH) + cCodDis ) ) 
					Reclock( "JCG", .F. )
					JCG->( dbDelete() )
					JCG->( MsUnlock() )
					endif
				endif
			EndIf
		endif
		
	next nInd
	
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Transfere as notas do aluno ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JAS->( dbSetOrder( 2 ) )
JBR->( dbSetOrder( 1 ) )
JBS->( dbSetOrder( 2 ) )
JDB->( dbSetOrder( 1 ) )


if JBS->( dbSeek( xFilial("JBS") + cAluno + cCurOri + cPerOri + cHabOri + Posicione("JBE",1,xfilial("JBE") + cAluno + cCurOri + cPerOri + cHabOri, "JBE_TURMA" ) ) )

	do while JBS->( ! EoF() .And. JBS_FILIAL + JBS_NUMRA + JBS_CODCUR + JBS_PERLET + JBS_HABILI + JBS_TURMA ==;
		xFilial("JBS") + cAluno + cCurOri + cPerOri + cHabOri + Posicione("JBE",1,xfilial("JBE") + cAluno + cCurOri + cPerOri + cHabOri, "JBE_TURMA" ) )
       
		If lTemGrade
        	JCT->( DBSeek( xFilial("JCT") +  cNumReq + cPerDes + cHabDes + JBS->JBS_CODDIS ) )
			If JCT->( !Eof() )
				If cPerMat == cPerDes .and. JCT->JCT_SITUAC == "010"
					// SE  o periodo para qual o aluno está indo é o mesmo recebido do parametro
					// e estiver configurado como 010, não transferir notas e faltas
					JBS->( dbSkip() )
					Loop			
				EndIf			
			EndIf
        Endif

		AAdd( aNotas, JBS->( Recno() ) )
		
		JBS->( dbSkip() )
		
	enddo
	
	JBS->( dbSetOrder( 1 ) )
	
	nLen := Len( aNotas )
	
	for nInd := 1 To nLen
		
		JBS->( dbGoTo( aNotas[ nInd ] ) )
		
		lRet    := .T.
		cAvaOri := JBS->JBS_CODAVA
		cAvaDes := cAvaOri
		
		if ! Empty( cAvaDes )
			
			lRet := ACVerAva( cCurOri, cPerOri, cCurDes, cPerDes, @cAvaDes, cHabOri, cHabDes )
			
			if ! lRet .And. Empty( cMsgNota )
				// Não foram transferidas todas as notas do aluno para o novo curso vigente, pois existem
				// avaliações no curso de origem que diferem das avaliações no curso de destino.
				cMsgNota := STR0046 + STR0047
			endif
			
		endif
		
		if lRet .And. JAS->( dbSeek( xFilial( "JAS" ) + cCurDes + cPerDes + cHabDes + JBS->JBS_CODDIS ) )
			
			cCodDis := JBS->JBS_CODDIS
			
			if ! JBR->( dbSeek( xFilial("JBR") + cCurDes + cPerDes + cHabDes + cTurDes + cCodDis + cAvaDes ) )
				
				RecLock( "JBR", .T. )
				
				JBR->JBR_FILIAL := xFilial( "JBR" )
				JBR->JBR_CODCUR := cCurDes
				JBR->JBR_PERLET := cPerDes
				JBR->JBR_HABILI := cHabDes
				JBR->JBR_TURMA  := cTurDes
				JBR->JBR_CODAVA := cAvaDes
				JBR->JBR_CODDIS := JBS->JBS_CODDIS
				JBR->JBR_MATPRF := Posicione( "JBL", 1, xFilial("JBL") + cCurDes + cPerDes + cHabDes + cTurDes + cCodDis, "JBL_MATPRF" )
				
				JBR->( MsUnlock() )
				
			endif
			
			Reclock( "JBS", .F. )
			
			JBS->JBS_CODCUR := cCurDes
			JBS->JBS_PERLET := cPerDes
			JBS->JBS_HABILI := cHabDes
			JBS->JBS_TURMA  := cTurDes
			JBS->JBS_CODAVA := cAvaDes
			
			JBS->( MsUnlock() )
			
			if ! JBS->( dbSeek( xFilial("JBS") + cCurOri + cPerOri + cHabOri + cTurOri + cCodDis + cAvaOri ) ) .And.;
				JBR->( dbSeek( xFilial("JBR") + cCurOri + cPerOri + cHabOri + cTurOri + cCodDis + cAvaOri ) )
				
				Reclock( "JBR", .F. )
				JBR->( dbDelete() )
				JBR->( MsUnlock() )
				
			endif
			
		endif
		
	next nInd
	
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Transfere as notas por atividade do aluno ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JDC->( dbSetOrder( 2 ) )

aNotas := {}

if JDC->( dbSeek( xFilial("JDC") + cAluno + cCurOri + cPerOri + cHabOri + cTurOri ) )
	
	while JDC->( ! EoF() .And. JDC_FILIAL + JDC_NUMRA + JDC_CODCUR + JDC_PERLET + JDC_HABILI + JDC_TURMA ==;
		xFilial("JDC") + cAluno + cCurOri + cPerOri + cHabOri + cTurOri )
		
		If lTemGrade
        	JCT->( DBSeek( xFilial("JCT") +  cNumReq + cPerDes + cHabDes + JDC->JDC_CODDIS ) )
			If JCT->( !Eof() )
				If cPerMat == cPerDes .and. JCT->JCT_SITUAC == "010"
					// SE  o periodo para qual o aluno está indo é o mesmo recebido do parametro
					// e estiver configurado como 010, não transferir notas e faltas
					JDC->( dbSkip() )
					Loop			
				EndIf			
			EndIf
        Endif
		

		AAdd( aNotas, JDC->( Recno() ) )
		
		JDC->( dbSkip() )
		
	enddo
	
	JDC->( dbSetOrder( 1 ) )
	
	nLen := Len( aNotas )
	
	for nInd := 1 to nLen
		
		JDC->( dbGoTo( aNotas[ nInd ] ) )
		
		lRet	:= .T.
		cAvaOri := JDC->JDC_CODAVA
		cAvaDes := cAvaOri
		cCodDis := JDC->JDC_CODDIS
		cAtivid := JDC->JDC_ATIVID
		
		if ! Empty( cAvaDes )
			
			lRet := ACVerAva( cCurOri, cPerOri, cCurDes, cPerDes, @cAvaDes, cHabOri, cHabDes )

			if ! lRet .And. Empty( cMsgNota )
				// Não foram transferidas todas as notas do aluno para o novo curso vigente, pois existem
				// avaliações no curso de origem que diferem das avaliações no curso de destino.
				cMsgNota := STR0046 + STR0047
			endif
			
		endif
		
		if lRet
			
			lRet := ACVerAtiv( cCurOri, cPerOri, cHabOri, cTurOri, cCodDis, cAvaOri, cCurDes, cPerDes, cHabDes, cTurDes, cCodDis, cAvaDes, @cAtivid )
			
			if ! lRet .And. Empty( cMsgNotAt )
				// Não foram transferidas todas as notas do aluno para o novo curso vigente, pois existem
				// atividades no curso de origem que diferem das atividades no curso de destino.
				cMsgNotAt := STR0046 + STR0048
			endif
			
			if lRet .And. JAS->( dbSeek( xFilial( "JAS" ) + cCurDes + cPerDes + cHabDes + JDC->JDC_CODDIS ) )
				
				if ! JDB->( dbSeek( xFilial("JDB") + cCurDes + cPerDes + cHabDes + cTurDes + cCodDis + cAvaDes ) )
					
					RecLock( "JDB", .T. )
					
					JDB->JDB_FILIAL := xFilial( "JDB" )
					JDB->JDB_CODCUR := cCurDes
					JDB->JDB_PERLET := cPerDes
					JDB->JDB_HABILI := cHabDes
					JDB->JDB_TURMA  := cTurDes
					JDB->JDB_CODAVA := cAvaDes
					JDB->JDB_CODDIS := cCodDis
					JDB->JDB_ATIVID := cAtivid
					
					JDB->( MsUnlock() )
					
				endif
				
				RecLock( "JDC", .F. )
				
				JDC->JDC_CODCUR := cCurDes
				JDC->JDC_PERLET := cPerDes
				JDC->JDC_HABILI := cHabDes
				JDC->JDC_TURMA  := cTurDes
				JDC->JDC_CODAVA := cAvaDes
				
				JDC->( MsUnlock() )
				
				if ! JDC->( dbSeek( xFilial("JDC") + cCurOri + cPerOri + cHabOri + cTurOri + cCodDis + cAvaOri ) ) .And.;
					JDB->( dbSeek( xFilial("JDB") + cCurOri + cPerOri + cHabOri + cTurOri + cCodDis + cAvaOri ) )
					
					Reclock( "JDB", .F. )
					JDB->( dbDelete() )
					JDB->( MsUnlock() )
					
				endif
				
			endif
			
		endif
		
	next nInd
	
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Avisa o usuario caso não tenha transferido todas as faltas, notas ou notas x atividade ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if ! Empty( cMsgNota )
	
	// Não foram transferidas todas as notas do aluno para o novo curso vigente, pois existem
	// avaliações no curso de origem que diferem das avaliações no curso de destino.
	MsgInfo( cMsgNota )
	
endif

if ! Empty( cMsgFalta )
	
	// Não foram transferidas todas as faltas do aluno para o novo curso vigente, pois existem
	// avaliações no curso de origem que diferem das avaliações no curso de destino.
	MsgInfo( cMsgFalta )
	
endif

if ! Empty( cMsgNotAt )
	
	// Não foram transferidas todas as notas do aluno para o novo curso vigente, pois existem
	// atividades no curso de origem que diferem das atividades no curso de destino.
	MsgInfo( cMsgNotAt )
	
endif

Return( .T. )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACVerAva º Autor ³ Gustavo Henrique   º Data ³  14/05/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Verifica se existe avaliacao no curso de destino           º±±
±±º          ³ equivalente a avaliacao do curso de origem.                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPC01 - Curso de origem                                   º±±
±±º          ³ EXPC02 - Periodo do curso de origem                        º±±
±±º          ³ EXPC03 - Curso de destino                                  º±±
±±º          ³ EXPC04 - Periodo do curso de destino                       º±±
±±º          ³ EXPC05 - Avaliacao do curso de destino                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Requerimentos de Transferencia                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACVerAva( cCurOri, cPerOri, cCurDes, cPerDes, cCodAva, cHabOri, cHabDes )

local aAvaliac	:= {}
local lRet		:= .T.

JBQ->( dbSetOrder( 1 ) )
JBQ->( dbSeek( xFilial( "JBQ" ) + cCurOri + cPerOri + cHabOri) )

do while JBQ->( ! EoF() .And. JBQ_FILIAL + JBQ_CODCUR + JBQ_PERLET + JBQ_HABILI == xFilial( "JBQ" ) + cCurOri + cPerOri + cHabOri )
	
	if JBQ->JBQ_CODAVA == cCodAva
		AAdd( aAvaliac, { JBQ->JBQ_ITEM, JBQ->JBQ_TIPO } )
		Exit
	endif
	
	JBQ->( dbSkip() )
	
enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso exista avaliacao equivalente no curso, periodo e turma de destino, guarda em cCodAva a avaliacao de destino ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if Len(aAvaliac) # 0 .And. JBQ->( dbSeek( xFilial("JBQ") + cCurDes + cPerDes + cHabDes + aAvaliac[1,1] ) ) .And. (JBQ->JBQ_TIPO == aAvaliac[1,2])
	cCodAva := JBQ->JBQ_CODAVA
else
	lRet := .F.
endif

Return( lRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACVerAtiv º Autor ³ Gustavo Henrique   º Data ³  15/05/03  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Verifica se existe atividade para a avaliacao do curso de  º±±
±±º          ³ destino equivalente a avaliacao do curso de origem.        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPC01 - Curso de origem                                   º±±
±±º          ³ EXPC02 - Periodo do curso de origem                        º±±
±±º          ³ EXPC03 - Turma do curso de origem                          º±±
±±º          ³ EXPC04 - Disciplina do curso de origem                     º±±
±±º          ³ EXPC05 - Avaliacao do curso de origem                      º±±
±±º          ³ EXPC06 - Curso de destino                                  º±±
±±º          ³ EXPC07 - Periodo do curso de destino                       º±±
±±º          ³ EXPC08 - Turma do curso de destino                         º±±
±±º          ³ EXPC09 - Disciplina do curso de destino                    º±±
±±º          ³ EXPC10 - Avaliacao do curso de destino                     º±±
±±º          ³ EXPC11 - Atividade de destino                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Requerimentos de Transferencia                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACVerAtiv( cCurOri, cPerOri, cHabOri, cTurOri, cDisOri, cAvaOri, cCurDes, cPerDes, cHabDes, cTurDes, cDisDes, cAvaDes, cCodAtiv )

local aAtivid := {}
local lRet    := .T.

JDA->( dbSetOrder( 1 ) )
JDA->( dbSeek( xFilial( "JDA" ) + cCurOri + cPerOri + cHabOri + cTurOri + cDisOri + cAvaOri ) )

do while JDA->( ! EoF() .And. JDA_FILIAL + JDA_CODCUR + JDA_PERLET + JDA_HABILI + JDA_TURMA + JDA_CODDIS + JDA_CODAVA ==;
	xFilial( "JDA" ) + cCurOri + cPerOri + cHabOri + cTurOri + cDisOri + cAvaOri )
	
	if JDA->JDA_ATIVID == cCodAtiv
		AAdd( aAtivid, { JDA->JDA_ATIVID, JDA->JDA_TIPO } )
		Exit
	endif
	
	JDA->( dbSkip() )
	
enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  Caso exista atividade equivalente no curso, periodo e turma de destino, guarda em cCodAtiv a atividade de destino ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if Len(aAtivid) # 0 .And. JDA->( dbSeek( xFilial("JDA") + cCurDes + cPerDes + cHabDes + cTurDes + cDisDes + cAvaDes + aAtivid[1,1] ) ) .And. (JDA->JDA_TIPO == aAtivid[1,2])
	cCodAtiv := JDA->JDA_ATIVID
else
	lRet := .F.
endif

Return( lRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AcValParc      ³ Autor ³ Marcos Cesar    ³ Data ³ 06/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna o valor da parcela.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1 := AcValParc(ExpC1,ExpC2,ExpC3,ExpC4,ExpC5,ExpC6)    ³±±
±±³          ³                    ExpC7)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Numero do RA                                       ³±±
±±³          ³ ExpC2 : Codigo do Curso                                    ³±±
±±³          ³ ExpC3 : Codigo do Periodo Letivo                           ³±±
±±³          ³ ExpC4 : Codigo da Turma                                    ³±±
±±³          ³ ExpC5 : Numero da Parcela                                  ³±±
±±³          ³ ExpC6 : Tipo do titulo (DP, Adaptacao, Tutoria, Regular)   ³±±
±±³          ³ ExpC7 : Codigo do Processo Seletivo                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA1 : Array com os valores da parcela. Estrutura :       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo Academico                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AcValParc(cNumRA, cCurso, cPerLet, cHabilita, cTurma, cParcela, cTipo, cProcesso)

Local aAreaAnt    := GetArea()
Local aRetorno    := {}
Local aDiscip     := {{},{},{},{}}
Local aNormal     := {}
Local aBolsa      := { 0, 0, 0, 0, "", "" }
Local aClientes   := { "", "", 0, 0 }
Local cCodFin     := ""
Local cMvAcmXDis  := GetMv("MV_ACMXDIS")
Local lFoundJBE   := .F.
Local nPosDis     := 0
Local nTipo       := 0
Local nValor      := 0
Local nParcial    := 0
Local nCount      := 0
Local nMV_ACMULTA := GetMv("MV_ACMULTA")
Local nMV_TXPER   := GetMv("MV_TXPER")
Local nMaxDisJAH  := Posicione("JAH",1,xFilial("JAH") + cCurso,"JAH_MAXDIS")
Local i           := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array com o horario inicial e final da turma.                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aHorario := { " ", " ", " " }

Default cTipo		:= "001;002;006;010"
Default cProcesso := Space(TamSX3("JA6_CODIGO")[1])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa o Arquivo JBE (Header da Alocacao do Aluno).           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JBE->(dbSetOrder(1))
JBE->(dbSeek(xFilial("JBE") + cNumRA + cCurso + cPerlet + cHabilita + cTurma))

While JBE->JBE_FILIAL == xFilial("JBE") .And.;
	JBE->JBE_NUMRA  == cNumRA         .And.;
	JBE->JBE_CODCUR == cCurso         .And.;
	JBE->JBE_PERLET == cPerLet        .And.;
	JBE->JBE_HABILI == cHabilita      .And.;
	JBE->JBE_TURMA  == cTurma         .And. JBE->(!Eof())
	If JBE->JBE_ATIVO $ "12"
		lFoundJBE := .T.
		
		Exit
	EndIf
	
	JBE->( dbSkip() )
EndDo

If !lFoundJBE
	MsgAlert(STR0050)  // " foram encontradas matrículas ativas ou pré-matriculas desse aluno"
	
	Return aRetorno
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa o Arquivo JA2 (Cadastro de Alunos).                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JA2->(dbSetOrder(1))
JA2->(dbSeek(xFilial("JA2") + cNumRA))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa o Arquivo JA6 (Processo Seletivo).                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JA6->(dbSetOrder(1))
JA6->(dbSeek(xFilial("JA6") + cProcesso))

If !Empty(cProcesso) .And. JA2->JA2_PROSEL <> cProcesso
	MsgAlert(STR0049)  // "O Processo Seletivo do aluno é diferente."
	
	Return aRetorno
EndIf

If Empty(cProcesso)
	JA6->(dbSetOrder(1))
	JA6->(dbSeek(xFilial("JA6") + JA2->JA2_PROSEL))
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa o Arquivo JB5 (Curso Vigente x Financeiro).            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JB5->(dbSetOrder(1))
JB5->(dbSeek(xFilial("JB5") + cCurso + cPerLet + cHabilita + "01"))

cCodFin := If(Empty(JA6->JA6_CODFIN) .or. ! JBE->JBE_PERLET == "01",JB5->JB5_CODFIN,JA6->JA6_CODFIN)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Armazena o horario de aulas da turma.                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JBL->(dbSetOrder(1))
JBL->(dbSeek(xFilial("JBL") + cCurso + cPerLet + cHabilita + cTurma))

While JBL->JBL_FILIAL+JBL->JBL_CODCUR+JBL->JBL_PERLET+JBL->JBL_HABILI+JBL->JBL_TURMA == xFilial("JBL")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+JBE->JBE_TURMA .and. ! JBL->(Eof())
	If JBL->JBL_HORA1 < aHorario[1] .Or. Empty(aHorario[1])
		aHorario[1] := JBL->JBL_HORA1
	EndIf
	
	If JBL->JBL_HORA2 > aHorario[2]
		aHorario[2] := JBL->JBL_HORA2
	EndIf
	
	If ! JBL->JBL_DIASEM $ aHorario[3]
		aHorario[3] := AllTrim(aHorario[3]) + JBL->JBL_DIASEM
	EndIf
	
	JBL->(dbSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Le a Grade de aulas do aluno.                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JC7->(dbSetOrder(1))
JC7->(dbSeek(xFilial("JC7") + cNumRA + cCurso + cPerLet + cHabilita + cTurma))

While JC7->JC7_FILIAL == xFilial("JC7") .And.;
	JC7->JC7_NUMRA  == cNumRA         .And.;
	JC7->JC7_CODCUR == cCurso         .And.;
	JC7->JC7_PERLET == cPerLet        .And.;
	JC7->JC7_HABILI == cHabilita      .And.;
	JC7->JC7_TURMA  == cTurma         .And. ! JC7->(Eof())
	If ! JC7->JC7_SITDIS $ cTipo 		// Adaptacao;Dependencia;Tutoria;Normal
		JC7->(dbSkip())
		Loop
	EndIf
	
	If JC7->JC7_SITUAC $ "789" .Or.;  // 7=Trancado, 8=Dispensado, 9=Cancelado
		(JC7->JC7_SITUAC == "A" .And. ! (JBE->JBE_TIPO $ "25") )
		JC7->(dbSkip())
		Loop
	EndIf
	
	If JC7->JC7_SITDIS == "001" .And. JC7->JC7_HORA1 >= aHorario[1] .And. JC7->JC7_HORA2 <= aHorario[2] .And. JC7->JC7_DIASEM $ aHorario[3] .And.;
		(Empty(JC7->JC7_OUTCUR) .Or. Posicione("JAH",1,xFilial("JAH") + JC7->JC7_OUTCUR,"JAH_TIPO") == '001')
		JC7->(dbSkip())
		Loop
	EndIf
	
	Do Case
		Case JC7->JC7_SITDIS == "001"
			nPosDis := __ADA
		Case JC7->JC7_SITDIS == "002"
			nPosDis := __DEP
		Case JC7->JC7_SITDIS == "006"
			nPosDis := __TUT
		Case JC7->JC7_SITDIS == "010"
			nPosDis := __MES
			
			If Empty( Ascan(aNormal, { |x| x[1] == JC7->JC7_DISCIP }) )
				Aadd(aNormal, { JC7->JC7_DISCIP, Ac680VlDis(JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_HABILI, JC7->JC7_DISCIP, JC7->JC7_SITDIS) })
			EndIf
	EndCase
	
	If Empty( Ascan(aDiscip[nPosDis], { |x| x[1] == JC7->JC7_DISCIP }) )
		If !Empty(JC7->JC7_OUTCUR)
			JB5->(dbSetOrder(1))
			JB5->(dbSeek(xFilial("JB5") + JC7->JC7_OUTCUR + JC7->JC7_OUTPER + "01"))
			Aadd(aDiscip[nPosDis], { JC7->JC7_DISCIP, Ac680VlDis(JC7->JC7_OUTCUR, JC7->JC7_OUTPER, JC7->JC7_OUTHAB, JC7->JC7_DISCIP, JC7->JC7_SITDIS), JC7->JC7_BOLETO, JB5->JB5_CODFIN, JC7->JC7_OUTCUR, JC7->JC7_OUTPER})
		Else
			Aadd(aDiscip[nPosDis], { JC7->JC7_DISCIP, Ac680VlDis(JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_HABILI, JC7->JC7_DISCIP, JC7->JC7_SITDIS), JC7->JC7_BOLETO, cCodFin        , JC7->JC7_CODCUR, JC7->JC7_PERLET})
		EndIf
	EndIf
	
	JC7->(dbSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa o Arquivo JCC (Itens do Calendario Financeiro).        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nTipo := __ADA to __MES
	If nTipo == __MES
		JCC->(dbSetOrder(4))
		JCC->(dbSeek(xFilial("JCC") + cCodFin + cParcela))
		
		If JCC->(Found())
			If cParcela == "01" .Or. Len(aNormal) > Iif(Empty(nMaxDisJAH), cMvAcmXDis, nMaxDisJAH)
				JB5->(dbSetOrder(1))
				
				If !JB5->(dbSeek(xFilial("JB5") + cCurso + cPerLet + cHabilita + cParcela))
					JB5->(dBSeek(xFilial("JB5") + cCurso + cPerLet + cHabilita + "01"))
				EndIf
				
				nValor := JB5->JB5_VALOR
			Else
				aEval(aNormal, { |x| nValor += x[2] })
			EndIf
			
			nValor := (nValor * (JCC->JCC_PERC/100)) - Iif(JA6->JA6_DESTAX == "1" .And. cParcela == "01" .And. cPerLet == "01", JA6->JA6_VALOR, 0)
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se existe Valor de Bolsa.                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aBolsa    := { 0, 0, 0, 0, "", "" }
		aClientes := {}
		
		JC5->(dbSetOrder(1))
		JC5->(dbSeek(xFilial("JC5") + cNumRA))
		
		While JC5->JC5_FILIAL == xFilial("JC5") .And.;
			JC5->JC5_NUMRA  == cNumRA         .And. !JC5->(Eof())
			If JC5->JC5_DTVAL1 <= JCC->JCC_DATA .And. JC5->JC5_DTVAL2 >= JCC->JCC_DATA
				JC4->(dbSetOrder(1))
				JC4->(dbSeek(xFilial("JC4") + JC5->JC5_TIPBOL))
				
				If JC4->JC4_TPCONV == "4"
					aBolsa[__PERFIES] += JC5->JC5_PERBOL
					aBolsa[__VLFIES]  += JC5->JC5_VLRBOL
				ElseIf ! JC4->JC4_TPCONV == "2" .or. Empty(JC5->JC5_CLIENT) .or. Empty(JC5->JC5_LOJA)
					aBolsa[__PERBOLSA] += JC5->JC5_PERBOL
					aBolsa[__VLBOLSA]  += JC5->JC5_VLRBOL
				Else
					Aadd(aClientes, { JC5->JC5_CLIENT, JC5->JC5_LOJA, JC5->JC5_PERBOL, JC5->JC5_VLRBOL })
				EndIf
				
				aBolsa[__LIQBRU] := JC4->JC4_LIQBRU
				aBolsa[__CONVEN] := JC4->JC4_CONVEN
			EndIf
			
			JC5->(dbSkip())
		EndDo
		
		Aadd(aClientes, { JA2->JA2_ClIENT, JA2->JA2_LOJA, 100, 0 })
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se existe Valor de Bolsa.                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nCount := 1 To Len(aClientes)
			If nValor-nParcial > 0
				SA1->(dbSetOrder(1))
				SA1->(dbSeek(xFilial("SA1") + aClientes[nCount][1] + aClientes[nCount][2]))
				
				Aadd(aRetorno, Array(10))
				
				aRetorno[Len(aRetorno)][1] := nTipo  // Tipo do Titulo (DP, Adaptacao, etc.)
				
				If aClientes[nCount][1] + aClientes[nCount][2] == JA2->JA2_CLIENT + JA2->JA2_LOJA
					aRetorno[Len(aRetorno)][2] := nValor - nParcial  // Valor (E1_VALOR)
					aRetorno[Len(aRetorno)][3] := ((nMV_ACMULTA / 100) * (nValor - nParcial))  // Valor da Multa (E1_VLMULTA)
					aRetorno[Len(aRetorno)][4] := ((nMV_TXPER / 100) * (nValor-nParcial))  // Valor dos Juros (E1_VALJUR)
				Else
					aRetorno[Len(aRetorno)][2] := aClientes[nCount][4]+((aClientes[nCount][3]/100)*nValor)
					aRetorno[Len(aRetorno)][3] := ((nMV_ACMULTA / 100) * (aClientes[nCount][4]+((aClientes[nCount][3]/100)*nValor)))
					aRetorno[Len(aRetorno)][4] := ((nMV_TXPER / 100) * (aClientes[nCount][4]+((aClientes[nCount][3]/100)*nValor)))
					
					nParcial += (aClientes[nCount][4]+((aClientes[nCount][3]/100)*nValor))
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se o valor for por disciplinas, nao concede descontos.          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Len(aNormal) > Iif(Empty(nMaxDisJAH), cMVACMXDIS, nMaxDisJAH)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Tem de ficar aqui pq o desconto por percentual e calculado sobre³
					//³ o valor E1_VALOR.                                               ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If !Empty(JB5->JB5_PAGTO1)
						aRetorno[Len(aRetorno)][5] := Iif(Empty(JB5->JB5_PERC1),JB5->JB5_DESC1,((JB5->JB5_PERC1/100) * aRetorno[Len(aRetorno)][2]))  // Desconto 1 (E1_DESCON1)
					Else
						aRetorno[Len(aRetorno)][5] := 0
					EndIf
					
					If !Empty(JB5->JB5_PAGTO2)
						aRetorno[Len(aRetorno)][6] := Iif(Empty(JB5->JB5_PERC2),JB5->JB5_DESC2,((JB5->JB5_PERC2/100) * aRetorno[Len(aRetorno)][2]))  // Desconto 2 (E1_DESCON2)
					Else
						aRetorno[Len(aRetorno)][6] := 0
					EndIf
					
					If !Empty(JB5->JB5_PAGTO3)
						aRetorno[Len(aRetorno)][7] := Iif(Empty(JB5->JB5_PERC3),JB5->JB5_DESC3,((JB5->JB5_PERC3/100) * aRetorno[Len(aRetorno)][2]))  // Desconto 3 (E1_DESCON3)
					Else
						aRetorno[Len(aRetorno)][7] := 0
					EndIf
				Else
					aRetorno[Len(aRetorno)][5] := 0
					aRetorno[Len(aRetorno)][6] := 0
					aRetorno[Len(aRetorno)][7] := 0
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se for convênio e possuir Dependência então perde a bolsa.      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If aBolsa[__CONVEN] <> "1" .Or. Empty(aDiscip[__DEP])
					aRetorno[Len(aRetorno)][8] := aBolsa[__VLBOLSA] + ((aBolsa[__PERBOLSA]/100)*if(aBolsa[__LIQBRU]=="1",nValor - aRetorno[Len(aRetorno)][5],nValor))  // Valor da Bolsa (E1_VLBOLSA)
					aRetorno[Len(aRetorno)][9] := aBolsa[__VLFIES]  + ((aBolsa[__PERFIES] /100)*if(aBolsa[__LIQBRU]=="1",nValor - aRetorno[Len(aRetorno)][5],nValor))  // Valor do FIES (E1_VLFIES)
				Else
					aRetorno[Len(aRetorno)][8] := 0
					aRetorno[Len(aRetorno)][9] := 0
				EndIf
				
				aRetorno[Len(aRetorno)][10] := " "    // Codigo da disciplina
			EndIf
		Next nCount
	Else
		SA1->(dbSetOrder(1))
		SA1->(dbSeek(xFilial("SA1") + JA2->JA2_ClIENT + JA2->JA2_LOJA))
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se existe ponto de entrada para o tratamento do array ³
		//³ que contem as disciplinas.                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ExistBlock("AC680DP")
			aDiscip := U_AC680DP(aDiscip, nTipo)
		EndIf
		
		For i := 1 to len( aDiscip[nTipo] )
			JCC->(dbSetOrder(4))
			JCC->(dbSeek(xFilial("JCC") + aDiscip[nTipo][i][4] + cParcela))
			
			dDataDis := Posicione("JAR",1,xFilial("JAR")+aDiscip[nTipo][i][5]+aDiscip[nTipo][i][6],"JAR_DATA1")
			
			JAR->(dbSetOrder(1))
			JAR->(dbSeek(xFilial("JAR") + cCurso + cPerLet))
			
			If !Empty(aDiscip[nTipo][i][2])
				While JCC->JCC_FILIAL == xFilial("JCC")       .And.;
					JCC->JCC_CODFIN == aDiscip[nTipo][i][4] .And.;
					cParcela        == JCC->JCC_PARCEL      .And. !JCC->(Eof())
					Aadd(aRetorno, Array(10))
					
					aRetorno[Len(aRetorno)][1] := nTipo  // Tipo do Titulo (DP, Adaptacao, etc.)
					aRetorno[Len(aRetorno)][2] := aDiscip[nTipo][i][2]  // Valor do titulo (E1_VALOR)
					aRetorno[Len(aRetorno)][3] := ((nMV_ACMULTA / 100)	* aDiscip[nTipo][i][2])  // Valor da Multa (E1_VLMULTA)
					aRetorno[Len(aRetorno)][4] := ((nMV_TXPER   / 100)	* aDiscip[nTipo][i][2])  // Valor do Juro (E1_VALJUR)
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Tem de ficar aqui pq o desconto por percentual e calculado sobre³
					//³ o valor E1_VALOR                                                ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If !Empty(JB5->JB5_PAGTO1)
						aRetorno[Len(aRetorno)][5] := If(Empty(JB5->JB5_PERC1),JB5->JB5_DESC1,((JB5->JB5_PERC1/100) * aRetorno[Len(aRetorno)][2]))  // Valor do Desconto 1 (E1_DESCON1)
					Else
						aRetorno[Len(aRetorno)][5] := 0
					EndIf
					
					If !Empty(JB5->JB5_PAGTO2)
						aRetorno[Len(aRetorno)][6] := If(Empty(JB5->JB5_PERC2),JB5->JB5_DESC2,((JB5->JB5_PERC2/100) * aRetorno[Len(aRetorno)][2]))  // Valor do Desconto 2 (E1_DESCON2)
					Else
						aRetorno[Len(aRetorno)][6] := 0
					EndIf
					
					If !Empty(JB5->JB5_PAGTO3)
						aRetorno[Len(aRetorno)][7] := If(Empty(JB5->JB5_PERC3),JB5->JB5_DESC3,((JB5->JB5_PERC3/100) * aRetorno[Len(aRetorno)][2]))  // Valor do Desconto 3 (E1_DESCON3)
					Else
						aRetorno[Len(aRetorno)][7] := 0
					EndIf
					
					aRetorno[Len(aRetorno)][8]  := 0  // Valor da Bolsa (E1_VLBOLSA)
					aRetorno[Len(aRetorno)][9]  := 0  // Valor do FIES (E1_VLFIES)
					aRetorno[Len(aRetorno)][10] := aDiscip[nTipo][i][1]  // Codigo da disciplina
					
					JCC->(dbSkip())
				EndDo
			EndIf
		Next i
	EndIf
Next nTipo

RestArea(aAreaAnt)

Return aRetorno

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AcGeraDoc      ³ Autor ³ Marcos Cesar    ³ Data ³ 11/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava os documentos que o aluno deve trazer no Arquivo JC6.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AcGeraDoc(ExpC1,ExpC2)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Numero do RA                                       ³±±
±±³          ³ ExpC2 : Codigo do Curso                                    ³±±
±±³          ³ ExpC3 : Codigo do Curso de origem, para aproveitar doctos  ³±±
±±³          ³         ja entregues pelo aluno qdo este estiver se transf.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo Academico                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AcGeraDoc(cNumRA, cCurso, cCurOri)

Local aAreaAnt  := GetArea()
Local cGrupoDoc := Posicione("JAH",1,xFilial("JAH") + cCurso,"JAH_GRPDOC")
Local cUltItem  := Space(TamSX3("JC6_ITEM")[1])
Local aDocOri	:= {}	// Documentos ja entregues no curso de origem
Local nPos

Default cCurOri := ""

If !Empty(cGrupoDoc)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa o Arquivo Alunos x Documentos (JC6) para obter o nume-³
	//³ ro do proximo item.                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JC6->( dbSetOrder(1) )  // RA + Documento
	JC6->( dbSeek( xFilial("JC6")+cNumRA ) )
	
	While JC6->( !eof() .and. JC6_FILIAL+JC6_NUMRA == xFilial("JC6")+cNumRA )
		cUltItem := JC6->JC6_ITEM
		if JC6->JC6_CODCUR == cCurOri .and. JC6->JC6_STATUS <> "1"
			aAdd( aDocOri, { JC6->JC6_DOC, JC6->JC6_STATUS } )
		endif
		JC6->( dbSkip() )
	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa o Cadastro de Grupos de Documentos (JAK).             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JAK->(dbSetOrder(1))
	JAK->(dbSeek(xFilial("JAK") + cGrupoDoc))
	
	While JAK->( !eof() .and. JAK_FILIAL+JAK_CODIGO == xFilial("JAK")+cGrupoDoc )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa o Arquivo Alunos x Documentos (JC6).                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JC6->( dbSetOrder(2) )  // Curso Vigente + RA + Documento
		if JC6->( !dbSeek( xFilial("JC6") + cCurso + cNumRA + JAK->JAK_CODDOC ) )
			cUltItem := Soma1(cUltItem, TamSX3("JC6_ITEM")[1])
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava o novo documento.                                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			RecLock("JC6", .T.)
			
			JC6->JC6_FILIAL := xFilial("JC6")
			JC6->JC6_NUMRA  := cNumRA
			JC6->JC6_ITEM   := cUltItem
			JC6->JC6_CODCUR := cCurso
			JC6->JC6_DOC    := JAK->JAK_CODDOC
			if ExistBlock('AcDocStat')
				JC6->JC6_STATUS := ExecBlock("AcDocStat",.F.,.F.,{cNumRA,cCurso,JAK->JAK_CODDOC,FunName()})			
			elseif ( nPos := aScan( aDocOri, {|x| x[1] == JC6->JC6_DOC } ) ) > 0
				JC6->JC6_STATUS := aDocOri[nPos,2]
			else
				JC6->JC6_STATUS := "1"  // 1=Pendente;2=Ok;3=Nao requerido
			endif
			
			JC6->( MsUnLock() )
		EndIf
		
		JAK->(dbSkip())
	EndDo
EndIf

RestArea(aAreaAnt)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACNivSec º Autor ³ Gustavo Henrique   º Data ³  28/07/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Verifica se o nivel do usuario eh o identificado no        º±±
±±º          ³ parametro MV_ACNVSEC ou se o usuario eh coordenador do     º±±
±±º          ³ curso passado como parametro.                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPC1 - Codigo do curso padrao.                            º±±
±±º          ³ EXPC2 - Codigo do curso vigente.                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACNivSec( cCurso, cCodCur )

static aPerUsu

local lRet   := .F.
local aRet   := {}
local nNVSec := GetMV( "MV_ACNVSEC" )
local nNivel := 0
local nPos   := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se o parametro estiver com conteudo zero, nao deve executar a verificacao do nivel do usuario ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if nNVSec == 0
	Return( .T. )
endif

PswOrder(1)
PswSeek(__cUserID)
aRet   := PswRet()
nPos   := aScan( aRet[3], { |x| Val( SubStr( x, 1, 2 ) ) == nModulo } )
nNivel := Val( SubStr( aRet[3,nPos], 3, 1 ) )

if nNivel # 9 .And. nNivel # nNVSec .And. nNVSec # 0
	
	if aPerUsu # NIL
		nPos := 0
		if ! Empty( cCurso )
			nPos := aScan( aPerUsu, { |x| x[1] == cCurso .and. x[3] == aRet[1,1] } )
		elseif ! Empty( cCodCur )
			nPos := aScan( aPerUsu, { |x| x[2] == cCodCur .and. x[3] == aRet[1,1] } )
		endif
		lRet := ( nPos # 0 )
	else
		aPerUsu := {}
	endif
	
	if ! lRet
		
		if ! Empty( cCurso )
			
			JAF->( dbSetOrder( 1 ) )
			JAH->( dbSetOrder( 4 ) )
			JAJ->( dbSetOrder( 1 ) )
			
			if JAF->( dbSeek( xFilial( "JAF" ) + cCurso ) )
				
				JAH->( dbSeek( xFilial( "JAH" ) + cCurso + JAF->JAF_VERSAO ) )
				
				do while JAH->( ! EoF() .And. JAH_FILIAL + JAH_CURSO + JAH_VERSAO == xFilial( "JAH" ) + cCurso + JAF->JAF_VERSAO )
					
					JAJ->( dbSeek( xFilial( "JAJ" ) + JAH->JAH_CODIGO ) )
					
					do while JAJ->( ! EoF() .And. JAJ_FILIAL + JAJ_CODCUR == xFilial( "JAJ" ) + JAH->JAH_CODIGO )
						
						if JAJ->JAJ_USUA == aRet[1,1]
							AAdd( aPerUsu, { cCurso, JAH->JAH_CODIGO, aRet[1,1] } )
							lRet := .T.
							exit
						endif
						
						JAJ->( dbSkip() )
						
					enddo
					
					JAH->( dbSkip() )
					
				enddo
				
			endif
			
		elseif ! Empty( cCodCur )
			
			JAJ->( dbSetOrder( 1 ) )
			JAH->( dbSetOrder( 1 ) )
			
			JAH->( dbSeek( xFilial( "JAH" ) + cCodCur ) )
			
			do while JAH->( ! EoF() .And. JAH_FILIAL + JAH_CODIGO == xFilial( "JAH" ) + cCodCur )
				
				JAJ->( dbSeek( xFilial( "JAJ" ) + JAH->JAH_CODIGO ) )
				
				do while JAJ->( ! EoF() .And. JAJ_FILIAL + JAJ_CODCUR == xFilial( "JAJ" ) + JAH->JAH_CODIGO )
					
					if JAJ->JAJ_USUA == aRet[1,1]
						AAdd( aPerUsu, { JAH->JAH_CURSO, JAH->JAH_CODIGO, aRet[1,1] } )
						lRet := .T.
						exit
					endif
					
					JAJ->( dbSkip() )
					
				enddo
				
				JAH->( dbSkip() )
				
			enddo
			
		endif
		
	endif
	
else
	
	lRet := .T.
	
endif

if ! lRet
	Aviso( STR0051, STR0052, { "Ok" } )
endif

Return( lRet )



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao	  ³ ACDescUsu ³ Autor ³ Gustavo Henrique      ³ Data ³ 29/07/03  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao ³ Retornar a descricao do usuario digitado na MsGetDados       |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe	  ³ ACDescUsu()       					    				     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros³ EXPC1 - Nome do campo referente ao codigo do usuario.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		  ³ Gestao Educacional - Gatilhos SX7						  	 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACDescUsu( cCampo )

local nPCodUsu	:= GDFieldPos(cCampo)

if !Empty(aCols[n,nPCodUsu])
	PswOrder(1)
	if PswSeek(aCols[n,nPCodUsu])
		Return(PswRet(1)[1,2])	// Retorna o nome do usuario atual.
	endif
endif

Return ""


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao	  ³ ACDecret  ³ Autor ³ Edney Souza           ³ Data ³ 15/08/03  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao ³ Retornar o Reconhecimento último do MEC do curso indicado    |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe	  ³ ACDecret(cExp1,[dExp2],cExp3)   				             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros³ cExp1: Código do curso padrão                                ³±±
±±³           ³ dExp2: Data de referência da pesquisa, para trazer um decreto³±±
±±³           ³ posterior por exemplo. Padrão: dDataBase       				 ³±±
±±³			  |	cExp3: Unidade do Curso Vigente. 							 ³±±
±±³			  |	Padrao:Space(Len(TamSX3("JA3_CODLOC")[1]))                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		  ³ Gestao Educacional - Requerimentos						     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACDecret( cCurPad, dData, cUnidad )

Local cDecreto := Space(TamSx3("JCF_MEMO3")[1])

Default dData := dDataBase
Default cUnidad := Space(TamSX3("JA3_CODLOC")[1])

If Empty(dData)
	dData := dDataBase
EndIf

JCF->(dbSetOrder(1))

if JCF->( FieldPos("JCF_UNIDAD") ) > 0
	if JCF->(dbSeek(xFilial("JCF")+cCurPad+cUnidad))
		While xFilial("JCF") == JCF->JCF_FILIAL .and. cCurPad == JCF->JCF_CURSO .and. cUnidad == JCF->JCF_UNIDAD .and. JCF->JCF_DATA1 <= dData .and. ! JCF->(Eof())
			cDecreto := JCF->JCF_MEMO3
			JCF->(dbSkip())
		EndDo
	else
		if JCF->(dbSeek(xFilial("JCF")+cCurPad+Space(len(cUnidad))))
			While xFilial("JCF") == JCF->JCF_FILIAL .and. cCurPad == JCF->JCF_CURSO .and. Space(len(cUnidad)) == JCF->JCF_UNIDAD .and. JCF->JCF_DATA1 <= dData .and. ! JCF->(Eof())
				cDecreto := JCF->JCF_MEMO3
				JCF->(dbSkip())
			EndDo
		endif
	endif
else
	JCF->(dbSeek(xFilial("JCF")+cCurPad))
	While xFilial("JCF") == JCF->JCF_FILIAL .and. cCurPad == JCF->JCF_CURSO .and. JCF->JCF_DATA1 <= dData .and. ! JCF->(Eof())
		cDecreto := JCF->JCF_MEMO3
		JCF->(dbSkip())
	EndDo
endif

Return cDecreto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACTitOutRA º Autor ³ Gustavo Henrique   º Data ³  28/08/03 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Verifica os titulos em atraso para um CPF de um numero de  º±±
±±º          ³ RA, se o parametro MV_ACOUTRA estiver como T               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional - Baixa de titulo de matricula          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACTitOutRA( cNumRA )
local aAreaJA2	:= JA2->( GetArea() )
local aAreaSE1	:= SE1->( GetArea() )
local oDlgTit
local oListTit
local cListTit  := ""
local aNumRA	:= {}	// RA's no mesmo CPF
local aListTit  := {}	// Lista de titulos em atraso
local nLenRA	:= 0	// Tamanho do vetor com o numero dos RA's
local nInd      := 0

default cNumRA := ""

if aPrefixo == nil
	aPrefixo	:= ACPrefixo()
endif

if !Empty( cNumRA )
	JA2->( dbSetOrder( 1 ) )
	JA2->( dbSeek( xFilial( "JA2" ) + cNumRA ) )
	
	cNumCPF := JA2->JA2_CPF
	
	JA2->( dbSetOrder( 2 ) )
	JA2->( dbSeek( xFilial( "JA2" ) + cNumCPF ) )
	
	while JA2->( ! EoF() .and. JA2_FILIAL + JA2_CPF == xFilial( "JA2" ) + cNumCPF )
		
		if JA2->JA2_NUMRA <> cNumRA
			AAdd( aNumRA, JA2->JA2_NUMRA )
		endif
		
		JA2->( dbSkip() )
		
	end
	
	nLenRA := Len( aNumRA )
	
	if nLenRA > 0
		
		for nInd := 1 to nLenRA
			
			SE1->( dbSetOrder(18) )		// Ordem: RA + Vencimento + Prefixo
			SE1->( dbSeek( xFilial( "SE1" ) + aNumRA[ nInd ] ) )
			
			while SE1->( ! EoF() .and. E1_FILIAL + E1_NUMRA == xFilial( "SE1" ) + aNumRA[ nInd ] )
				
				if dDataBase > SE1->E1_VENCREA .and. SE1->E1_SALDO > 0
					
					AAdd( aListTit,	{	RTrim( SE1->E1_NUMRA ) + " - " + SubStr( Posicione( "JA2", 1, xFilial("JA2") + SE1->E1_NUMRA, "JA2_NOME" ),1,40),;
					SE1->E1_VENCTO,;
					Transform( SE1->E1_VALOR, "@E 9,999,999.99" ),;
					Transform( SE1->E1_SALDO, "@E 9,999,999.99" ),;
					SE1->E1_NUM,;
					SE1->E1_PARCELA,;
					SE1->E1_PREFIXO,;
					SE1->E1_TIPO } )
					
				endif
				
				SE1->( dbSkip() )
				
			end
			
		next nInd
		
		if len( aListTit ) > 0
			
			JA2->( dbSetOrder( 1 ) )
			JA2->( dbSeek( xFilial( "JA2" ) + cNumRA ) )
			
			// Titulos em atraso para o CPF
			DEFINE MSDIALOG oDlgTit TITLE STR0055 + AllTrim( JA2->JA2_CPF ) FROM 50,50 TO 300,800 PIXEL
			
			// RA, Vencimento, Valor, Saldo, Titulo, Parcela, Prefixo, Tipo
			@ 5, 5 LISTBOX oListTit VAR cListTit FIELDS HEADER STR0056, STR0057, STR0058, STR0059, STR0060, STR0061, STR0062, STR0063 SIZE 365, 105 NOSCROLL OF oDlgTit PIXEL
			
			oListTit:SetArray( aListTit )
			oListTit:bLine := { || {	aListTit[oListTit:nAt][1],;	// Numero do RA
			aListTit[oListTit:nAt][2],;	// Vencimento
			aListTit[oListTit:nAt][3],;	// Valor
			aListTit[oListTit:nAt][4],;	// Saldo
			aListTit[oListTit:nAt][5],;	// Numero
			aListTit[oListTit:nAt][6],;	// Parcela
			aListTit[oListTit:nAt][7],;	// Prefixo
			aListTit[oListTit:nAt][8] } }	// Tipo
			
			DEFINE 	SBUTTON FROM	112, 343;		// Coordenadas de posicionamento
			TYPE    		1		;		// Tipo do botao - Confirmacao
			ENABLE OF 		oDlgTit	;		// Janela a qual pertence
			ACTION 			oDlgTit:End()	// Acao a ser executada
			
			ACTIVATE MSDIALOG oDlgTit CENTER
			
		endif
		
	endif
	
	JA2->( RestArea(aAreaJA2) )
	SE1->( RestArea(aAreaSE1) )
	
endif

Return( .T. )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACHoras   ºAutor  ³Rafael Rodrigues    º Data ³  26/Set/03  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Calcula horas de aula efetivas num intervalo de horas, de   º±±
±±º          ³acordo com o tipo de horas do curso informado.              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAlteração ³Melhoria para verificar se Hora Aula/Relogio utilizado eh   º±±
±±º          |por curso padrão,ou por periodo letivo do curso vigente     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACHoras( cCodCur, cHora1, cHora2, lAdic,cPerlet, cHabili )
Local nRet	:= 0
Local nHora	:= 0
Local nHora1, nHora2
Local lTpHrAula := JAR->( FieldPos("JAR_TIPHOR") ) > 0 //Verifica se existe o campo na base hora aula por periodo.
Local lTpPadr	:= .F.	// utilizar tipo hora aula do curso padrao
                
Default lAdic := .F.         
Default cPerlet := Space(TAMSX3("JBE_PERLET")[1])
Default cHabili := Space(TAMSX3("JBE_HABILI")[1])
               
If lTpHrAula
	//Posiciona no periodo letivo
	JAR->(DBSetOrder(1)) //JAR_FILIAL, JAR_CODCUR, JAR_PERLET, JAR_HABILI, R_E_C_N_O_, D_E_L_E_T_
	If JAR->(DBSeek(xFilial("JAR") + cCodCur + cPerlet + cHabili ))
		If !Empty(JAR->JAR_TIPHOR) 
			//considerar hora aula por periodo letivo
			nHora := if( JAR->JAR_TIPHOR == "1", JAR->JAR_HRAULA, 60 )
		Else      
			//considerar hora aula por curso padrao
			lTpPadr := .T.
		EndIf
	Else                                           
		//considerar hora aula por curso padrao
		lTpPadr := .T.
	EndIf
Else
	//considerar hora aula por curso padrao
	lTpPadr := .T.
EndIf

If lTpPadr
	nHora := if( Posicione("JAF",1,xFilial("JAF")+Posicione("JAH",1,xFilial("JAH")+cCodCur,"JAH_CURSO")+JAH->JAH_VERSAO,"JAF_TIPHOR") == "1", GetMv("MV_ACHAULA"), 60 )
EndIf 

nHora1 := ( Val(Subs(cHora1,1,2)) * 60 ) + Val(Subs(cHora1,4,2))
nHora2 := ( Val(Subs(cHora2,1,2)) * 60 ) + Val(Subs(cHora2,4,2))

if lAdic
	nHora1 := Max( nHora1, GetMV("MV_INIHNOT") * GetMV("MV_MINHNOT") )
endif

if nHora2 > nHora1
	nRet := ( nHora2 - nHora1 ) / nHora
endif

Return nRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACEquiv   ºAutor  ³Rafael Rodrigues    º Data ³  29/Out/03  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se o aluno cursou e foi aprovado em alguma discip. º±±
±±º          ³equivalente aa passada como parametro.                      º±±
±±º          ³                                                            º±±
±±º          ³O segundo parametro pode ser passado por referencia para    º±±
±±º          ³ser alimentado com o codigo da equivalencia cursada.        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Eduardo Souza³27/01/06³89111 ³ Contemplacao componentes curriculares   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Karen honda³04/04/07³ 106146 ³ Receber referencia como novo parametro  ³±±
±±³ cDisEqv, para armazenar o codigo da disciplina equivalente			  ³±±		
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
*/
Function ACEquiv( cNumRA, cCodDis, lCursando, lAprovado, lReprovado, lExec,cDisEqv )

Local cArea		:= if( Empty( Alias() ), "JA2", Alias() )
Local cQuery    := ""

Local lRet		:= .F.
Local lEqvJGX	:= TCCanOpen(RetSQLName("JGX")) .and. JGX->( FieldPos( "JGX_CODDIS" ) # 0 )
Local lEqvComp	:= TCCanOpen(RetSQLName("JHZ")) //Verifica se componentes curriculares esta ativo
Local aDisEqv	:= {}
Local nCount    := 0

Default lCursando	:= .F.
Default lAprovado	:= .T.
Default lReprovado	:= .F.
Default lExec		:= .T.	//Determina se esta funcao deve ser executada inteiramente ou nao (somente para componentes curriculares
Default cDisEqv  	:= ""  //Variavel de Referencia. Armazena o codigo da disciplina equivalente.

If lEqvComp	.And. lExec
	Return AcEqvComp( cNumRA, cCodDis, lCursando, lAprovado, lReprovado )	//Se existir a tratativa de componente curricular, chama funcao para verificacoes especificas
Endif
// Verifica equivalencias gerais das disciplinas
cQuery := "Select Distinct JC7_DISCIP "
cQuery += "From "
cQuery += RetSQLName("JBE")+" JBE, "
cQuery += RetSQLName("JC7")+" JC7, "
cQuery += RetSQLName("JC8")+" JC8, "
cQuery += RetSQLName("JAH")+" JAH "
cQuery += "Where "
cQuery += "    JBE_FILIAL = '"+xFilial("JBE")+"' "
cQuery += "and JC7_FILIAL = '"+xFilial("JC7")+"' "
cQuery += "and JC8_FILIAL = '"+xFilial("JC8")+"' "
cQuery += "and JAH_FILIAL = '"+xFilial("JAH")+"' "
cQuery += "and JBE.D_E_L_E_T_ <> '*' "
cQuery += "and JC7.D_E_L_E_T_ <> '*' "
cQuery += "and JC8.D_E_L_E_T_ <> '*' "
cQuery += "and JAH.D_E_L_E_T_ <> '*' "
cQuery += "and JBE_NUMRA  = '"+cNumRA+"' "
cQuery += "and JC7_NUMRA  = '"+cNumRA+"' "
cQuery += "and JC8_DISC1  = '"+cCodDis+"' "
cQuery += "and JC8_TIPO in ('1', '2') "
if lAprovado .and. lReprovado .and. lCursando
	cQuery += "and JC7_SITUAC in ('1', '2', '3', '4', '5', '6', '8') "
elseif lAprovado .and. lReprovado
	cQuery += "and JC7_SITUAC in ('2','3', '4', '5','8') "
elseif lAprovado .and. lCursando
	cQuery += "and JC7_SITUAC in ('1', '2', '6', '8') "
elseif lCursando .and. lReprovado
	cQuery += "and JC7_SITUAC in ('1', '3', '4', '5', '6') "
elseif lAprovado
	cQuery += "and JC7_SITUAC in ('2', '8') "
elseif lCursando
	cQuery += "and JC7_SITUAC in ('1', '6') "
elseif lReprovado
	cQuery += "and JC7_SITUAC in ('3', '4', '5') "
else // false nos tres parametros
	cQuery += "and JC7_SITUAC not in ('1', '2', '3', '4', '5', '6', '8') "
endif
cQuery += "and ( '"+DtoS(dDataBase)+"' Between JC8_DATA1 and JC8_DATA2 or ( JC8_DATA2 = '        ' and JBE_DTMATR >= JC8_DATA1 )  or JC7_SITDIS in ('001','002','006') ) "
cQuery += "and JC8_CURSO  in (JAH_CURSO , '      ') "
// Quando o campo JAR_VERSAO estiver em uso a versao a ser comparada é a que esta informada na JAR
if !lJARVer
	cQuery += "and JC8_VERSAO in (JAH_VERSAO, '   ') "
else
	cQuery += "and JC8_VERSAO in ((SELECT JAR_VERSAO FROM "+RetSqlName("JAR")+" JAR "
	cQuery += " 				   WHERE JAR.JAR_FILIAL = '"+xFilial("JAR")+"' "
	cQuery += "					     AND JAR.D_E_L_E_T_ = ' ' "
	cQuery += "	 		   		     AND JAR.JAR_CODCUR = JBE.JBE_CODCUR "
	cQuery += "   					 AND JAR.JAR_PERLET = JBE.JBE_PERLET "
	cQuery += "   					 AND JAR.JAR_HABILI = JBE.JBE_HABILI), '   ') "
endif
cQuery += "and JC7_DISCIP = JC8_DISC2 "
cQuery += "and JBE_NUMRA  = JC7_NUMRA "
cQuery += "and JBE_CODCUR = JC7_CODCUR "
cQuery += "and JBE_PERLET = JC7_PERLET "
cQuery += "and JBE_TURMA  = JC7_TURMA "
cQuery += "and JBE_CODCUR = JAH_CODIGO "
cQuery += "and JC7_CODCUR = JAH_CODIGO "

cQuery += "Union "

cQuery += "Select Distinct JC7_DISCIP "
cQuery += "From "
cQuery += RetSQLName("JBE")+" JBE, "
cQuery += RetSQLName("JC7")+" JC7, "
cQuery += RetSQLName("JC8")+" JC8, "
cQuery += RetSQLName("JAH")+" JAH "
cQuery += "Where "
cQuery += "    JBE_FILIAL = '"+xFilial("JBE")+"' "
cQuery += "and JC7_FILIAL = '"+xFilial("JC7")+"' "
cQuery += "and JC8_FILIAL = '"+xFilial("JC8")+"' "
cQuery += "and JAH_FILIAL = '"+xFilial("JAH")+"' "
cQuery += "and JBE.D_E_L_E_T_ <> '*' "
cQuery += "and JC7.D_E_L_E_T_ <> '*' "
cQuery += "and JC8.D_E_L_E_T_ <> '*' "
cQuery += "and JAH.D_E_L_E_T_ <> '*' "
cQuery += "and JBE_NUMRA  = '"+cNumRA+"' "
cQuery += "and JC7_NUMRA  = '"+cNumRA+"' "
cQuery += "and JC8_DISC2  = '"+cCodDis+"' "
cQuery += "and JC8_TIPO in ('1') "
if lAprovado .and. lReprovado .and. lCursando
	cQuery += "and JC7_SITUAC in ('1', '2', '3', '4', '5', '6', '8') "
elseif lAprovado .and. lReprovado
	cQuery += "and JC7_SITUAC in ('2','3', '4', '5','8') "
elseif lAprovado .and. lCursando
	cQuery += "and JC7_SITUAC in ('1', '2', '6', '8') "
elseif lCursando .and. lReprovado
	cQuery += "and JC7_SITUAC in ('1', '3', '4', '5', '6') "
elseif lAprovado
	cQuery += "and JC7_SITUAC in ('2', '8') "
elseif lCursando
	cQuery += "and JC7_SITUAC in ('1', '6') "
elseif lReprovado
	cQuery += "and JC7_SITUAC in ('3', '4', '5') "
else // false nos tres parametros
	cQuery += "and JC7_SITUAC not in ('1', '2', '3', '4', '5', '6', '8') "
endif
cQuery += "and ( '"+DtoS(dDataBase)+"' Between JC8_DATA1 and JC8_DATA2 or ( JC8_DATA2 = '        ' and JBE_DTMATR >= JC8_DATA1 )  or JC7_SITDIS in ('001','002','006') ) "
cQuery += "and JC8_CURSO  in (JAH_CURSO , '      ') "
// Quando o campo JAR_VERSAO estiver em uso a versao a ser comparada é a que esta informada na JAR
if !lJARVer
	cQuery += "and JC8_VERSAO in (JAH_VERSAO, '   ') "
else
	cQuery += "and JC8_VERSAO in ((SELECT JAR_VERSAO FROM "+RetSqlName("JAR")+" JAR "
	cQuery += " 				   WHERE JAR.JAR_FILIAL = '"+xFilial("JAR")+"' "
	cQuery += "					     AND JAR.D_E_L_E_T_ = ' ' "
	cQuery += "	 		   		     AND JAR.JAR_CODCUR = JBE.JBE_CODCUR "
	cQuery += "   					 AND JAR.JAR_PERLET = JBE.JBE_PERLET "
	cQuery += "   					 AND JAR.JAR_HABILI = JBE.JBE_HABILI), '   ') "
endif
cQuery += "and JC7_DISCIP = JC8_DISC1 "
cQuery += "and JBE_NUMRA  = JC7_NUMRA "
cQuery += "and JBE_CODCUR = JC7_CODCUR "
cQuery += "and JBE_PERLET = JC7_PERLET "
cQuery += "and JBE_TURMA  = JC7_TURMA "
cQuery += "and JBE_CODCUR = JAH_CODIGO "
cQuery += "and JC7_CODCUR = JAH_CODIGO "

// Verifica equivalencias especificas no curso do aluno do tipo 1=Normal
if lEqvJGX
	
	cQuery += "UNION "
	
	cQuery += "SELECT DISTINCT JC7_DISCIP "
	cQuery += "FROM "
	
	cQuery += RetSQLName("JBE")+" JBE, "
	cQuery += RetSQLName("JC7")+" JC7, "
	cQuery += RetSQLName("JGX")+" JGX, "
	cQuery += RetSQLName("JAH")+" JAH "
	
	cQuery += "WHERE "
	cQuery += "    JBE_FILIAL = '"+xFilial("JBE")+"' "
	cQuery += "and JC7_FILIAL = '"+xFilial("JC7")+"' "
	cQuery += "and JGX_FILIAL = '"+xFilial("JGX")+"' "
	cQuery += "and JAH_FILIAL = '"+xFilial("JAH")+"' "
	cQuery += "and JBE_NUMRA  = '"+cNumRA+"' "
	cQuery += "and JC7_NUMRA  = '"+cNumRA+"' "
	cQuery += "and JGX_NUMRA  = '"+cNumRA+"' "
	cQuery += "and JGX_CODDIS = '"+cCodDis+"' "
	cQuery += "and JGX_TIPO   = '1' "		// Normal
	if lAprovado .and. lReprovado .and. lCursando
		cQuery += "and JC7_SITUAC in ('1', '2', '3', '4', '5', '6', '8') "
	elseif lAprovado .and. lReprovado
		cQuery += "and JC7_SITUAC in ('2','3', '4', '5','8') "
	elseif lAprovado .and. lCursando
		cQuery += "and JC7_SITUAC in ('1', '2', '6', '8') "
	elseif lCursando .and. lReprovado
		cQuery += "and JC7_SITUAC in ('1', '3', '4', '5', '6') "
	elseif lAprovado
		cQuery += "and JC7_SITUAC in ('2', '8') "
	elseif lCursando
		cQuery += "and JC7_SITUAC in ('1', '6') "
	elseif lReprovado
		cQuery += "and JC7_SITUAC in ('3', '4', '5') "
	else // false nos tres parametros
		cQuery += "and JC7_SITUAC not in ('1', '2', '3', '4', '5', '6', '8') "
	endif
	cQuery += "and JC7_DISCIP = JGX_DISEQV "
	cQuery += "and JBE_NUMRA  = JC7_NUMRA "
	cQuery += "and JBE_CODCUR = JC7_CODCUR "
	cQuery += "and JBE_PERLET = JC7_PERLET "
	cQuery += "and JBE_TURMA  = JC7_TURMA "
	cQuery += "and JBE_CODCUR = JAH_CODIGO "
	cQuery += "and JC7_CODCUR = JAH_CODIGO "
	cQuery += "and JGX_CURSO  = JAH_CURSO "
	// Quando o campo JAR_VERSAO estiver em uso a versao a ser comparada é a que esta informada na JAR
	if !lJARVer
			cQuery += "and JGX_VERSAO = JAH_VERSAO " 
	else
		cQuery += "and JGX_VERSAO = (SELECT JAR_VERSAO FROM "+RetSqlName("JAR")+" JAR "
		cQuery += " 				   WHERE JAR.JAR_FILIAL = '"+xFilial("JAR")+"' "
		cQuery += "					     AND JAR.D_E_L_E_T_ = ' ' "
		cQuery += "	 		   		     AND JAR.JAR_CODCUR = JBE.JBE_CODCUR "
		cQuery += "   					 AND JAR.JAR_PERLET = JBE.JBE_PERLET "
		cQuery += "   					 AND JAR.JAR_HABILI = JBE.JBE_HABILI) "
	endif
	cQuery += "and JBE.D_E_L_E_T_ <> '*' "
	cQuery += "and JC7.D_E_L_E_T_ <> '*' "
	cQuery += "and JGX.D_E_L_E_T_ <> '*' "
	cQuery += "and JAH.D_E_L_E_T_ <> '*' "
	
	cQuery := ChangeQuery( cQuery )
	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRYEQV", .F., .T.)
	
	if QRYEQV->( eof() )
		
		QRYEQV->( dbCloseArea() )
		
		dbSelectArea( cArea )
		
		// Primeiro procura as equivalencias cursadas da disciplina origem, nos status cursando, aprovadas ou reprovadas
		cQuery := "SELECT JGX.JGX_NUMRA, JGX.JGX_CURSO, JGX.JGX_VERSAO, JGX.JGX_CODDIS, COUNT(JGX.JGX_DISEQV) TOTCUR "
		cQuery += "FROM "
		
		cQuery += RetSQLName("JBE")+" JBE, "
		cQuery += RetSQLName("JC7")+" JC7, "
		cQuery += RetSQLName("JGX")+" JGX, "
		cQuery += RetSQLName("JAH")+" JAH "
		
		cQuery += "WHERE "
		cQuery += "    JBE_FILIAL = '"+xFilial("JBE")+"' "
		cQuery += "and JC7_FILIAL = '"+xFilial("JC7")+"' "
		cQuery += "and JGX_FILIAL = '"+xFilial("JGX")+"' "
		cQuery += "and JAH_FILIAL = '"+xFilial("JAH")+"' "
		cQuery += "and JBE_NUMRA  = '"+cNumRA+"' "
		cQuery += "and JC7_NUMRA  = '"+cNumRA+"' "
		cQuery += "and JGX_NUMRA  = '"+cNumRA+"' "
		cQuery += "and JGX_CODDIS = '"+cCodDis+"' "
		cQuery += "and JGX_TIPO   = '2' "		// Normal
		if lAprovado .and. lReprovado .and. lCursando
			cQuery += "and JC7_SITUAC in ('1', '2', '3', '4', '5', '6', '8') "
		elseif lAprovado .and. lReprovado
			cQuery += "and JC7_SITUAC in ('2','3', '4', '5','8') "
		elseif lAprovado .and. lCursando
			cQuery += "and JC7_SITUAC in ('1', '2', '6', '8') "
		elseif lCursando .and. lReprovado
			cQuery += "and JC7_SITUAC in ('1', '3', '4', '5', '6') "
		elseif lAprovado
			cQuery += "and JC7_SITUAC in ('2', '8') "
		elseif lCursando
			cQuery += "and JC7_SITUAC in ('1', '6') "
		elseif lReprovado
			cQuery += "and JC7_SITUAC in ('3', '4', '5') "
		else // false nos tres parametros
			cQuery += "and JC7_SITUAC not in ('1', '2', '3', '4', '5', '6', '8') "
		endif
		cQuery += "and JC7_DISCIP = JGX_DISEQV "
		cQuery += "and JBE_NUMRA  = JC7_NUMRA "
		cQuery += "and JBE_CODCUR = JC7_CODCUR "
		cQuery += "and JBE_PERLET = JC7_PERLET "
		cQuery += "and JBE_TURMA  = JC7_TURMA "
		cQuery += "and JBE_CODCUR = JAH_CODIGO "
		cQuery += "and JC7_CODCUR = JAH_CODIGO "
		cQuery += "and JGX_CURSO  = JAH_CURSO "
		// Quando o campo JAR_VERSAO estiver em uso a versao a ser comparada é a que esta informada na JAR
		if !lJARVer
			cQuery += "and JGX_VERSAO = JAH_VERSAO " 
		else
			cQuery += "and JGX_VERSAO = (SELECT JAR_VERSAO FROM "+RetSqlName("JAR")+" JAR "
			cQuery += " 				   WHERE JAR.JAR_FILIAL = '"+xFilial("JAR")+"' "
			cQuery += "					     AND JAR.D_E_L_E_T_ = ' ' "
			cQuery += "	 		   		     AND JAR.JAR_CODCUR = JBE.JBE_CODCUR "
			cQuery += "   					 AND JAR.JAR_PERLET = JBE.JBE_PERLET "
			cQuery += "   					 AND JAR.JAR_HABILI = JBE.JBE_HABILI) "
		endif
		cQuery += "and JBE.D_E_L_E_T_ <> '*' "
		cQuery += "and JC7.D_E_L_E_T_ <> '*' "
		cQuery += "and JGX.D_E_L_E_T_ <> '*' "
		cQuery += "and JAH.D_E_L_E_T_ <> '*' "
		cQuery += "GROUP BY JGX.JGX_NUMRA, JGX.JGX_CURSO, JGX.JGX_VERSAO, JGX.JGX_CODDIS "
		
		cQuery := ChangeQuery( cQuery )
		
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRYEQV", .F., .T.)
		
		// Depois verifica todas as equivalencias cadastradas para o aluno do tipo 2=Soma referente a disciplina de origem
		cQuery := " SELECT JGX_NUMRA, JGX_CURSO, JGX_VERSAO, JGX_CODDIS, COUNT(JGX_DISEQV) TOTEQV "
		cQuery += " FROM " + RetSQLName( "JGX" )
		cQuery += " WHERE "
		cQuery += " JGX_FILIAL = '" + xFilial("JGX") + "' AND "
		cQuery += " JGX_NUMRA  = '" + cNumRA         + "' AND "
		cQuery += " JGX_CODDIS = '" + cCodDis		+ "' AND "
		cQuery += " JGX_TIPO   = '2' AND "	// Tipo de equivalencia igual a 2=Soma
		cQuery += " D_E_L_E_T_ = ' ' "
		cQuery += " GROUP BY JGX_NUMRA, JGX_CURSO, JGX_VERSAO, JGX_CODDIS "
		
		cQuery := ChangeQuery( cQuery )
		
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRYEQV2", .F., .T.)
		QRYEQV2->( dbEval( { || AAdd( aDisEqv, { JGX_NUMRA, JGX_CURSO, JGX_VERSAO, JGX_CODDIS, TOTEQV } ) } ) )
		QRYEQV2->( dbCloseArea() )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o aluno esta cursando, foi aprovado ou reprovado nas equivalencias que somadas ³
		//³ garantem a conclusao da disciplina de origem.                                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		do while QRYEQV->( ! EoF() )
			
			nPosEqv := aScan( aDisEqv, { |x| x[1]+x[2]+x[3]+x[4] == QRYEQV->( JGX_NUMRA + JGX_CURSO + JGX_VERSAO + JGX_CODDIS ) } )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se o total de disciplinas cursadas for igual ao total de disciplinas equivalente do tipo 2=soma, considera cursada a ³
			//³ disciplina de origem a partir das equivalentes.                                                                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if nPosEqv # 0
				lRet := aDisEqv[nPosEqv,5] # 0 .and. QRYEQV->TOTCUR # 0 .and. QRYEQV->TOTCUR == aDisEqv[nPosEqv,5]
				If lRet
					cDisEqv := aDisEqv[nPosEqv,4]
				EndIf	
			endif
			
			QRYEQV->( dbSkip() )
			
		enddo
		
	else
		cDisEqv := QRYEQV->JC7_DISCIP
		lRet := .T.
		
	endif
	
else
	
	cQuery := ChangeQuery( cQuery )
	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRYEQV", .F., .T.)
	
	lRet := QRYEQV->( ! EoF() )
	
endif

QRYEQV->( dbCloseArea() )


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se a disciplina do tipo 3 ( soma da Disc 1 equivale a Disc 2 )³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !lRet
	
	cQuery := "Select Distinct JC7_DISCIP, "
	cQuery += "      (SELECT COUNT(*) QTD "
	cQuery += "         FROM "+RetSQLName("JC8")+" JC8A "
	cQuery += "        WHERE JC8A.JC8_FILIAL = JC8.JC8_FILIAL "
	cQuery += "          AND JC8A.JC8_DISC2 = JC8.JC8_DISC2 "
	cQuery += "          AND ( (JC8A.JC8_CURSO = JAH.JAH_CURSO AND JC8A.JC8_VERSAO = JAH.JAH_VERSAO) OR (JC8A.JC8_CURSO = '     ' AND JC8A.JC8_VERSAO = '   ' ) ) "
	cQuery += "          AND JC8A.JC8_TIPO = JC8.JC8_TIPO "
	cQuery += "          AND '"+DtoS(dDataBase)+"' BETWEEN JC8A.JC8_DATA1 AND JC8A.JC8_DATA2 "
	cQuery += "          AND JC8A.D_E_L_E_T_ = ' ') QTDEQV "
	cQuery += "From "
	cQuery += RetSQLName("JBE")+" JBE, "
	cQuery += RetSQLName("JC7")+" JC7, "
	cQuery += RetSQLName("JC8")+" JC8, "
	cQuery += RetSQLName("JAH")+" JAH "
	cQuery += "Where "
	cQuery += "    JBE_FILIAL = '"+xFilial("JBE")+"' "
	cQuery += "and JC7_FILIAL = '"+xFilial("JC7")+"' "
	cQuery += "and JC8.JC8_FILIAL = '"+xFilial("JC8")+"' "
	cQuery += "and JAH_FILIAL = '"+xFilial("JAH")+"' "
	cQuery += "and JBE_NUMRA  = '"+cNumRA+"' "
	cQuery += "and JC7_NUMRA  = '"+cNumRA+"' "
	cQuery += "and JC8.JC8_DISC2  = '"+cCodDis+"' "
	cQuery += "and JC8.JC8_TIPO = '3' " //Equivalencia do tipo Soma das DISC 1 equivale a DISC 2
	if lAprovado .and. lReprovado .and. lCursando
		cQuery += "and JC7_SITUAC in ('1', '2', '3', '4', '5', '6', '8') "
	elseif lAprovado .and. lReprovado
		cQuery += "and JC7_SITUAC in ('2','3', '4', '5','8') "
	elseif lAprovado .and. lCursando
		cQuery += "and JC7_SITUAC in ('1', '2', '6', '8') "
	elseif lCursando .and. lReprovado
		cQuery += "and JC7_SITUAC in ('1', '3', '4', '5', '6') "
	elseif lAprovado
		cQuery += "and JC7_SITUAC in ('2', '8') "
	elseif lCursando
		cQuery += "and JC7_SITUAC in ('1', '6') "
	elseif lReprovado
		cQuery += "and JC7_SITUAC in ('3', '4', '5') "
	else // false nos tres parametros
		cQuery += "and JC7_SITUAC not in ('1', '2', '3', '4', '5', '6', '8') "
	endif
	cQuery += "and ( '"+DtoS(dDataBase)+"' Between JC8.JC8_DATA1 and JC8.JC8_DATA2 or JC7_SITDIS in ('001','002','006') ) "
	cQuery += "and JC8.JC8_CURSO  in (JAH_CURSO , '      ') "
	// Quando o campo JAR_VERSAO estiver em uso a versao a ser comparada é a que esta informada na JAR
	if !lJARVer
		cQuery += "and JC8.JC8_VERSAO in (JAH_VERSAO, '   ') "
	else
		cQuery += "and JC8.JC8_VERSAO in ((SELECT JAR_VERSAO FROM "+RetSqlName("JAR")+" JAR "
		cQuery += " 				   WHERE JAR.JAR_FILIAL = '"+xFilial("JAR")+"' "
		cQuery += "					     AND JAR.D_E_L_E_T_ = ' ' "
		cQuery += "	 		   		     AND JAR.JAR_CODCUR = JBE.JBE_CODCUR "
		cQuery += "   					 AND JAR.JAR_PERLET = JBE.JBE_PERLET "
		cQuery += "   					 AND JAR.JAR_HABILI = JBE.JBE_HABILI), '   ') "
	endif
	cQuery += "and JC7_DISCIP = JC8.JC8_DISC1 "
	cQuery += "and JBE_NUMRA  = JC7_NUMRA "
	cQuery += "and JBE_CODCUR = JC7_CODCUR "
	cQuery += "and JBE_PERLET = JC7_PERLET "
	cQuery += "and JBE_TURMA  = JC7_TURMA "
	cQuery += "and JBE_CODCUR = JAH_CODIGO "
	cQuery += "and JC7_CODCUR = JAH_CODIGO "
	cQuery += "and JBE.D_E_L_E_T_ = ' ' "
	cQuery += "and JC7.D_E_L_E_T_ = ' ' "
	cQuery += "and JC8.D_E_L_E_T_ = ' ' "
	cQuery += "and JAH.D_E_L_E_T_ = ' ' "

	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "QRYEQV", .F., .F. )

	if QRYEQV->( !eof() )
		QRYEQV->( dbEval( {|| nCount++ } ) )
		QRYEQV->( dbGoTop() )
		if QRYEQV->QTDEQV == nCount //Verifica se a quantidade de disciplinas cursadas pelo aluno eh igual a soma das disciplinas equivalentes
			lRet := .T.
		endif
	endif
	
	QRYEQV->( dbCloseArea() )
	
	If !lRet
		//verifica o inverso, se existe cursnando DISCIPLINA 2 equivalente a DISCIPLINA 1
		cQuery := "Select Distinct JC7_DISCIP "
		cQuery += "From "
		cQuery += RetSQLName("JBE")+" JBE, "
		cQuery += RetSQLName("JC7")+" JC7, "
		cQuery += RetSQLName("JC8")+" JC8, "
		cQuery += RetSQLName("JAH")+" JAH "
		cQuery += "Where "
		cQuery += "    JBE_FILIAL = '"+xFilial("JBE")+"' "
		cQuery += "and JC7_FILIAL = '"+xFilial("JC7")+"' "
		cQuery += "and JC8.JC8_FILIAL = '"+xFilial("JC8")+"' "
		cQuery += "and JAH_FILIAL = '"+xFilial("JAH")+"' "
		cQuery += "and JBE_NUMRA  = '"+cNumRA+"' "
		cQuery += "and JC7_NUMRA  = '"+cNumRA+"' "
		cQuery += "and JC8.JC8_DISC1  = '"+cCodDis+"' "
		cQuery += "and JC8.JC8_TIPO = '3' " //Equivalencia do tipo Soma das DISC 1 equivale a DISC 2
		if lAprovado .and. lReprovado .and. lCursando
			cQuery += "and JC7_SITUAC in ('1', '2', '3', '4', '5', '6', '8') "
		elseif lAprovado .and. lReprovado
			cQuery += "and JC7_SITUAC in ('2','3', '4', '5','8') "
		elseif lAprovado .and. lCursando
			cQuery += "and JC7_SITUAC in ('1', '2', '6', '8') "
		elseif lCursando .and. lReprovado
			cQuery += "and JC7_SITUAC in ('1', '3', '4', '5', '6') "
		elseif lAprovado
			cQuery += "and JC7_SITUAC in ('2', '8') "
		elseif lCursando
			cQuery += "and JC7_SITUAC in ('1', '6') "
		elseif lReprovado
			cQuery += "and JC7_SITUAC in ('3', '4', '5') "
		else // false nos tres parametros
			cQuery += "and JC7_SITUAC not in ('1', '2', '3', '4', '5', '6', '8') "
		endif
		cQuery += "and ( '"+DtoS(dDataBase)+"' Between JC8.JC8_DATA1 and JC8.JC8_DATA2 or JC7_SITDIS in ('001','002','006') ) "
		cQuery += "and JC8.JC8_CURSO  in (JAH_CURSO , '      ') "
		// Quando o campo JAR_VERSAO estiver em uso a versao a ser comparada é a que esta informada na JAR
		if !lJARVer
			cQuery += "and JC8.JC8_VERSAO in (JAH_VERSAO, '   ') "
		else
			cQuery += "and JC8.JC8_VERSAO in ((SELECT JAR_VERSAO FROM "+RetSqlName("JAR")+" JAR "
			cQuery += " 				   WHERE JAR.JAR_FILIAL = '"+xFilial("JAR")+"' "
			cQuery += "					     AND JAR.D_E_L_E_T_ = ' ' "
			cQuery += "	 		   		     AND JAR.JAR_CODCUR = JBE.JBE_CODCUR "
			cQuery += "   					 AND JAR.JAR_PERLET = JBE.JBE_PERLET "
			cQuery += "   					 AND JAR.JAR_HABILI = JBE.JBE_HABILI), '   ') "
		endif
		cQuery += "and JC7_DISCIP = JC8.JC8_DISC2 "
		cQuery += "and JBE_NUMRA  = JC7_NUMRA "
		cQuery += "and JBE_CODCUR = JC7_CODCUR "
		cQuery += "and JBE_PERLET = JC7_PERLET "
		cQuery += "and JBE_TURMA  = JC7_TURMA "
		cQuery += "and JBE_CODCUR = JAH_CODIGO "
		cQuery += "and JC7_CODCUR = JAH_CODIGO "
		cQuery += "and JBE.D_E_L_E_T_ = ' ' "
		cQuery += "and JC7.D_E_L_E_T_ = ' ' "
		cQuery += "and JC8.D_E_L_E_T_ = ' ' "
		cQuery += "and JAH.D_E_L_E_T_ = ' ' "

		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "QRYEQV", .F., .F. )
		if QRYEQV->( !eof() )
			lRet := .T.
		endif                
		QRYEQV->( DBCloseArea() )
	
	EndIf
	
endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se a disciplina do tipo 4 ( Disc1 equivale a Soma Disc2 )³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³A disciplina do tipo 4 ira funcionar da seguinte maneira :                        ³
//³                                                                                  ³
//³1. Caso a disciplina informada no campo JC8_DISCIP1 for cumprida,                 ³
//³o sistema tem q liberar como cumprida a soma das disciplinas do campo             ³
//³JC8_DISCIP2                                                                       ³
//³                                                                                  ³
//³Algoriticamente iremos procurar a variavel passada como parametro ( que é a que   ³
//³esta sendo solicitada pela pesquisa ) no campo JC8_DISC2 e verificar se o que esta³
//³no campo JC8_DISC1 foi cumprido                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

if ! lRet
	
	cQuery := "Select Distinct JC7_DISCIP "
	cQuery += "From "
	cQuery += RetSQLName("JBE")+" JBE, "
	cQuery += RetSQLName("JC7")+" JC7, "
	cQuery += RetSQLName("JC8")+" JC8, "
	cQuery += RetSQLName("JAH")+" JAH "
	cQuery += "Where "
	cQuery += "    JBE_FILIAL = '"+xFilial("JBE")+"' "
	cQuery += "and JC7_FILIAL = '"+xFilial("JC7")+"' "
	cQuery += "and JC8_FILIAL = '"+xFilial("JC8")+"' "
	cQuery += "and JAH_FILIAL = '"+xFilial("JAH")+"' "
	cQuery += "and JBE.D_E_L_E_T_ <> '*' "
	cQuery += "and JC7.D_E_L_E_T_ <> '*' "
	cQuery += "and JC8.D_E_L_E_T_ <> '*' "
	cQuery += "and JAH.D_E_L_E_T_ <> '*' "
	cQuery += "and JBE_NUMRA  = '"+cNumRA+"' "
	cQuery += "and JC7_NUMRA  = '"+cNumRA+"' "
	cQuery += "and JC8_DISC2  = '"+cCodDis+"' "
	cQuery += "and JC8_TIPO = '4' "
	if lAprovado .and. lReprovado .and. lCursando
		cQuery += "and JC7_SITUAC in ('1', '2', '3', '4', '5', '6', '8') "
	elseif lAprovado .and. lReprovado
		cQuery += "and JC7_SITUAC in ('2','3', '4', '5','8') "
	elseif lAprovado .and. lCursando
		cQuery += "and JC7_SITUAC in ('1', '2', '6', '8') "
	elseif lCursando .and. lReprovado
		cQuery += "and JC7_SITUAC in ('1', '3', '4', '5', '6') "
	elseif lAprovado
		cQuery += "and JC7_SITUAC in ('2', '8') "
	elseif lCursando
		cQuery += "and JC7_SITUAC in ('1', '6') "
	elseif lReprovado
		cQuery += "and JC7_SITUAC in ('3', '4', '5') "
	else // false nos tres parametros
		cQuery += "and JC7_SITUAC not in ('1', '2', '3', '4', '5', '6', '8') "
	endif
	cQuery += "and ( '"+DtoS(dDataBase)+"' Between JC8_DATA1 and JC8_DATA2 or ( JC8_DATA2 = '        ' and JBE_DTMATR >= JC8_DATA1 )  or JC7_SITDIS in ('001','002','006') ) "
	cQuery += "and JC8_CURSO  in (JAH_CURSO , '      ') "
	// Quando o campo JAR_VERSAO estiver em uso a versao a ser comparada é a que esta informada na JAR
	if !lJARVer
		cQuery += "and JC8_VERSAO in (JAH_VERSAO, '   ') "
	else
		cQuery += "and JC8_VERSAO in ((SELECT JAR_VERSAO FROM "+RetSqlName("JAR")+" JAR "
		cQuery += " 				   WHERE JAR.JAR_FILIAL = '"+xFilial("JAR")+"' "
		cQuery += "					     AND JAR.D_E_L_E_T_ = ' ' "
		cQuery += "	 		   		     AND JAR.JAR_CODCUR = JBE.JBE_CODCUR "
		cQuery += "   					 AND JAR.JAR_PERLET = JBE.JBE_PERLET "
		cQuery += "   					 AND JAR.JAR_HABILI = JBE.JBE_HABILI), '   ') "
	endif	
	cQuery += "and JC7_DISCIP = JC8_DISC1 "
	cQuery += "and JBE_NUMRA  = JC7_NUMRA "
	cQuery += "and JBE_CODCUR = JC7_CODCUR "
	cQuery += "and JBE_PERLET = JC7_PERLET "
	cQuery += "and JBE_TURMA  = JC7_TURMA "
	cQuery += "and JBE_CODCUR = JAH_CODIGO "
	cQuery += "and JC7_CODCUR = JAH_CODIGO "
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "QRYEQV", .F., .F. )
	

	if QRYEQV->( !eof() )
		cCodDis	:= QRYEQV->JC7_DISCIP
		cDisEqv := QRYEQV->JC7_DISCIP
		lRet	:= .T.
	endif
	                      
	QRYEQV->( dbCloseArea() )


	If !lRet
		//verifica o inverso, se existe cursnando DISCIPLINA 1 equivalente a DISCIPLINA 2
		cQuery := "Select Distinct JC7_DISCIP, "
		cQuery += "      (SELECT COUNT(*) QTD "
		cQuery += "         FROM "+RetSQLName("JC8")+" JC8A "
		cQuery += "        WHERE JC8A.JC8_FILIAL = JC8.JC8_FILIAL "
		cQuery += "          AND JC8A.JC8_DISC1 = JC8.JC8_DISC1 "
		cQuery += "          AND ( (JC8A.JC8_CURSO = JAH.JAH_CURSO AND JC8A.JC8_VERSAO = JAH.JAH_VERSAO) OR (JC8A.JC8_CURSO = '     ' AND JC8A.JC8_VERSAO = '   ' ) ) "
		cQuery += "          AND JC8A.JC8_TIPO = JC8.JC8_TIPO "
		cQuery += "          AND '"+DtoS(dDataBase)+"' BETWEEN JC8A.JC8_DATA1 AND JC8A.JC8_DATA2 "
		cQuery += "          AND JC8A.D_E_L_E_T_ = ' ') QTDEQV "
		cQuery += "From "
		cQuery += RetSQLName("JBE")+" JBE, "
		cQuery += RetSQLName("JC7")+" JC7, "
		cQuery += RetSQLName("JC8")+" JC8, "
		cQuery += RetSQLName("JAH")+" JAH "
		cQuery += "Where "
		cQuery += "    JBE_FILIAL = '"+xFilial("JBE")+"' "
		cQuery += "and JC7_FILIAL = '"+xFilial("JC7")+"' "
		cQuery += "and JC8.JC8_FILIAL = '"+xFilial("JC8")+"' "
		cQuery += "and JAH_FILIAL = '"+xFilial("JAH")+"' "
		cQuery += "and JBE_NUMRA  = '"+cNumRA+"' "
		cQuery += "and JC7_NUMRA  = '"+cNumRA+"' "
		cQuery += "and JC8.JC8_DISC1  = '"+cCodDis+"' "
		cQuery += "and JC8.JC8_TIPO = '4' " //Equivalencia do tipo DISC 1 equivale a soma DISC 2
		if lAprovado .and. lReprovado .and. lCursando
			cQuery += "and JC7_SITUAC in ('1', '2', '3', '4', '5', '6', '8') "
		elseif lAprovado .and. lReprovado
			cQuery += "and JC7_SITUAC in ('2','3', '4', '5','8') "
		elseif lAprovado .and. lCursando
			cQuery += "and JC7_SITUAC in ('1', '2', '6', '8') "
		elseif lCursando .and. lReprovado
			cQuery += "and JC7_SITUAC in ('1', '3', '4', '5', '6') "
		elseif lAprovado
			cQuery += "and JC7_SITUAC in ('2', '8') "
		elseif lCursando
			cQuery += "and JC7_SITUAC in ('1', '6') "
		elseif lReprovado
			cQuery += "and JC7_SITUAC in ('3', '4', '5') "
		else // false nos tres parametros
			cQuery += "and JC7_SITUAC not in ('1', '2', '3', '4', '5', '6', '8') "
		endif
		cQuery += "and ( '"+DtoS(dDataBase)+"' Between JC8.JC8_DATA1 and JC8.JC8_DATA2 or JC7_SITDIS in ('001','002','006') ) "
		cQuery += "and JC8.JC8_CURSO  in (JAH_CURSO , '      ') "
		// Quando o campo JAR_VERSAO estiver em uso a versao a ser comparada é a que esta informada na JAR
		if !lJARVer
			cQuery += "and JC8.JC8_VERSAO in (JAH_VERSAO, '   ') "
		else
			cQuery += "and JC8.JC8_VERSAO in ((SELECT JAR_VERSAO FROM "+RetSqlName("JAR")+" JAR "
			cQuery += " 				   WHERE JAR.JAR_FILIAL = '"+xFilial("JAR")+"' "
			cQuery += "					     AND JAR.D_E_L_E_T_ = ' ' "
			cQuery += "	 		   		     AND JAR.JAR_CODCUR = JBE.JBE_CODCUR "
			cQuery += "   					 AND JAR.JAR_PERLET = JBE.JBE_PERLET "
			cQuery += "   					 AND JAR.JAR_HABILI = JBE.JBE_HABILI), '   ') "
		endif
		cQuery += "and JC7_DISCIP = JC8.JC8_DISC2 "
		cQuery += "and JBE_NUMRA  = JC7_NUMRA "
		cQuery += "and JBE_CODCUR = JC7_CODCUR "
		cQuery += "and JBE_PERLET = JC7_PERLET "
		cQuery += "and JBE_TURMA  = JC7_TURMA "
		cQuery += "and JBE_CODCUR = JAH_CODIGO "
		cQuery += "and JC7_CODCUR = JAH_CODIGO "
		cQuery += "and JBE.D_E_L_E_T_ = ' ' "
		cQuery += "and JC7.D_E_L_E_T_ = ' ' "
		cQuery += "and JC8.D_E_L_E_T_ = ' ' "
		cQuery += "and JAH.D_E_L_E_T_ = ' ' "

		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "QRYEQV", .F., .F. )
		nCount := 0
		if QRYEQV->( !eof() )
			QRYEQV->( dbEval( {|| nCount++ } ) )
			QRYEQV->( dbGoTop() )
			if QRYEQV->QTDEQV == nCount //Verifica se a quantidade de disciplinas cursadas pelo aluno eh igual a soma das disciplinas equivalentes
				lRet := .T.
			endif
		endif
		
		QRYEQV->( DBCloseArea() )
	
	EndIf
	
endif


dbSelectArea( cArea )

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACEqvComp ºAutor  ³Rafael e Eduardo    º Data ³ 27/Jan/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se o aluno possui equivalencias em disciplinas pai º±±
±±º          ³pelo componente curricular                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³             ³        ³      ³                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
*/
Function ACEqvComp( cNumRA, cCodDis, lCursando, lAprovado, lReprovado )
Local lRet		:= .F.				//Retorno da funcao
Local cDisPai	:= ""				//Codigo da Disciplina Pai
Local lAux		:= .F.				//Variavel logica para comparacoes
/*************************************************************************************************************************
Se nao houve a equivalencia da disciplina, verifica pelo componente.*/
if !( lRet := ACEquiv( cNumRA, cCodDis, lCursando, lAprovado, lReprovado, .F. ) )
	/***************************************************************************************************
	Retorna o codigo da disciplina pai*/
	cDisPai := Posicione( "JAE", 1, xFilial("JAE")+cCodDis, "JAE_DISPAI" )
	cDisPai := Iif(Empty(cDisPai),cCodDis,cDisPai)				//Se nao encontrou disciplina pai, atribui o codigo anterior.
	/***************************************************************************************************
	Se nao houver equivalencia para disciplina pai, procura equivalencias para as disciplinas filhas;
	Um componente pode ser aprovado pelas suas disciplinas filhas, sendo entao, a pai aprovada.*/
	if !( lRet := ACEquiv( cNumRA, cDisPai, lCursando, lAprovado, lReprovado, .F. )) //Nao houve a equivalencia
		JC8->( dbSetOrder(1) )
		JC8->( dbSeek( xFilial("JC8")+cDisPai ) )
		while !lRet .and. JC8->( !eof() .and. JC8_FILIAL+JC8_DISC1 == xFilial("JC8")+cDisPai )
			if JC8->JC8_TIPO$"1" //Disciplina 1 eh igual a Disciplina 2 e vice-versa
				/**********************************************************************************
				Seleciona as disciplinas filhas*/			
				cQuery := "select JAE_CODIGO" 		
				cQuery += "  from "+RetSQLName("JAE")					
				cQuery += " where JAE_FILIAL = '"+xFilial("JAE")+"' and D_E_L_E_T_ = ' '"					
				cQuery += "   and JAE_DISPAI = '"+JC8->JC8_DISC1+"'"				
				cQuery := ChangeQuery( cQuery )
				/**********************************************************************************
				Verifica se ja nao existe alguma area de trabalho com o mesmo nome*/
				if Select("DISPAI") > 0						
					DISPAI->( dbCloseArea() )						
				endif
				dbUseAreA(.T., "TopConn", TCGenQry(,,cQuery), "DISPAI", .F., .F.)
				lAux := .F.			
				/**********************************************************************************
				Varre a tabela procurando o status das disciplinas filhas*/
				while DISPAI->( !eof() )			
					cQuery := "select count(*) QUANT"				
					cQuery += "  from "+RetSQLName("JC7")
					cQuery += " where JC7_FILIAL = '"+xFilial("JC7")+"' and D_E_L_E_T_ = ' '"
					cQuery += "   and JC7_NUMRA  = '"+cNumRA+"'"
					cQuery += "   and JC7_DISCIP = '"+DISPAI->JAE_CODIGO+"'"
					cQuery += "   and JC7_SITUAC in ('2','8')"		//Aprovado ou Dispensado
					cQuery := ChangeQuery( cQuery )
					/**********************************************************************************
					Verifica se ja nao existe alguma area de trabalho com o mesmo nome*/						
					if Select("EQUIV") > 0
						EQUIV->( dbCloseArea() )
					endif					
					dbUseAreA(.T., "TopConn", TCGenQry(,,cQuery), "EQUIV", .F., .F.)	
					/**********************************************************************************
					Retorna se encontrou a disciplina aprovada ou dispensada em algum outro periodo*/												
					lAux := EQUIV->QUANT > 0							
					if !lAux					
						Exit //Se para uma disciplina filha nao houve a aprovacao, a pai tambem nao podera ser aprovada
					endif
					EQUIV->( dbCloseArea() )					
					dbSelectArea("JC8")
					DISPAI->( dbSkip() )
				end
				lRet := lAux
				DISPAI->( dbCloseArea() )
				dbSelectArea("JC8")
			endif
			JC8->( dbSkip() )
		end
		
		if !lRet			//Se ainda nao houve a equivalencia, verifica se ha cadastro em outro campo (DISC2)
			JC8->( dbSetOrder(2) )
			JC8->( dbSeek( xFilial("JC8")+cDisPai ) )
			while !lRet .and. JC8->( !eof() .and. JC8_FILIAL+JC8_DISC2 == xFilial("JC8")+cDisPai )
				if JC8->JC8_TIPO$"12" //iguais ou equivalentes
					/**********************************************************************************
					Seleciona as disciplinas filhas*/			
					cQuery := "select JAE_CODIGO" 		
					cQuery += "  from "+RetSQLName("JAE")					
					cQuery += " where JAE_FILIAL = '"+xFilial("JAE")+"' and D_E_L_E_T_ = ' '"					
					cQuery += "   and JAE_DISPAI = '"+JC8->JC8_DISC2+"'"				
					cQuery := ChangeQuery( cQuery )
					/**********************************************************************************
					Verifica se ja nao existe alguma area de trabalho com o mesmo nome*/
					if Select("DISPAI") > 0						
						DISPAI->( dbCloseArea() )						
					endif
					dbUseAreA(.T., "TopConn", TCGenQry(,,cQuery), "DISPAI", .F., .F.)
					lAux := .F.			
					/**********************************************************************************
					Varre a tabela procurando o status das disciplinas filhas*/
					while DISPAI->( !eof() )			
						cQuery := "select count(*) QUANT"				
						cQuery += "  from "+RetSQLName("JC7")
						cQuery += " where JC7_FILIAL = '"+xFilial("JC7")+"' and D_E_L_E_T_ = ' '"
						cQuery += "   and JC7_NUMRA  = '"+cNumRA+"'"
						cQuery += "   and JC7_DISCIP = '"+DISPAI->JAE_CODIGO+"'"
						cQuery += "   and JC7_SITUAC in ('2','8')"		//Aprovado ou Dispensado
						cQuery := ChangeQuery( cQuery )
						/**********************************************************************************
						Verifica se ja nao existe alguma area de trabalho com o mesmo nome*/						
						if Select("EQUIV") > 0
							EQUIV->( dbCloseArea() )
						endif					
						dbUseAreA(.T., "TopConn", TCGenQry(,,cQuery), "EQUIV", .F., .F.)	
						/**********************************************************************************
						Retorna se encontrou a disciplina aprovada ou dispensada em algum outro periodo*/												
						lAux := EQUIV->QUANT > 0							
						if !lAux					
							Exit //Se para uma disciplina filha nao houve a aprovacao, a pai tambem nao podera ser aprovada
						endif
						EQUIV->( dbCloseArea() )					
						dbSelectArea("JC8")
						DISPAI->( dbSkip() )
					end
					lRet := lAux
					DISPAI->( dbCloseArea() )
					dbSelectArea("JC8")
				endif
				JC8->( dbSkip() )
			end
		endif
	endif
endif
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACTemMov  ºAutor  ³Rafael Rodrigues    º Data ³  10/30/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se um aluno tem movimentacao num determinado curso º±±
±±º          ³ou disciplina.                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACTemMov( cNumRA, cCodcur, cPerLet, cHabili, cTurma, cCodDis )
Local lRet		:= .F.
Local aWhile	:= {}
Local aAreaJBS	:= JBS->( GetArea() )
Local aAreaJDC	:= JDC->( GetArea() )
Local aAreaJCH	:= JCH->( GetArea() )

Default cCodDis := ""

if Empty( cCodDis )
	aAdd( aWhile, {|| .T.} )
	aAdd( aWhile, {|| .T.} )
	aAdd( aWhile, {|| .T.} )
else
	aAdd( aWhile, {|| JBS->JBS_CODDIS == cCodDis} )
	aAdd( aWhile, {|| JDC->JDC_CODDIS == cCodDis} )
	aAdd( aWhile, {|| JCH->JCH_DISCIP == cCodDis} )
endif

JBS->( dbSetOrder(2) )		// RA + Curso + Periodo Letivo + Turma + Disciplina
JBS->( dbSeek( xFilial("JBS")+cNumRA+cCodCur+cPerLet+cHabili+cTurma+cCodDis ) )
while !lRet .and. JBS->( !eof() ) .and. JBS->( JBS_FILIAL+JBS_NUMRA+JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA ) == xFilial("JBS")+cNumRA+cCodCur+cPerLet+cHabili+cTurma .and. Eval( aWhile[1] )
	if JBS->JBS_COMPAR <> "2" .and. Posicione("JBQ",3,xFilial("JBQ")+JBS->( JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_CODAVA ), "JBQ_ATIVID" ) == "2"
		lRet := .T.
	endif
	JBS->( dbSkip() )
end

If !lRet
	JDC->( dbSetOrder(2) )		// RA + Curso + Periodo Letivo + Turma + Disciplina
	JDC->( dbSeek( xFilial("JDC")+cNumRA+cCodCur+cPerLet+cHabili+cTurma+cCodDis ) )
	while !lRet .and. JDC->( !eof() ) .and. JDC->( JDC_FILIAL+JDC_NUMRA+JDC_CODCUR+JDC_PERLET+JDC_HABILI+JDC_TURMA ) == xFilial("JDC")+cNumRA+cCodCur+cPerLet+cHabili+cTurma .and. Eval( aWhile[2] )
		if JDC->JDC_COMPAR <> "2"
			lRet := .T.
		endif
		JDC->( dbSkip() )
	end
EndIf

if !lRet
	JCH->( dbSetOrder(2) )		// RA + Curso + Periodo Letivo + Turma + Disciplina
	JCH->( dbSeek( xFilial("JCH")+cNumRA+cCodCur+cPerLet+cHabili+cTurma ) )
	while !lRet .and. JCH->( !eof() ) .and. JCH->( JCH_FILIAL+JCH_NUMRA+JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA ) == xFilial("JCH")+cNumRA+cCodCur+cPerLet+cHabili+cTurma .and. Eval( aWhile[3] )
		if JCH->JCH_QTD > 0
			lRet := .T.
		end
		JCH->( dbSkip() )
	end
EndIf

JBS->( RestArea( aAreaJBS ) )
JDC->( RestArea( aAreaJDC ) )
JCH->( RestArea( aAreaJCH ) )

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACRetFase º Autor ³ Gustavo Henrique   º Data ³  12/11/03  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Retorna dados de alocacao e fase do candidato em um        º±±
±±º          ³ processo seletivo.                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPC1 - Codigo do candidato                                º±±
±±º          ³ EXPC2 - Codigo do processo seletivo                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional - Processo Seletivo                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACRetFase( cCodIns, cProSel )
Local lAgenda  := ACUPD32()                                      	
local aRet	  := {}
local cQuery  := ""
local aArea   := GetArea()

If lAgenda
  cQuery := "SELECT MAX( JAV.JAV_CODFAS ) CODFAS, JAV_HIFASE, JAV_HFFASE  "
Else
  cQuery := "SELECT MAX( JAV.JAV_CODFAS ) CODFAS "
end  
cQuery += "FROM " + RetSqlName("JAV") + " JAV "
cQuery += "WHERE "
cQuery += "JAV.JAV_FILIAL = '"+xFilial("JAV")+"' AND "
cQuery += "JAV.JAV_CODCAN = '" + cCodIns + "' AND "
cQuery += "JAV.JAV_CODPRO = '" + cProSel + "' AND "
cQuery += "JAV.D_E_L_E_T_ <> '*' "
If lAgenda
	cQuery += "GROUP BY JAV_HIFASE, JAV_HFFASE "
EndIf	

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQL", .F., .T.)

SQL->( dbGoTop() )

if SQL->( ! EoF() )
	
	JAV->( dbSetOrder( 1 ) )
	
	if JAV->( dbSeek( xFilial( "JAV" ) + cCodIns + cProSel + SQL->CODFAS ) )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Caso tenha a melhoria de Multi-Fases (Varios Horarios para o mesmo Dia)     ³
		//³retornar Data e Horario DE/ATE da Prova seleciona pelo Candidato   	       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lAgenda		
			aRet := JAV->( { JAV_CODFAS, JAV_DTFASE, JAV_CODLOC, JAV_CODPRE, JAV_ANDAR, JAV_CODSAL, JAV_CODGAB, JAV_HIFASE, JAV_HFFASE } )
		Else
			aRet := JAV->( { JAV_CODFAS, JAV_DTFASE, JAV_CODLOC, JAV_CODPRE, JAV_ANDAR, JAV_CODSAL, JAV_CODGAB } )		
		Endif
	endif
	
endif

SQL->( dbCloseArea() )

RestArea( aArea )

Return( aRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACRetGab  º Autor ³ Gustavo Henrique   º Data ³  20/11/03  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Retorna o(s) gabarito(s) de uma data da fase do processo   º±±
±±º          ³ seletivo.                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPC1 - Codigo do processo seletivo                        º±±
±±º          ³ EXPC2 - Codigo da fase                                     º±±
±±º          ³ EXPD3 - Data da prova                                      º±±
±±º          ³ EXPA4 - Array (Data / Horario DE/ATE) Melhoria Multi-Fases º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAlteração |Inserido Parêmetro 	                 					  º±±
±±º			 |															  º±±
±±º			 |															  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional - Processo Seletivo                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACRetGab( cProSel, cFase, dDtFase, aFase )
Local lAgenda   := ACUPD32()	//Flag Controla se ambiente possui a UPDGE32
Local aRet   	:= {}	// Array de Retorno com os Gabaritos selecionados
Local cQuery 	:= ""  	// Variavel de Filtro da Query
Local aArea		:= GetArea()

cQuery := "SELECT JAI_CODGAB CODGAB "
cQuery += "FROM " + RetSQLName("JAI") + " JAI "
cQuery += "WHERE "
cQuery += "JAI.JAI_FILIAL = '" + xFilial("JAI") + "' AND "
cQuery += "JAI.JAI_CODIGO = '" + cProSel + "' AND "
cQuery += "JAI.JAI_FASE = '" + cFase + "' AND "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso tenha a melhoria de Multi-Fases (Varios Horarios para o mesmo Dia)     ³
//³retornar os Gabaritos da mesma Data e Horario DE/ATE     			   	   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery += "JAI.JAI_DTNOR = '" + IIf(valtype(aFase[1][1]) == "D", DtoS(aFase[1][1]), aFase[1][1]) + "' AND "	
If lAgenda
	cQuery += "JAI.JAI_HRNDE = '" + aFase[1][2] + "' AND "	
	cQuery += "JAI.JAI_HRNATE = '" + aFase[1][3] + "' AND "	
Else 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Retornar os Gabaritos da mesma Data (Tratamento Antigo)     			   	   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if valtype(dDtFase) == "D"
		cQuery += "JAI.JAI_DTNOR = '" + DtoS(dDtFase) + "' AND "
	else
		cQuery += "JAI.JAI_DTNOR = '" + dDtFase + "' AND "
	endif
Endif
cQuery += "D_E_L_E_T_ = ' '"

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQL", .F., .T.)

SQL->( dbGoTop() )

do while SQL->( ! EoF() )
	AAdd( aRet, SQL->CODGAB )
	SQL->( dbSkip() )
enddo

SQL->( dbCloseArea() )

RestArea(aArea)
Return( aRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACWQryStr º Autor ³ Ivan / Wilker      º Data ³  10/01/04  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Localiza o campo e retorna o conteudo do campo encontrado  º±±
±±º          ³ no Array.                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPC1 - Nome do Campo                                      º±±
±±º          ³ EXPA2 - Array com o conteudo do campo                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ EXPC1 - Conteudo do Campo                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional - Processo Seletivo                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACWQryStr(cStr,__aProcParms)

Local nPos
Local uRet

If (nPos:=ASCAN(__aProcParms,{|x|alltrim(Upper(x[1])) == Alltrim(Upper(cStr))})) > 0
	uRet:=__aProcParms[nPos,2]
EndIf

Return uRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACMemo    ºAutor  ³Rafael Rodrigues    º Data ³  03/Nov/03  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACMemo( cChave , nTam , nLin , cString , nOpc , nTabSize , lWrap , cAlias , cCpochave )

Local nPos, nTexto
Local cFilJDP	:= xFilial( "JDP" )
Local uRet      := " "
Local lUsaSx8   := (cChave == NIL .Or. Val(cChave) == 0)
Local cLine     := ""
Local lField    := .F.
Local lGrv		:= .F.
Local nTamSeq	:= TamSx3("JDP_SEQ")[1]
Local nLen1
Local nLen2
Local cSeq
Local cSeqAux
Local nSeq
Local nPos2

Default nOpc	:= 3
Default cChave	:= StrZero(0,6)
Default cString	:= ""
Default nTam	:= Len(JDP->JDP_TEXTO)
Default nLin	:= 0

If nOpc <> 3
	//verifica se o campo existe na tabela
	If ( cCpoChave <> NIL )
		cCpoChave := Trim(cCpoChave)
		IF !( lField := ( ( cAlias )->( FieldPos( cCpoChave  ) ) > 0.00 ) )
			Break
		EndIF
	EndIf
EndIf

If Select("JDP") == 0
	If !ChkFile("JDP")
		MSMM( cChave , nTam , nLin , cString , nOpc , nTabSize , lWrap , cAlias , cCpochave )
		Break
	EndIf
EndIf

JDP->( DbSetOrder(1) )
JDP->( dbSeek( cFilJDP + cChave ) )

// Ler campo MEMO
If nOpc == 3
	cSeqAux := Replicate( "9" , nTamSeq )
	While JDP->( !eof() .and. ( cChave == JDP->JDP_CHAVE ) .And. ( cFilJDP == JDP->JDP_FILIAL ) )
		If nLin > 0
			cSeq := JDP->JDP_SEQ
			IF ( ( nSeq := Val( cSeq ) ) == 0.00 )
				nSeq := Val( cSeqAux )
				While ( cSeqAux <> cSeq )
					++nSeq
					IF ( ( cSeqAux := Soma1( cSeqAux , nTamSeq ) ) > cSeq )
						Break //nao existe a Linha solicitada
					EndIF
				End
			EndIF
			If ( nLin # nSeq )
				JDP->( dbSkip() )
				Loop
			EndIf
			nPos := At("\13\10",Subs(JDP->JDP_TEXTO,1,nTam+6))
			If ( nPos == 0 )
				cLine := RTrim(Subs(JDP->JDP_TEXTO,1,nTam))
				If ( nPos2 := At("\14\10", cLine) ) > 0
					cString += StrTran( cLine, "\14\10", Space(6) )
				Else
					cString += cLine
				EndIf
			Else
				cString += Subs(JDP->JDP_TEXTO,1,nPos-1)
			EndIf
			Exit
		EndIf
		nPos := At("\13\10",Subs(JDP->JDP_TEXTO,1,nTam+6))
		If ( nPos == 0 )
			cLine := RTrim(Subs(JDP->JDP_TEXTO,1,nTam))
			If ( nPos2 := At("\14\10", cLine) ) > 0
				cString += StrTran( cLine, "\14\10", Space(6) )
			Else
				cString += cLine
			EndIf
		Else
			cString += Subs(JDP->JDP_TEXTO,1,nPos-1) + CRLF
		EndIf
		JDP->( dbSkip() )
	End While
	uRet := cString
	
ElseIf nOpc == 2
	
	// Excluir campo MEMO
	uRet := .F.
	While JDP->( !Eof() .And. ( cChave == JDP->JDP_CHAVE ) .And. ( cFilJDP == JDP->JDP_FILIAL ) )
		JDP->( RecLock("JDP",.F.,.T.) )
		JDP->( DbDelete() )
		JDP->( MsUnLock() )
		uRet := .T.
		JDP->( dbSkip() )
	End
	
Else
	
	// Incluir/Alterar campo MEMO
	If ( lUsaSx8 ) .and. ( nOpc == 1 )
		cChave := GetSX8Num("JDP","JDP_CHAVE")
	EndIf
	
	cSeq 	:= Space( nTamSeq )
	cString	:= Trim(cString)
	nTam 	:= If(nTam >= Len(JDP->JDP_TEXTO),nTam - 6,nTam)
	
	While !Empty(cString)
		
		cLine := Subs(cString,1,nTam)
		nTexto := At(CRLF,cLine)
		
		If nTexto > 0
			
			cLine := Subs(cLine,1,nTexto-1)+"\13\10"
			nTexto += 2
			
		Else
			
			If !Empty(cLine)
				
				nTexto := nTam+1
				nLen1 := Len(cLine)
				nLen2 := Len(Trim(cLine))
				
				//verifica se tem espaco no final da linha para colocar no inicio do proximo registro
				If nLen1 <> nLen2
					cLine := Trim(cLine)
					nTexto -= (nLen1 - nLen2)
				EndIf
				
			Else
				
				cLine := Subs( cLine, 1, nTam-6 ) + '\14\10'
				nTexto += nTam + 1
				
			EndIf
			
		EndIf
		
		cString := Subs(cString,nTexto)
		
		cSeq := Soma1( cSeq , nTamSeq )
		
		lGrv := .T.
		
		RecLock( "JDP" , JDP->( !dbSeek( cFilJDP + cChave + cSeq ) ) )
		JDP->JDP_FILIAL	:= cFilJDP
		JDP->JDP_CHAVE	:= cChave
		JDP->JDP_SEQ	:= cSeq
		JDP->JDP_TEXTO	:= cLine
		JDP->JDP_CAMPO	:= cCpochave
		JDP->( MsUnlock() )
		
	End
	
	cSeq := IF( Empty( cSeq ) , Soma1( Space( nTamSeq ) , nTamSeq ) , cSeq )
	
	IF ( lGrv )
		( cAlias )->( RecLock( cAlias , .F. ) )
		( cAlias )->( Eval( FieldWBlock( cCpochave,Select(cAlias) ),cChave) )
		( cAlias )->( MsUnLock() )
		JDP->( dbSeek( cFilJDP + cChave + Soma1( cSeq , nTamSeq ) , .T. ) )
	Else
		JDP->( dbSeek( cFilJDP + cChave , .T. ) )
	Endif
	
	While JDP->( !Eof() .and. ( JDP_FILIAL == cFilJDP ) .and. ( JDP_CHAVE == cChave ) )
		JDP->( RecLock( "JDP" , .F. ) )
		JDP->( dbDelete() )
		JDP->( MsUnlock() )
		JDP->( dbSkip() )
	End
	
	uRet := cChave
	IF ( ( lUsaSx8 ) .and. ( nOpc == 1 ) )
		ConfirmSX8()
	EndIF
	
EndIF

Return( uRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ ACAulas  ³ Autor ³ Rafael Rodrigues      ³ Data ³ 20/11/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Lista todas as aulas de uma disciplina num periodo.		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ Gestao Educacional                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAulas( cCodCur, cPerLet, cTurma, cHabili,cDiscip, dData1, dData2, cSubTur, cMatprf, cGrade, lAcnumau, cTipo)
local aRet		:= {}
local aAulas	:= {}
local aHoras	:= {}
local aDayOff	:= {}
local nDia		:= 0
local nAula		:= 0
local dAula
local lExstMat	:= JCG->(FieldPos("JCG_MATPRF")) > 0

default dData1  := ctod( space(8) )
default dData2  := ctod( space(8) )
default cSubTur	:= space(4)
default cMatprf := Iif(lExstMat, Space(TamSX3("JCG_MATPRF")[1]), Space(6))
default cGrade	:= ""
default lAcnumau:= .F.
default cTipo   := ""

if Empty( dData1 ) .or. Empty( dData2 )
	JBL->( dbSetOrder(1) )
	JBL->( dbSeek( xFilial("JBL")+cCodCur+cPerLet+cHabili+cTurma+cDiscip ) )
	dData1 := if( !Empty( JBL->JBL_DATA1 ), JBL->JBL_DATA1, Posicione( "JAR", 1, xFilial("JAR")+cCodCur+cPerLet+cHabili, "JAR_DATA1" ) )
	dData2 := if( !Empty( JBL->JBL_DATA2 ), JBL->JBL_DATA2, JAR->JAR_DATA2 )
endif

dAula	:= dData1 - 1

JAR->( dbSetOrder(1) )
JAR->( dbSeek( xFilial("JAR")+cCodCur+cPerLet+cHabili ) )

JBV->( dbSetOrder(1) )
JBV->( dbSeek(xFilial("JBV")+JAR->JAR_CALACA) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta array aDayOut com os feriados do calendario academico em uso.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
while JBV->( !eof() ) .and. JBV->( JBV_FILIAL+JBV_COD ) == xFilial("JBV")+JAR->JAR_CALACA
	aAdd( aDayOff, { JBV->JBV_DTINI, JBV->JBV_DTFIM } )
	JBV->( dbSkip() )
end

JBL->( dbSetOrder(4) ) //JBL_FILIAL+JBL_CODDIS+JBL_CODCUR+JBL_PERLET+JBL_TURMA+JBL_MATPRF
JBL->( dbSeek( xFilial("JBL")+cDiscip+cCodCur+cPerLet+cHabili+cTurma+Iif(!lAcnumau,cMatprf,"") ) )
         
if cGrade == "2" .and. cTipo <>"1"

	cQuery := "Select JD2_DATA, JD2_HORA1, JD2_HORA2 "
	cQuery += "  From "
	cQuery += RetSQLName("JD2")+" JD2 "
	cQuery += " Where JD2_FILIAL = '"+xFilial("JD2")+"' "
	cQuery += "   and JD2_CODCUR  = '"+cCodCur+"' "
	cQuery += "   and JD2_PERLET = '"+cPerLet+"' "
	cQuery += "   and JD2_HABILI = '"+cHabili+"' "
	cQuery += "   and JD2_TURMA =  '"+cTurma+"' "
	cQuery += "   and JD2_CODDIS = '"+cDiscip+"' "
	If !lAcnumau
		If lExstMat
			cQuery += "   and JD2_MATPRF = '"+cMatPrf+"' "
		Endif
		If JD2-> (FieldPos ("JD2_SUBTUR"))>0
			cQuery += "   and JD2_SUBTUR = '"+cSubTur+"' "
		Endif 
	Endif 
	cQuery += "   AND JD2_REALIZ <> '2'"
	cQuery += "   and D_E_L_E_T_ = '' "   

	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRYJD2", .F., .F. ) 
  
	while QRYJD2->( !eof() ) 
		if StoD(QRYJD2->JD2_DATA) >= dData1 .and. StoD(QRYJD2->JD2_DATA) <= dData2
			aAdd( aRet, { 0, QRYJD2->JD2_DATA, ACHoras( cCodCur, QRYJD2->JD2_HORA1, QRYJD2->JD2_HORA2,,cPerLet,cHabili ) } )
		endif   
		QRYJD2->( dbSkip() )  
	end
	QRYJD2->( dbCloseArea() )
else
	while JBL->( !eof() ) .and. JBL->( JBL_FILIAL+JBL_CODDIS+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+Iif(lExstMat .and. !lAcnumau,JBL_MATPRF,"") ) == xFilial("JBL")+cDiscip+cCodCur+cPerLet+cHabili+cTurma+Iif(lExstMat .and. !lAcnumau,cMatprf,"")
		if !lSubTurma .or. Empty( JBL->JBL_SUBTUR ) .or. Alltrim( JBL->JBL_SUBTUR ) == Alltrim( cSubTur )
			JD2->( dbSetOrder(1) )	//JD2_FILIAL+JD2_CODCUR+JD2_PERLET+JD2_TURMA+JD2_DIASEM+JD2_ITEM...
			if JD2->( dbSeek( xFilial("JD2")+JBL->( JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_DIASEM+JBL_ITEM ) ) )
				while JD2->( !eof() ) .and. JD2->( JD2_FILIAL+JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_DIASEM+JD2_ITEM ) == xFilial("JD2")+JBL->( JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_DIASEM+JBL_ITEM )
					if JD2->JD2_DATA >= dData1 .and. JD2->JD2_DATA <= dData2
						aAdd( aRet, { 0, JD2->JD2_DATA, ACHoras( JBL->JBL_CODCUR, JD2->JD2_HORA1, JD2->JD2_HORA2,,JBL->JBL_PERLET,JBL->JBL_HABILI ),ACHoras( JBL->JBL_CODCUR, JD2->JD2_HORA1, JD2->JD2_HORA2,,JBL->JBL_PERLET,JBL->JBL_HABILI ) } )
					endif
					JD2->( dbSkip() )
				end
				If Empty(aRet)
					aAdd( aAulas, Val( JBL->JBL_DIASEM ) )
					aAdd( aHoras, ACHoras( JBL->JBL_CODCUR, JBL->JBL_HORA1, JBL->JBL_HORA2,,JBL->JBL_PERLET,JBL->JBL_HABILI ) )
    			EndIf
			else                  
				aAdd( aAulas, Val( JBL->JBL_DIASEM ) )
				aAdd( aHoras, ACHoras( JBL->JBL_CODCUR, JBL->JBL_HORA1, JBL->JBL_HORA2,,JBL->JBL_PERLET,JBL->JBL_HABILI ) )
			endif
		endif
		JBL->( dbSkip() )
	end
endif

/*BEGINDOC
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³É necessaria a ordenação dos dias da semana na jbl pois o sistema esta pulando os dias quando busca corridos buscand pelos dias da semana ³
//³Ass: Leandro Duarte Bops 000127700                                                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ENDDOC*/
aAulas := aSort( aAulas )
while .T.
	
	dAula := ProxAula( dAula, aAulas, aDayOff, @nAula )
	if !Empty( dAula ) .and. dAula <= dData2
		aAdd( aRet, { 0, dAula, aHoras[if( nAula > len(aHoras), 1, nAula )],0 } )

	else
		exit
	endif
end

aRet := aSort( aRet,,, {|x,y| x[2] < y[2]} )
aRet := aEval( aRet, {|x| x[1] := ++nDia} )

Return aRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ProxAula    ³ Autor ³ Rafael Rodrigues    ³ Data ³ 08/08/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica qual a data da proxima aula, de acordo com a data   ³±±
±±³          ³ o array de aulas semanais e o array de feriados passados nos ³±±
±±³          ³ parametros.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Somente na funcao ACAulas                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ProxAula( dAula, aAulas, aDayOff, nAula )
local dRet	:= ctod( space(8) )
local i		:= 0
local nProx	:= 0
local lVira	:= .F.

if Empty( aAulas )
	Return dRet
endif

// Se eh a primeira execucao, procura uma data valida
if nAula == 0
	dRet := dAula + 1

	while aScan( aAulas, Dow( dRet ) ) == 0
		dRet++
	end
	nAula := aScan( aAulas, Dow( dRet ) )
	nProx := nAula + 1    
	
	// Essa validacao foi colacada quando o primeiro dia do mes eh FERIADO
	if aScan( aDayOff, {|x| dRet >= x[1] .and. dRet <= x[2]} ) <> 0
	   dRet := ProxAula( dRet, aAulas, aDayOff, nAula )	
	endif
	
else
	while .T.
		nAula++
		
		lVira := nAula > len(aAulas)
		if lVira //Eh necessario mudar para a proxima data. Caso a disciplina tenha aula somente uma vez por semana fica em loop infinito
			dAula++
		endif
		
		nProx := if( nAula > len(aAulas), 1, nAula )
		nAula := if( nAula > len(aAulas), 1, nAula )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³foi retirado o processo anterior pois não previa a ordenação correta do dia da semana               ³
		//³o calculo apresentado anteriormente foi substiruido pela somatoria do dia em que o aluno possui aula³
		//³bops 000127700                                                                                      ³
		//³Leandro Duarte                                                                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if aAulas[nProx] == Dow( dAula)
			dRet := dAula
		else	
			dRet := dAula + 1

			while aAulas[nProx] !=  Dow( dRet ) 
				dRet++
			end
		endif
		
		// Verifica se eh feriado, e finaliza o laco se for dia valido.
		if aScan( aDayOff, {|x| dRet >= x[1] .and. dRet <= x[2]} ) == 0
			exit
		else
			dAula := dRet
		endif
		
	end
endif

Return dRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACTxt2Htm ºAutor  ³Rafael Rodrigues    º Data ³  05/Dez/03  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para transformar texto acentuado em htm com          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACTxt2Htm( cText, cEmail )

// ::: CRASE
// aA (acento crase)
cText := STRTRAN(cText,CHR(224), "&agrave;")
cText := STRTRAN(cText,CHR(192), "&Agrave;")

// ::: ACENTO CIRCUNFLEXO
// aA (acento circunflexo)
cText := STRTRAN(cText,CHR(226), "&acirc;")
cText := STRTRAN(cText,CHR(194), "&Acirc;")
// eE (acento circunflexo)
cText := STRTRAN(cText,CHR(234), "&ecirc;")
cText := STRTRAN(cText,CHR(202), "&Ecirc;")
// oO (acento circunflexo)
cText := STRTRAN(cText,CHR(244), "&ocirc;")
cText := STRTRAN(cText,CHR(212), "&Ocirc;")

// ::: TIL
// aA (til)
cText := STRTRAN(cText,CHR(227), "&atilde;")
cText := STRTRAN(cText,CHR(195), "&Atilde;")
// oO (til)
cText := STRTRAN(cText,CHR(245), "&otilde;")
cText := STRTRAN(cText,CHR(213), "&Otilde;")

// ::: CEDILHA
cText := STRTRAN(cText,CHR(231), "&ccedil;")
cText := STRTRAN(cText,CHR(199), "&Ccedil;")

// ::: ACENTO AGUDO
// aA (acento agudo)
cText := STRTRAN(cText,CHR(225), "&aacute;")
cText := STRTRAN(cText,CHR(193), "&Aacute;")

// eE (acento agudo)
cText := STRTRAN(cText,CHR(233), "&eacute;")
cText := STRTRAN(cText,CHR(201), "&Eacute;")

// iI (acento agudo)
cText := STRTRAN(cText,CHR(237), "&iacute;")
cText := STRTRAN(cText,CHR(205), "&Iacute;")

// oO (acento agudo)
cText := STRTRAN(cText,CHR(243), "&oacute;")
cText := STRTRAN(cText,CHR(211), "&Oacute;")

// uU (acento agudo)
cText := STRTRAN(cText,CHR(250), "&uacute;")
cText := STRTRAN(cText,CHR(218), "&Uacute;")

// ::: ENTER
cText := STRTRAN(cText,CHR(13)+CHR(10), "<br>")
cText := STRTRAN(cText,CHR(13), "<br>")
cText := STRTRAN(cText,CHR(10), "<br>")

Return cText
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACQtdTit  ºAutor  ³Rafael Rodrigues    º Data ³  12/Dez/03  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Conta quantos titulos                                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACMatPag( cNumRA, cNRDoc, cPrefixo )
Local cQuery
Local cArqTrb	:= CriaTrab( nil, .f. )
Local lRet
Local cAlias	:= Alias()

cQuery := "Select Count(*) QUANT "
cQuery += "  from "
cQuery += RetSQLName("SE1") + " SE1 "
cQuery += " where E1_FILIAL  = '"+xFilial("SE1")+"' "
cQuery += "   and E1_NUMRA   = '"+cNumRA+"' "
cQuery += "   and E1_NRDOC   = '"+cNRDoc+"' "
cQuery += "   and E1_PREFIXO = '"+cPrefixo+"' "
cQuery += "   and E1_SALDO   = 0 "
cQuery += "   and D_E_L_E_T_ <> '*' "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
TCSetField( cArqTrb, "QUANT", "N", 10, 0 )

lRet := ( cArqTrb )->QUANT > 0

( cArqTrb )->( dbCloseArea() )

dbSelectArea( if( Empty(cAlias), "JA2", cAlias ) )

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACRepAgoraºAutor  ³Rafael Rodrigues    º Data ³ 14/JAN/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se o aluno reprovou em determinada disciplina aindaº±±
±±º          ³no periodo letivo atual.                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACRepAgora( cNumRA, cCodCur, cDiscip )
Local lRet := .F.
Local cQuery
Local cArqTrb1 := CriaTrab(Nil,.F.)		//--> JC7
Local cArqTrb2 := CriaTrab(Nil,.F.)		//--> JBE
Local cArqTrb3 := CriaTrab(Nil,.F.)		//--> JAR

//--> Periodo no qual o aluno foi reprovado
cQuery := "Select Max(JC7_PERLET) JC7_PERLET "
cQuery += "  From "
cQuery += RetSQLName("JC7")+" JC7 "
cQuery += " Where JC7_FILIAL = '"+xFilial("JC7")+"' "
cQuery += "   and JC7_NUMRA  = '"+cNumRA+"' "
cQuery += "   and JC7_CODCUR = '"+cCodCur+"' "
cQuery += "   and JC7_DISCIP = '"+cDiscip+"' "
cQuery += "   and JC7_SITUAC in ('3','4','5','A') "
cQuery += "   and JC7_DPBAIX <> '1' "
cQuery += "   and D_E_L_E_T_ <> '*' "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb1, .F., .F. )

//--> Posiciona no Ultimo Periodo Letivo do Aluno
cQuery := "Select Max(JBE_PERLET) JBE_PERLET "
cQuery += "  From "
cQuery += RetSQLName("JBE")+" JBE "
cQuery += " Where JBE_FILIAL = '"+xFilial("JBE")+"' "
cQuery += "   and JBE_NUMRA  = '"+cNumRA+"' "
cQuery += "   and JBE_CODCUR = '"+cCodCur+"' "
cQuery += "   and D_E_L_E_T_ <> '*' "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb2, .F., .F. )

//--> Posiciona no Ultimo Periodo Letivo do Curso
cQuery := "Select Max(JAR_PERLET) JAR_PERLET "
cQuery += "  From "
cQuery += RetSQLName("JAR")+" JAR "
cQuery += " Where JAR_FILIAL = '"+xFilial("JAR")+"' "
cQuery += "   and JAR_CODCUR = '"+cCodCur+"' "
cQuery += "   and D_E_L_E_T_ <> '*' "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb3, .F., .F. )

If (cArqTrb1)->(JC7_PERLET) == (cArqTrb2)->(JBE_PERLET) .and. (cArqTrb2)->(JBE_PERLET) <> (cArqTrb3)->(JAR_PERLET)
	lRet := .T.
EndIf

(cArqTrb1)->( dbCloseArea() )
(cArqTrb2)->( dbCloseArea() )
(cArqTrb3)->( dbCloseArea() )

dbSelectArea("JA2")

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACRetDTP  º Autor ³ WILKER VALLADARES  º Data ³  21/11/03  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Retorna a data da prova selecionado pelo usuario web       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPC1 - Codigo do processo seletivo                        º±±
±±º          ³ EXPC2 - Codigo da inscricao                                º±±
±±º          ³ EXPD3 - Codigo da fase                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional - Processo Seletivo                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

FUNCTION ACRetDTP(cProcesso, cCandidato, cFase )
Local cRet   := ""
Local cQuery := ""
Local aRet	 := {}
Local lAgenda := ACUPD32()							//Controla se possui a UPDGE32

cQuery := " SELECT DISTINCT JAV_DTFASE  "
if lAgenda
	cQuery += " , JAV_HIFASE, JAV_HFFASE  "
endif
cQuery += " FROM "+RetSqlName("JAV")+" JAV "
cQuery += " WHERE JAV_FILIAL = "+valtosql( xFilial("JAV") )
if !Empty(cCandidato)
	cQuery += " AND JAV_CODCAN = "+valtosql(cCandidato)
endif

if !Empty(cProcesso)
	cQuery += " AND JAV_CODPRO = "+valtosql(cProcesso)
endif

if !Empty(cFase)
	cQuery += " AND JAV_CODFAS = "+valtosql(cFase)
endif

cQuery += " AND JAV.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQL", .F., .T.)

SQL->( dbGoTop() )

if lAgenda
	aRet := {SQL->JAV_DTFASE, SQL->JAV_HIFASE, SQL->JAV_HFFASE}	
else
	cRet := SQL->JAV_DTFASE
endif

SQL->( dbCloseArea() )
Return if(lAgenda, aRet, cRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACFina070 ºAutor  ³Rafael Rodrigues    º Data ³ 29/JAN/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descri‡„o ³Realiza as consequencias de uma baixa de titulo no modulo   ³±±
±±³          ³Gestao Educacional.                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ACFin070( <cPrf>, <cNum>, <cParc>, <cTipo> )                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC01: Prefixo do Titulo Baixado (OPCIONAL)                ³±±
±±³          ³ExpC02: Numero do Titulo Baixado  (OPCIONAL)                ³±±
±±³          ³ExpC03: Parcela do Titulo Baixado (OPCIONAL)                ³±±
±±³          ³ExpC04: Tipo do Titulo Baixado    (OPCIONAL)                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Eduardo Sz³20/07/06³103364³Adicionado validacao caso a rotina seja exe-³±±
±±³          ³        ³      ³cutada pelo FINA200, nao altera as proprie- ³±±
±±³          ³        ³      ³dades do Pergunte Anterior.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Eduardo Sz³04/08/06³104636³Alterada a forma de pesquisa de baixas, para³±±
±±³          ³        ³      ³que seja verificado se o codigo do cliente  ³±±
±±³          ³        ³      ³eh o do aluno ou de uma empresa.            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Karen H   ³23/11/06³108447³Inclusao de PE apos o pagamento da matricula³±±
±±³          ³        ³      ³para que seja gerado os boletos ja vencidos ³±±
±±³          ³        ³      ³                                            ³±±
±±³Fernando A³17/10/07³98034 ³Alteração para quando feita a baixa da matri³±±
±±³          ³        ³      ³cula pelo NCC atualizar o status do aluno.  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACFina070( cPrf, cNum, cParc, cTipo, lShowLog )

Local aArea		 := SE1->( GetArea() )
Local aLocal	 := {}
Local aDiscip	 := {}
Local nElemJC7   := 0
Local lCurExt    := .F.
Local cCursoExt  := ""
Local cPerLetExt := ""
Local nPosJBE
Local cTipoJAH   := ""
Local lMatricula := .F.
Local cQryJBK    := ""
Local nMaxDP 	 := 0
Local lACMSVAG 	 := GetNewPar("MV_ACMSVAG", "2") == "1" //Permite matricular o aluno sem vaga disponivel na turma
Local lPRXTUR	 := JBO->( FieldPos("JBO_PRXTUR") ) > 0 //Verifica se tem o campo JBO_PRXTUR na base
Local cTurma	 := ""
Local cPerAnt	 := ""
Local lTemPerAnt := .F.
Local lTemTur 	 := .F.
Local cOutPref   := ""
Local aCodCli	 := {}
Local lVincMat	 := .F.
Local aEstComp	 := {}
Local cCurAux	 := ""
Local cPerAux	 := ""
Local lACF070Bol := ExistBlock("ACF070Bol") 
Local lRetProc  := .T. // retorno do processamento de "ACGerBol"
Local nSE1Rec	:= SE1->( Recno() )
Local lACPromo  := GetNewPar( "MV_ACPromo", .F. ) // promove o aluno para o proximo periodo automaticamente, quando tiver bolsa 100%
Local lBolsaMat := .F.  // possui bolsa para matricula
Local cCodFin   := ""  // código do calendario financeiro
Local dJCCData  // data do calendario financeiro
Local dDataIni  // data de inicio do periodo  
Local lMatNCC   := .F.
Local nValReq   := 0
Local cSolic    := ""
Local cNunDoc 	:= ""	// numero do documento de matricula
Local cNaoCic   := ""                         
Local cHabili   := ""
Local aTurRec	:= {} // array contendo as turmas para reprocessar vagas                      
Local nInd		:= 0            
Local ljbeSeq 	:= JBE->(FieldPos("JBE_SEQ") > 0)

default cPrf	:= SE1->E1_PREFIXO
default cNum	:= SE1->E1_NUM
default cParc	:= SE1->E1_PARCELA
default cTipo	:= SE1->E1_TIPO

default lShowLog := .T.

if aPrefixo == NIL
	aPrefixo := ACPrefixo()
endif

cPrf	:= PadR( cPrf , TamSX3("E1_PREFIXO")[1] )
cNum	:= PadR( cNum , TamSX3("E1_NUM")[1] )
cParc	:= PadR( cParc, TamSX3("E1_PARCELA")[1] )
cTipo	:= PadR( cTipo, TamSX3("E1_TIPO")[1] )

SE1->( dbSetOrder(1) )

if ( SE1->( !eof() ) .and. SE1->( E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO ) == xFilial("SE1")+cPrf+cNum+cParc+cTipo ) .or. SE1->( dbSeek( xFilial("SE1")+cPrf+cNum+cParc+cTipo ) )
	
	If SE1->E1_SALDO == 0
		If SE1->E1_PREFIXO == aPrefixo[__REQ] .and. SE1->(FieldPos("E1_NRDOC")) # 0 .and. ! Empty( SE1->E1_NRDOC ) .and. SE1->E1_TIPO # MV_CRNEG
			// Executa o primeiro processo do Requerimento
			ACExecRegra1( AllTrim( SE1->E1_NRDOC ) )
		EndIf

		aCodCli := AcCodCliBx(SE1->E1_CLIENTE, SE1->E1_LOJA, SE1->E1_NUMRA)
						
		JA1->(dbSetOrder(1))
		JA2->(dbSetOrder(5))
		JBE->(dbSetOrder(3))
		JC7->(dbSetOrder(1))
		
		// Acerta o Status do candidato
		If !Empty( SE1->E1_INSCRIC ) .and. JA1->(dbSeek(xFilial("JA1")+SE1->E1_INSCRIC))
			Private M->JA1_TPCAND := JA1->JA1_TPCAND
			Private M->JA1_PROSEL := JA1->JA1_PROSEL
			Private cFase         := AllTrim(Posicione("SX5",1,xFilial("SX5") + "F6","X5_CHAVE"))
			
			JA1->(RecLock("JA1",.F.))
			JA1->JA1_STATUS := "03"
			JA1->(MsUnlock())
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Caso tenha a melhoria de Sub-Divisao (Tp. Candidato / Religiao / Deficiente)³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
		    If isInCallStack("FINA200") .or. isInCallStack("FINA740") .or.  isInCallStack("FINA330")
		    	//Se a rotina for chamada pela baixa CNAB ou compensacao, chamar funcao aca070Lugar para alocar candidato, pois 
		    	// nesta baixa não passa pela aca070lugar chamada no fina070  
				If JA1->( FieldPos( "JA1_TIPREL" )) > 0
					aLocal := Aca070Lugar( JA1->JA1_CODINS,JA1->JA1_LOCAL,,,,JA1->JA1_TPCAND,,,JA1->JA1_TIPDEF,JA1->JA1_TIPREL)
		   		Else
		   			aLocal := Aca070Lugar( JA1->JA1_CODINS,JA1->JA1_LOCAL,,,,JA1->JA1_TPCAND)			
		   		Endif
		    EndIf
		Endif
		
		//-- Ponto de Entrada para verificar prefixo especifico de matricula
		//-- Fabiana Leal Pereira - 19/07/06
		If ExistBlock("ACXFUPRE")
			cOutPref := ExecBlock("ACXFUPRE")
		EndIf
		                                                                  //FILIAL+CODCUR+PERLET+HABILI
		IF ( ( SE1->E1_PREFIXO == aPrefixo[__MAT] .Or. ( Posicione("JAR", 1, xFilial( "JAR" ) + Left( SE1->E1_NRDOC, 6) + Substr( SE1->E1_NRDOC, 7, 2), "JAR_COBMAT" ) == "2" ) ) .OR.; 
			IIf( !Empty(cOutPref), SE1->E1_PREFIXO == cOutPref, .F. )) .And.; 
			If( GetNewPar( "MV_ACMATBX", .F. ), ACMatBx(JA2->JA2_NUMRA,cPrf,SE1->E1_NRDOC,aPrefixo[__MAT]), .T. )
			    
			lCurExt    := Iif(Empty(Substr(SE1->E1_NRDOC,TamSX3("JBE_CODCUR")[1] + 1,2)), .T., .F.)
			cCursoExt  := Substr(SE1->E1_NRDOC,1,TamSX3("JBE_CODCUR")[1])
			cPerLetExt := Iif(Empty(Substr(SE1->E1_NRDOC,TamSX3("JBE_CODCUR")[1] + 1,2)), "01", Substr(SE1->E1_NRDOC,TamSX3("JBE_CODCUR")[1] + 1,2))
			
			If lNaoCic .and. Posicione("JAH",1, xFilial("JAH") + cCursoExt, "JAH_MANCIC" ) == "1"
				If Empty(Substr(SE1->E1_NRDOC,TamSX3("JBE_CODCUR")[1] + 1,2))
				 
					// para os cursos nao ciclicos verifica periodo ativo pois o nrdoc grava apenas o curso vigente
					cQuery := " select jbe.JBE_ANOLET, jbe.JBE_PERIOD,jbe.JBE_HABILI "
					cQuery += "   from "+RetSqlName("JBE")+" jbe "
					cQuery += "  where jbe_filial = '"+xFilial("JBE")+"' "
					cQuery += "    and jbe_codcur = '"+cCursoExt+"' "
					cQuery += "    and jbe_numra  = '"+JA2->JA2_NUMRA+"' "
					cQuery += "    and jbe_ativo  = '1'"
					cQuery += "    and jbe_situac = '2'"
					cQuery += "    and d_e_l_e_t_ = ' ' "
					
					cQuery := ChangeQuery( cQuery )
					dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TRC", .F., .F. )
					if TRC->(!eof())
						cPerLetExt := A351GetPer(cCursoExt, TRC->JBE_ANOLET, TRC->JBE_PERIOD)  
						cHabili := TRC->JBE_HABILI
					EndIf
					TRC->( DBCloseArea() )
				Else
			If JBE->( !dbSeek( xFilial("JBE") + "1" + JA2->JA2_NUMRA + cCursoExt  + cPerletExt ) )
				JBE->( dbSeek( xFilial("JBE") + "2" + JA2->JA2_NUMRA + cCursoExt  + cPerletExt ) )
			Endif
					cHabili := JBE->JBE_HABILI
					
				EndIf	
			Else
			
				If JBE->( !dbSeek( xFilial("JBE") + "1" + JA2->JA2_NUMRA + cCursoExt  + cPerletExt ) )
					JBE->( dbSeek( xFilial("JBE") + "2" + JA2->JA2_NUMRA + cCursoExt  + cPerletExt ) )
				Endif
				cHabili := JBE->JBE_HABILI
			EndIf    
			    
			JBE->(dbSetOrder(1))
			                 
			lVincMat := ACVincMat(JA2->JA2_NUMRA,cCursoExt,cPerLetExt,cHabili)
			
			If lCurExt .And. lVincMat
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Faz uma reserva para o aluno.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If AcaVerJAR(cCursoExt, cPerLetExt, cHabili, 1) 
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Grava um registro na Movimentacao de Reservas. ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					JBM->(RecLock("JBM", .T.))
					JBM->JBM_FILIAL := xFilial("JBM")
					JBM->JBM_NUM    := GetSXENum("JBM", "JBM_NUM")
					JBM->JBM_TIPO   := "2"
					JBM->JBM_CODIDE := JA2->JA2_NUMRA
					JBM->JBM_DATA   := dDataBase
					JBM->JBM_CURSO  := cCursoExt
					JBM->JBM_PERLET := cPerLetExt
					JBM->JBM_HABILI := cHabili
					JBM->(MsUnLock())
					ConfirmSX8()
				Else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Grava um registro no Arquivo de Lista de Espera (JBB). ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					JBB->(RecLock("JBB", .T.))
					
					JBB->JBB_FILIAL := xFilial("JBB")
					JBB->JBB_NUMRA  := JA2->JA2_NUMRA
					JBB->JBB_CODCUR := cCursoExt
					JBB->JBB_SEQUEN := GetSXENum("JBB", "JBB_SEQUEN")
					JBB->JBB_DTINSC := dDataBase
					
					JBB->(MsUnLock())
					ConfirmSX8()
				EndIf
				
			Else
				// alimenta as variaveis auxiliares
				cCurAux := Substr(SE1->E1_NRDOC,1,TamSX3("JBE_CODCUR")[1])
				cPerAux := Substr(SE1->E1_NRDOC,TamSX3("JBE_CODCUR")[1] + 1,2)
				if !lNaoCic
					// verifica se deve realizar o procesamento
					lProc := JBE->(dbSeek(xFilial("JBE")+JA2->JA2_NUMRA+cCurAux+cPerAux))
				else
					// para os cursos nao ciclicos verifica periodo ativo pois o nrdoc grava apenas o curso vigente
					cQuery := " select jbe.r_e_c_n_o_ jberec "
					cQuery += "   from "+RetSqlName("JBE")+" jbe "
					cQuery += "  where jbe_filial = '"+xFilial("JBE")+"' "
					cQuery += "    and jbe_codcur = '"+cCurAux+"' "
					cQuery += "    and jbe_numra  = '"+JA2->JA2_NUMRA+"' "
					cQuery += "    and jbe_ativo  = '2'"
					cQuery += "    and jbe_situac = '1'"
					cQuery += "    and d_e_l_e_t_ = ' ' "
					
					cQuery := ChangeQuery( cQuery )
					dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TRC", .F., .F. )
					
					if TRC->(!eof())
						JBE->( dbGoto(TRC->JBEREC) )
						cPerAux := JBE->JBE_PERLET
						lProc := .T.
					else
						lProc := .F.
					endif
					TRC->( dbCloseArea() )
				endif
				
				if lProc
					while JBE->( !eof() .and. JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET == xFilial("JBE")+JA2->JA2_NUMRA+cCurAux+cPerAux)
						if JBE->JBE_SITUAC <> "2" .or. !JBE->JBE_ATIVO $ "1|3"
							
							nPosJBE := JBE->( Recno() )
							
							cTipoJAH := Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_TIPO")
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Verifica se o aluno ja esta alocado em alguma turma, ou qual sera a turma em que sera alocado     ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							if Empty(JBE->JBE_TURMA)// .and. lPRXTUR //Se o aluno ainda nao estah vinculado a nenhuma turma, verifica se foi informada a turma de destino no periodo anterior (JBO_PRXTUR)
								cPerAnt := StrZero( Val(JBE->JBE_PERLET)-1, TamSX3("JBE_PERLET")[1] ) //Pega o periodo letivo anterior cursado pelo aluno
								JBO->( dbSetOrder(1) ) //JBO_FILIAL+JBO_CODCUR+JBO_PERLET+JBO_HABILI+JBO_TURMA
								
								//Verifica se existe periodo letivo anterior para pegar a Proxima turma de alocacao do aluno do campo JBO->JBO_PRXTUR
								if JBE->(dbSeek(xFilial("JBE")+JBE->JBE_NUMRA+JBE->JBE_CODCUR+cPerAnt))
									lTemPerAnt := .T.
									//Pesquisa a turma que o aluno estava alocado no periodo anterior
									JBO->(dbSeek(xFilial("JBO")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+JBE->JBE_TURMA))
									cTurma := if (lPRXTUR .and. !Empty(JBO->JBO_PRXTUR), JBO->JBO_PRXTUR, JBO->JBO_TURMA)
									JBE->( dbGoTo( nPosJBE ) )
									if JBO->(dbSeek(xFilial("JBO")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+cTurma))
										//Verifica se tem vaga na turma
										if AcaVerJBO(JBO->JBO_CODCUR, JBO->JBO_PERLET, JBO->JBO_HABILI, cTurma, 4)
											cTurma := JBO->JBO_TURMA
											lTemTur := .T.
										else
											cTurma  := ""
											lTemTur := .F.
										endif
									else
										cTurma  := ""
										lTemTur := .F.
									endif
								endif
								//Se nao tiver periodo letivo anterior ou nao existe a mesma turma cadastrada p/ o proximo periodo letivo com vaga,
								//procura pela primeira turma que tenha vaga disponivel
								if !lTemPerAnt .or. !lTemTur
									JBE->( dbGoTo( nPosJBE ) )
									JBO->( dbSeek(xFilial("JBO")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI) )
									while JBO->( !EoF() .and. JBO_CODCUR+JBO_PERLET+JBO_HABILI ==  JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI )
										//Verifica se tem vaga na turma
										if AcaVerJBO(JBO->JBO_CODCUR, JBO->JBO_PERLET, JBO->JBO_HABILI, JBO->JBO_TURMA, 4)
											cTurma  := JBO->JBO_TURMA
											lTemTur := .T.
											Exit
										endif
										JBO->( dbSkip() )
									end
								endif
								
								//Se nao encontrou vaga em nenhuma turma e se o paramatro MV_ACMSVAG estiver ativo,
								//aloca o aluno na primeira turma encontrada, mesmo nao tendo vaga disponivel na turma
								if !lTemTur .and. lACMSVAG
									if JBO->( dbSeek(xFilial("JBO")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI) )
										cTurma := JBO->JBO_TURMA
									else
										cTurma := ""
									endif
								endif
							else
								cTurma := JBE->JBE_TURMA
							endif
							
							// Verifica se o aluno esta no primeiro periodo letivo do curso ou se eh o primeiro periodo dele no curso
							// se afirmativo, ativa a matricula do aluno, caso contrario, chama a rotina de promocao de alunos.
							if cTipoJAH == "004" //EAD
								
								JBE->( dbGoTo( nPosJBE ) )
								
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Filtra o Arquivo JBK (Header da Grade do Aluno).                   ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								cQryJBK := "select JBK.* "
								cQryJBK += "  from " + RetSqlName("JBK") + " JBK, "
								cQryJBK +=             RetSqlName("JAR") + " JAR, "
								cQryJBK +=             RetSqlName("JAH") + " JAH, "
								cQryJBK +=             RetSqlName("JAF") + " JAF "
								cQryJBK += " where JBK_FILIAL = '" + xFilial("JBK") + "' "
								cQryJBK += "   and JAR_FILIAL = '" + xFilial("JAR") + "' "
								cQryJBK += "   and JAH_FILIAL = '" + xFilial("JAH") + "' "
								cQryJBK += "   and JAF_FILIAL = '" + xFilial("JAF") + "' "
								cQryJBK += "   and JBK_CODCUR = '" + JBE->JBE_CODCUR+ "' "
								cQryJBK += "   and JBK_CODCUR = JAR_CODCUR "
								cQryJBK += "   and JBK_PERLET = JAR_PERLET "
								cQryJBK += "   and JBK_HABILI = JAR_HABILI "
								cQryJBK += "   and JAR_ANOLET = '" + JBE->JBE_ANOLET + "' "
								cQryJBK += "   and JAR_PERIOD = '" + JBE->JBE_PERIOD + "' "
								cQryJBK += "   and JBK_CODCUR = JAH_CODIGO "
								cQryJBK += "   and JAH_CURSO  = JAF_COD "
								cQryJBK += "   and JAH_TIPO   = '004'   "
								// verificar versao jar
								cQryJBK += "   and JAH_VERSAO = JAF_VERSAO "
								cQryJBK += "   and JBK.D_E_L_E_T_ <> '*' "
								cQryJBK += "   and JAR.D_E_L_E_T_ <> '*' "
								cQryJBK += "   and JAH.D_E_L_E_T_ <> '*' "
								cQryJBK += "   and JAF.D_E_L_E_T_ <> '*' "
								cQryJBK += " order by JBK_FILIAL, JBK_CODCUR, JBK_PERLET, JBK_HABILI, JBK_TURMA "
								
								cQryJBK := ChangeQuery(cQryJBK)
								dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryJBK),"QRY_JBK",.T.,.T.)
								
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Grava os Arquivos referentes a Grade Curricular.        ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								nMaxDP := Posicione("JAR",1,xfilial("JAR")+JBE->JBE_CODCUR+JBE->JBE_PERLET,"JAR_DPMAX")
								
								lMatricula := Aca350Mat(JBE->JBE_PERLET,JBE->JBE_HABILI,JA2->JA2_NUMRA,JBE->JBE_CODCUR,cTurma,.T.,,"QRY_JBK","",nMaxDp)
								
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Ativa periodo atual e desabilita o anterior na baixa do titulo³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
								Processa( { || ADesperAnt(jbe->jbe_numra, jbe->jbe_codcur, jbe->jbe_perlet, jbe->jbe_habili,cTurma,iif(ljbeSeq,jbe->jbe_seq,"")) }, STR0209+jbe->jbe_numra)
								QRY_JBK->( dbclosearea() )
								dbselectarea("JBE")
								
							else
								
							// Se nao eh o primeiro periodo letivo do aluno no curso, chama a rotina de promocao,
							// que ativa o periodo atual e desativa o periodo anterior; caso contrario, apenas ativa o periodo atual
							if "*"$SE1->E1_NRDOC
								JBE->( dbSetOrder(3) )
								if JBE->( dbSeek( xFilial("JBE")+"1"+JA2->JA2_NUMRA+Left(SE1->E1_NRDOC, TamSX3("JBE_CODCUR")[1]) ) )
									RecLock("JBE", .F.)
									JBE->JBE_ATIVO  := "2" // Ativo
									JBE->JBE_MENSAG := ""  //Limpa o campo JBE_MENSAG
									JBE->(MsUnLock())
								endif
									
								JBE->( dbGoTo( nPosJBE ) )
								RecLock("JBE", .F.)
								JBE->JBE_ATIVO  := "1" // Ativo
								JBE->JBE_SITUAC := "2" // Matricula
								JBE->JBE_MENSAG := ""  //Limpa o campo JBE_MENSAG
								JBE->(MsUnLock())
							elseif Posicione("JBE",1,xFilial("JBE")+JA2->JA2_NUMRA+cCurAux, "JBE_PERLET") <> cPerAux
								JBE->( dbGoTo( nPosJBE ) )    
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Alteração de chamada de função de geração Pré-Matrícula no    ³
								//³momento das baixas do título, não há necessidade de tal vali  ³
								//³dação, pois o sistema já efetua a mesma durante a Promoção.   ³
								//³A consitência somente deve encontrar-se ativando-se o período ³
								//³atual e efetuando a desativação dos períodos (para o Curso em ³
								//³questão), anteriores.                                         ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
								Processa( { || ADesperAnt(jbe->jbe_numra, jbe->jbe_codcur, jbe->jbe_perlet, jbe->jbe_habili,cTurma,iif(ljbeSeq,jbe->jbe_seq,"")) }, STR0209+jbe->jbe_numra)
								//Acaa350(JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, cTurma, lShowLog, nSE1Rec )                  
								JBE->( dbGoTo( nPosJBE ) )
								Pergunte("FIN070",.F.)
								
								//para recalculo das vagas e reservas
								If aScan( aTurRec, {|x| x[1]+x[2]+x[3]+x[4] == JBE->JBE_CODCUR + JBE->JBE_PERLET + JBE->JBE_TURMA + JBE->JBE_HABILI } ) == 0
									aAdd( aTurRec, { JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_TURMA, JBE->JBE_HABILI } )  
								EndIf	
								//Caso o seja de um req. externo, altera seu JA2_STATUS para ATIVO
								if alltrim(JA2->JA2_STATUS) != "1"
									RecLock('JA2',.F.)
									JA2->JA2_STATUS := '1'
									JA2->(msUnlock())
								endif   
							else
								JBE->( dbGoTo( nPosJBE ) )
								if ACVincMat( JA2->JA2_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI )
									If ExistBlock("ACAtAlu1")
										U_ACAtAlu1("JBE")
									EndIf
									
									if !Empty(cTurma)
										// Muda a situacao da grade do aluno
										JBE->(RecLock("JBE", .F.))
										JBE->JBE_TURMA  := cTurma
										JBE->JBE_ATIVO  := "1" // Ativo
										JBE->JBE_SITUAC := "2" // Matricula
										JBE->JBE_MENSAG := ""  //Limpa o campo JBE_MENSAG
										JBE->(MsUnLock())

										If ExistBlock("ACAtAlu2")
											U_ACAtAlu2("JBE")
										EndIf
	
										If ExistBlock("ACAtAlu1")
											U_ACAtAlu1("JA2")
										EndIf

										If JA2->JA2_STATUS <> "1"
											// Altera o status do aluno, transformando-o de Provisorio em Efetivo.
											JA2->(RecLock("JA2", .F.))
											JA2->JA2_STATUS := "1"  // 1=Efetivo
											JA2->(MsUnLock())
										EndIf
											
										If ExistBlock("ACAtAlu2")
											U_ACAtAlu2("JA2")
										EndIf
											
										// Efetiva uma reserva para o aluno.
										AcaVerJAR(JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, 3)
										
										// Atualiza a reserva no Arquivo JBO (Itens de Curso x Salas).
										AcaVerJBO(JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, cTurma, 3)
											
										// Efetiva a reserva da disciplina na sala de aula.
										aDiscip := {}
										If JC7->(dbSeek(xFilial("JC7")+JBE->JBE_NUMRA+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+cTurma))
											WHILE JC7->JC7_FILIAL+JC7->JC7_NUMRA+JC7->JC7_CODCUR+JC7->JC7_PERLET+JC7->JC7_HABILI+JC7->JC7_TURMA == xFilial("JC7")+JBE->JBE_NUMRA+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+cTurma .and. ! JC7->(Eof())
												If Posicione("JAS",2,xFilial("JAS") + JC7->JC7_CODCUR + JC7->JC7_PERLET + JC7->JC7_HABILI + JC7->JC7_DISCIP,"JAS_ESCDIA") == "1"
													nElemJC7 := Ascan(aDiscip, { |x| x[1] + x[2] + x[3] + x[4] + x[5] + x[6] + x[7] + x[8] == JC7->JC7_DISCIP + JC7->JC7_CODLOC + JC7->JC7_CODPRE + JC7->JC7_ANDAR + JC7->JC7_CODSAL + JC7->JC7_DIASEM + JC7->JC7_HORA1 + JC7->JC7_HORA2 })
												Else
													nElemJC7 := Ascan(aDiscip, { |x| x[1] + x[2] + x[3] + x[4] + x[5] == JC7->JC7_DISCIP + JC7->JC7_CODLOC + JC7->JC7_CODPRE + JC7->JC7_ANDAR + JC7->JC7_CODSAL })
												EndIf
												
												if Empty(nElemJC7)
													AcaVerJCE( JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_HABILI, JC7->JC7_TURMA, JC7->JC7_DISCIP, JC7->JC7_CODLOC, JC7->JC7_CODPRE, JC7->JC7_ANDAR, JC7->JC7_CODSAL, JC7->JC7_DIASEM, JC7->JC7_HORA1, JC7->JC7_HORA2, 3 )
													aadd(aDiscip, { JC7->JC7_DISCIP, JC7->JC7_CODLOC, JC7->JC7_CODPRE, JC7->JC7_ANDAR, JC7->JC7_CODSAL, JC7->JC7_DIASEM, JC7->JC7_HORA1, JC7->JC7_HORA2 })
												EndIf
												JC7->(dbSkip())
											END
										else
											//Gera alocacao do aluno na JC7
											Ac350GerJC7(JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, cTurma, , , , , )
										endif
										
										// Exclui a reserva no Arquivo JBM (Movimentacao de Reservas).
										JBM->(dbSetOrder(2))
										If JBM->(dbSeek(xfilial("JBM")+PADR(JA2->JA2_NUMRA,TamSx3("JBM_CODIDE")[1])+"2"+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+cTurma))
											JBM->(RecLock("JBM", .F.))
											JBM->(dbDelete())
											JBM->(MsUnLock())
										EndIf
										// inclusao de PE para geracao de boletos ja vencidos de alunos que efetivaram a 
										// matricula apos o vencimento da mensalidade
										// Analista Karen Honda 22/11/06 BOPS 108447
										If lACF070Bol                                
											lRetProc := ExecBlock("ACF070Bol")
										EndIf
									else
										JBE->(RecLock("JBE", .F.))
										JBE->JBE_MENSAG := "Não existe turma disponível para alocar o aluno." //str0194
										JBE->(MsUnLock())
									endif
								endif
							endif
							
							If TCCanOpen(RetSqlName("JJ2"))
								JJ2->( dbSetOrder( 1 ) )
					   			If JJ2->( dbSeek( xFilial( "JJ2" ) + JBE->JBE_NUMRA + JBE->JBE_CODCUR ) )
					   				While xFilial( "JJ2" )+ JBE->JBE_NUMRA + JBE->JBE_CODCUR  == AllTrim( JJ2->JJ2_FILIAL + JJ2->JJ2_NUMRA + JJ2->JJ2_CURSO ) .and. !JJ2->(Eof())
										RecLock( "JJ2", .F. )	
										If JBE->JBE_ATIVO == "1"
											JJ2->JJ2_ATIVO  := "1"	
										Else
											JJ2->JJ2_ATIVO  := "2"  
										Endif
						   				JJ2->( MsUnlock() )
						   			   
						   				JJ2->(dbSkip())
						   			End 
						   			If JBE->JBE_ATIVO == "1"  
						   			
						   				cQuery1 := " UPDATE "
								   		cQuery1 += " " + RetSQLName("SE1") + " "
								   		cQuery1 += " SET E1_NUMPRO = '' "
										cQuery1 += " where E1_FILIAL = '"+xFilial("SE1")+"' "
										cQuery1 += " and E1_NUMRA = '"+ JBE->JBE_NUMRA +"' "
									   	cQuery1 += "  and Substring(E1_NRDOC,1,"+Str(Tamsx3("JAH_CODIGO")[1])+") = '"+ JBE->JBE_CODCUR +"' " 
									  	cQuery1 += " and D_E_L_E_T_ = ' '         "  
									   	
										TcSqlExec( cQuery1 )
									Endif
							    Endif
							Endif
							ACDifer(JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, .T., .F.)

							//**************************************************************************//
							// Verifica se deve promover o aluno para o próximo período, se o mesmo ainda
							// esteja cursando o período atual e foi realizado a promoção do aluno com 
							// bolsa de 100%.
							//*************************************************************************//	
							If lACPromo 
								
								//verifica se existe bolsa para matricula
								JC5->(dbSetOrder(1))
								JC5->(dbSeek(xFilial("JC5")+JA2->JA2_NUMRA))

								cCodfin :=Posicione("JB5",1,xFilial("JB5")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+"01", "JB5_CODFIN" )
								dJCCData:=Posicione("JCC",4,xFilial("JCC")+cCodfin+"01", "JCC_DATA" )
						
								WHILE JC5->JC5_FILIAL == xFilial("JC5") .and. JC5->JC5_NUMRA == JA2->JA2_NUMRA .and. ! JC5->(Eof())
					    
									If Empty(JC5->JC5_CURSO) .or. JC5->JC5_CURSO == JBE->JBE_CODCUR							
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³Se a bolsa ainda for valida ou nao houver validade informada, realiza o desconto³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ							
										IF JC5->JC5_DTVAL1 <= dJCCData .and. JC5->JC5_DTVAL2 >= dJCCData .Or. (Empty(JC5->JC5_DTVAL1) .And. Empty(JC5->JC5_DTVAL2))
											If (Empty(Alltrim(JC5->JC5_MATR)) .Or. JC5->JC5_MATR == "1") .and. JC5->JC5_PERBOL = 100 //Permite gerar matricula com valor da bolsa
												lBolsaMat := .T.
											Endif
						   				ENDIF
					   				ENDIF
							
									JC5->(dBSkip())
								ENDDO
						 
								dDataIni := Posicione("JAR",1,xfilial("JAR")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI,"JAR_DATA1")

						    	If JBE->JBE_PERLET <> "01" .and. dDataBase < dDataIni  .and. lBolsaMat
						    		// não ativa o próximo periodo
									RecLock("JBE", .F.)
									JBE->JBE_ATIVO  := "2" // não Ativo
									JBE->JBE_MENSAG := STR0200 //"Aluno matriculado porém não ativo, devido período atual não iniciado. Verificar data de início e término do período."
									JBE->(MsUnLock())
                               
									cPerAnt := StrZero( Val(JBE->JBE_PERLET)-1, TamSX3("JBE_PERLET")[1] ) //Pega o periodo letivo anterior cursado pelo aluno

                               		//localiza o periodo anterior e ativa                              
									JBE->(DbSetOrder(1)) //JBE_FILIAL, JBE_NUMRA, JBE_CODCUR, JBE_PERLET, JBE_HABILI, JBE_TURMA, R_E_C_N_O_, D_E_L_E_T_
									If JBE->( DBSeek( xFilial( "JBE" ) + JBE->JBE_NUMRA + JBE->JBE_CODCUR + cPerAnt + JBE->JBE_HABILI + cTurma ) )
										RecLock("JBE", .F.)
										JBE->JBE_ATIVO  := "1" // Ativo
										JBE->JBE_MENSAG := ""  //Limpa o campo JBE_MENSAG
										JBE->(MsUnLock())
									Endif  
									
									If TCCanOpen(RetSqlName("JJ2"))
										JJ2->( dbSetOrder( 1 ) )
							   			If JJ2->( dbSeek( xFilial( "JJ2" ) + JBE->JBE_NUMRA + JBE->JBE_CODCUR ) )
							   				While xFilial( "JJ2" )+ JBE->JBE_NUMRA + JBE->JBE_CODCUR  == AllTrim( JJ2->JJ2_FILIAL + JJ2->JJ2_NUMRA + JJ2->JJ2_CURSO ) .and. !JJ2->(Eof())
												RecLock( "JJ2", .F. )	
												If JBE->JBE_ATIVO == "1"
													JJ2->JJ2_ATIVO  := "1"	
												Else
													JJ2->JJ2_ATIVO  := "2"  
												Endif
								   				JJ2->( MsUnlock() )
								   			   
								   				JJ2->(dbSkip())
								   			End  
								   			If JBE->JBE_ATIVO == "1"  
						   			
								   				cQuery1 := " UPDATE "
										   		cQuery1 += " " + RetSQLName("SE1") + " "
										   		cQuery1 += " SET E1_NUMPRO = '' "
												cQuery1 += " where E1_FILIAL = '"+xFilial("SE1")+"' "
												cQuery1 += " and E1_NUMRA = '"+ JBE->JBE_NUMRA +"' "
											   	cQuery1 += "  and Substring(E1_NRDOC,1,"+Str(Tamsx3("JAH_CODIGO")[1])+") = '"+ JBE->JBE_CODCUR +"' " 
											  	cQuery1 += " and D_E_L_E_T_ = ' '         "  
											   	
												TcSqlExec( cQuery1 )
											Endif
									    Endif
									Endif
									ACDifer(JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, .T., .F.)
									
                           		EndIf
							
							EndIf 
							
						endif
					EndIf
					JBE->( dbSkip() )
				End
			endif
		Endif
		Else
			//Verifica se o titulo eh de matricula; neste caso, devera realizar o estorno.
			If ExistBlock("ACXFUPRE")
				cOutPref := ExecBlock("ACXFUPRE")
			EndIf
			aCodCli := AcCodCliBx(SE1->E1_CLIENTE, SE1->E1_LOJA, SE1->E1_NUMRA) 
			nValReq := SE1->E1_VALOR 
			cSolic  := AllTrim(SE1->E1_NUMRA)
			 
			SE1->( dbSetOrder(18) ) // Ordem: RA + Vencimento + Prefixo
			SE1->( dbSeek( xFilial("SE1") + cSolic ) )	
			While SE1->( ! eof() .And. E1_FILIAL + E1_NUMRA   == xFilial("SE1") + cSolic )
				If SE1->E1_PREFIXO == aPrefixo[__MAT] .and. SE1->E1_VALOR == nValReq 
					lMatNCC := .T.
					cNunDoc	:= SE1->E1_NRDOC
				Endif				
				SE1->( dbSkip() )								
			End
			JA2->(dbSetOrder(5))
			If cTipo == "NCC" .And. JA2->(dbSeek(xFilial("JA2")+aCodCli[1,1]+aCodCli[1,2])) .And. lMatNCC
				JBE->(DbSetOrder(3)) //JBE_FILIAL+JBE_ATIVO+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA
				If JBE->( DbSeek( xFilial( "JBE" ) + "1" + JA2->JA2_NUMRA + Left(cNunDoc, TamSX3("JBE_CODCUR")[1]) ) )  
					If JBE->JBE_SITUAC == "2" //Matriculado
						JBE->(RecLock("JBE", .F.))
						JBE->JBE_ATIVO  := "2"
						JBE->JBE_SITUAC := "1" //Pre-matriculado
						JBE->JBE_MENSAG := ""
						JBE->(MsUnLock()) 
						
						If TCCanOpen(RetSqlName("JJ2"))
							JJ2->( dbSetOrder( 1 ) )
				   			If JJ2->( dbSeek( xFilial( "JJ2" ) + JBE->JBE_NUMRA + JBE->JBE_CODCUR ) )
				   				While xFilial( "JJ2" )+ JBE->JBE_NUMRA + JBE->JBE_CODCUR  == AllTrim( JJ2->JJ2_FILIAL + JJ2->JJ2_NUMRA + JJ2->JJ2_CURSO ) .and. !JJ2->(Eof())
									RecLock( "JJ2", .F. )	
									JJ2->JJ2_ATIVO  := "2"	
					   				JJ2->( MsUnlock() )
					   			   
					   				JJ2->(dbSkip())
					   			End
					   				
				   				cQuery1 := " UPDATE "
						   		cQuery1 += " " + RetSQLName("SE1") + " "
						   		cQuery1 += " SET E1_NUMPRO = '' "
								cQuery1 += " where E1_FILIAL = '"+xFilial("SE1")+"' "
								cQuery1 += " and E1_NUMRA = '"+ JBE->JBE_NUMRA +"' "
							   	cQuery1 += "  and Substring(E1_NRDOC,1,"+Str(Tamsx3("JAH_CODIGO")[1])+") = '"+ JBE->JBE_CODCUR +"' " 
							  	cQuery1 += " and D_E_L_E_T_ = ' '         "  
							   	
								TcSqlExec( cQuery1 )
						
						    Endif
						Endif
						ACDifer(JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, .T., .F.)
					EndIf
					
				Endif
				aEstComp := {} 
				aEstComp := GetAdvFVal( "JBE", { "JBE_CODCUR", "JBE_PERLET", "JBE_HABILI", "JBE_TURMA" }, xFilial( "JBE" ) + AllTrim( "2" ) + JA2->JA2_NUMRA, 3 )
				JBE->(DbSetOrder(1)) 
				If JBE->( DbSeek( xFilial( "JBE" ) + JA2->JA2_NUMRA + aEstComp[1] + aEstComp[2] + aEstComp[3] + aEstComp[4]))									
					JBE->(RecLock("JBE", .F.))
					If JBE->JBE_SITUAC <> "2" //Matriculado
						JBE->JBE_ATIVO  := "1" // Ativo
						JBE->JBE_SITUAC := "2" // Matricula
				   		JBE->JBE_MENSAG := ""  //Limpa o campo JBE_MENSAG
				   		JBE->(MsUnLock()) 
					Endif
					If JA2->JA2_STATUS <> "1"		
			   			JA2->(RecLock("JA2", .F.))
			   			JA2->JA2_STATUS := "1"
			   			JA2->(MsUnLock())
			   		Endif  
			   	Endif
		
			Endif
		Endif
	Endif
ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Recalcula as vagas do curso, periodo letivo e turma³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nInd := 1 to Len(aTurRec)
	ACM010Rec( aTurRec[nInd,1], aTurRec[nInd,2], aTurRec[nInd,3], aTurRec[nInd,4] )
Next nInd

SE1->( RestArea( aArea ) )

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se a rotina foi chamada pelo FINA200, garante que o pergunte anterior fique na memoria³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If FunName() == "FINA200"
	pergunte("AFI200",.F.)
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ GELoad   ³ Autor ³ Gustavo Henrique      ³ Data ³ 16/02/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Executa funcoes de abertura do modulo                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Executada na abertura do modulo GE, apos a abertura das    ³±±
±±³          ³ tabelas.                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GELoad()
Local aAlias 	:= {}
Local nVal   	:= 0  
Local cParVisib	:= GetNewPar( "MV_ACVISIB", "222222" )  	//Parametro que controla a regra da visibilidade

local cNumBco     := PadR( GetMV( "MV_ACRBCO"  ), TamSX3("A6_COD")[1] )
local cNumAge     := PadR( GetMV( "MV_ACRAGEN" ), TamSX3("A6_AGENCIA")[1] )
local cNumCon     := PadR( GetMV( "MV_ACRCON"  ), TamSX3("A6_NUMCON")[1] )

GEAjustaSX()   

ACGravaSED( &(GetMV("MV_ACNATMT")), &(GetMV("MV_ACNATMT")) )
ACGravaSED( &(GetMV("MV_ACNATPS")), &(GetMV("MV_ACNATPS")) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Garante a criação da tabela JGX se a sua estrutura estiver no dicionario de dados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if AliasInDic( "JGX" )
	dbSelectArea( "JGX" )
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Acessa as tabelas de menu web para garantir que serão criadas e alimentadas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JDG")
dbSelectArea("JDH")

If Empty(GetMv("MV_ACHOST"))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Endereço externo do Servidor Web dos portais não        ³
	//³informado. Caso o mesmo não seja informado acarretará   ³
	//³não-conformidades na visualização das imagens.          ³
	//³Através do configurador atualizar o parametro MV_ACHOST ³
	//³com o endereço externo do servidor Web da instituição   ³
	//³de ensino.   Ex.http://www.instituicao.br               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Help("",1,"ACAXFUN_11")
Endif

If Empty(GetMv("MV_ACLHOST"))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Endereço interno do Servidor Web dos portais não informado. ³
	//³Caso o mesmo não seja informado acarretará                  ³
	//³não-conformidades na visualização das imagens.              ³
	//³Através do configurador atualizar o parametro MV_ACLHOST    ³
	//³com o endereço interno do servidor Web da instituição       ³
	//³de ensino. Ex. http://nome-do-servidor-web                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Help("",1,"ACAXFUN_12")
Endif

If Empty(cNumBco) .or. Empty(cNumAge) .or. Empty(cNumCon)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Numero do banco, agencia ou conta nao foram informados.        ³
	//³Caso os mesmos não sejam informados, acarretará                ³
	//³não-conformidades na solicitacao de requerimentos.             ³
	//³Através do configurador atualizar os parametros MV_ACRBCO      ³
	//³com o numero do banco, MV_ACRAGEN com o numero da agencia e    ³
	//³NV_ACRCON com o numero da conta utilizado pela instituicao     ³
	//³de ensino. Ex. MV_ACRBCO=341/MV_ACRAGEN=0112/MV_ACRCON=34123-4 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Help("",1,"ACAXFUN_13")
	
else
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o banco informado nos parametros MV_ACRBCO, MV_ACRAGEN, MV_ACRCON, estao ³
	//³ cadastrados na tabela de bancos (SA6)                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SA6->( dbSetOrder( 1 ) )	// A6_FILIAL + A6_COD + A6_AGENCIA + A6_NUMCON
	
	if ! SA6->( dbSeek( xFilial("SA6") + cNumBco + cNumAge + cNumCon ) )
		
		RecLock( "SA6", .T. )
		SA6->A6_FILIAL 	:= xFilial("SA6")		
		SA6->A6_COD		:= cNumBco
		SA6->A6_AGENCIA	:= cNumAge
		SA6->A6_NUMCON	:= cNumCon
		SA6->A6_NOME	:= "BANCO PADRAO"
		SA6->( MsUnlock() )
		
	endif
	
endif

SX6->(dbSetOrder(1))
if SX6->(!dbSeek(xFilial("SX6") + "MV_ACBOLEM"))
	RecLock("SX6", .T.)
	SX6->X6_FIL		:= xFilial("SX6")
	SX6->X6_VAR		:= "MV_ACBOLEM"
	SX6->X6_TIPO	:= "L"	
	SX6->X6_DESCRIC	:= "Indica se vai gravar o campo E1_VLBOLSA"
	SX6->X6_DESC1	:= "para alunos com bolsa do tipo empresa"
	SX6->X6_CONTEUD	:= ".F."
	SX6->X6_PROPRI	:= "S"
	SX6->X6_PYME	:= "S"	
	MsUnLock()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetuar a chamada a tela para seleção de segmentos se utilizar controle de visibilidade            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SubStr(cParVisib,1,1) == "1"
	AcSelSeg()
EndIf

Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ GravaSED ³ Autor ³ Cesar Eduardo Valadao ³ Data ³ 26/08/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Realiza a gravacao das naturezas utilizadas no Loja        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPC1 - Codigo da natureza da operacao                     ³±±
±±³          ³ EXPC2 - Descricao da natureza                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Realiza a gravacao das naturezas utilizadas no Loja        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACGravaSED( cCodigo, cDescricao )
SED->( dbSetOrder( 1 ) )
If ! SED->( dbSeek( xFilial("SED") + AllTrim(cCodigo) ) )
	RecLock("SED",.T.)
	SED->ED_FILIAL := xFilial("SED")
	SED->ED_CODIGO := AllTrim(cCodigo)
	SED->ED_DESCRIC:= cDescricao
	SED->ED_CALCIRF:= "N"
	SED->ED_CALCISS:= "N"
	SED->ED_PERCIRF:= 0
	MsUnLock()
EndIf
Return(NIL)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACGetMenu ºAutor  ³Fernando S. & Wilkerº Data ³ 15/04/2004  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para retirar os dados do Menu                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGE                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACGetMenu(cCodMenu)
Local aArea   := GetArea()                    //Area do sistema
Local aRet    := {}                           //Retorno desta funcao
Local aMenu   := {}                           //Array temporaria para guardar os menus
Local bWhile  := {|| .T. }                    //Macro-execucao para Loop
Local lDesSpa := .F.
Local lDesEng := .F.
Local cDescri := ""                           //Descricao utilizada no menu

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Abre o arquivo de menu do sistema                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( "JDH" )
dbSetOrder( 1 )

lDesSpa := JDH->(FieldPos( "JDH_DESSPA" )) > 0 //Consiste a existencia do campo Descricao Espanhol
lDesEng := JDH->(FieldPos( "JDH_DESENG" )) > 0 //Consiste a existencia do campo Descricao Ingles

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se traz o menu especificos ou todos os menus                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty( cCodMenu )
	dbGotop()
Else
	If !dbSeek( xFilial( "JDH" ) + cCodMenu )
		Return aRet
	EndIf
	
	bWhile := {|| JDH->JDH_FILIAL + JDH->JDH_CODMEN == xFilial( "JDH" ) + cCodMenu }
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Alimento a array de Menu                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Do While !Eof() .And. Eval(bWhile)
	If JDH->JDH_ATIVO != "1"
		dbSkip()
		Loop
	EndIf
	
	#IFDEF SPANISH
		If lDesSpa
			cDescri := JDH->JDH_DESSPA
		Else
			cDescri := JDH->JDH_DESCRI
		EndIf
	#ELSE
		#IFDEF ENGLISH
			If lDesEng
				cDescri := JDH->JDH_DESENG
			Else
				cDescri := JDH->JDH_DESCRI
			EndIf
		#ELSE
			cDescri := JDH->JDH_DESCRI
		#ENDIF
	#ENDIF
	
	AAdd( aMenu, {JDH->JDH_TIPO,JDH->JDH_ORDEM,AllTrim(cDescri),AllTrim(JDH->JDH_LINK),JDH->JDH_POPUP} )
	dbSkip()
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ordeno por tipo + ordem                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty( aMenu )
	aRet := aSort(aMenu,,,{ |x, y| x[1]+x[2] < y[1]+y[2] })
EndIf

RestArea( aArea )
Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACBordero º Autor ³ Gustavo Henrique  º Data ³  31/05/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Define os borderos a serem enviados ao banco de acordo com º±±
±±º          ³ os filtros informados no pergunte ACX001                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPC1  - Numero do bordero que sera gerado.                º±±
±±º          ³ EXPN2  - Numero da moeda para geracao do bordero.          º±±
±±º          ³ EXPC3  - Filial inicial para selecao dos titulos.          º±±
±±º          ³ EXPC4  - Filial final para selecao dos titulos.            º±±
±±º          ³ EXPC5  - Portador (Banco)                                  º±±
±±º          ³ EXPC6  - Agencia                                           º±±
±±º          ³ EXPC7  - Conta                                             º±±
±±º          ³ EXPC8  - Contrato                                          º±±
±±º          ³ EXPC9  - Situacao para geracao do bordero (E1_SITUACA).    º±±
±±º          ³ EXPC10 - Campos do arquivo SE1 para montagem da Query.     º±±
±±º          ³ EXPC11 - Nome do TRB passado como referencia para poder serº±±
±±º          ³         apagado na FINA060, apos o termino da geracao.     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACBordero( cNumBor, nMoeda, cFilDe, cFilAte, cPort060, cAgen060, cConta060, cContrato, cSituacao, aCampos, cFileWork )

local aStru    := {}
local cQuery   := ""
local cFilSE1  := ".T."
local nCpos    := 0
local nCposQry := 0
local nLenStru := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Estrutura do Pergunte ACX001                                 ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ mv_par01  // Numero do Bordero    ?                          ³
//³ mv_par02  // Vencto Real de       ?                          ³
//³ mv_par03  // Vencto Real ate      ?                          ³
//³ mv_par04  // Limite Valor         ?                          ³
//³ mv_par05  // Contrato             ?                          ³
//³ mv_par06  // Banco                ?                          ³
//³ mv_par07  // Agencia              ?                          ³
//³ mv_par08  // Conta                ?                          ³
//³ mv_par09  // Situacao             ?                          ³
//³ mv_par10  // Emissao de           ?                          ³
//³ mv_par11  // Emissao ate          ?                          ³
//³ mv_par12  // Aluno de             ?    	                     ³
//³ mv_par13  // Aluno ate            ?                          ³
//³ mv_par14  // Curso de             ?                          ³
//³ mv_par15  // Curso ate            ?                          ³
//³ mv_par16  // Unidade de           ?                          ³
//³ mv_par17  // Unidade ate          ?                          ³
//³ mv_par18  // Turno de             ?                          ³
//³ mv_par19  // Turno ate            ?                          ³
//³ mv_par20  // Periodo Letivo de    ?                          ³
//³ mv_par21  // Periodo Letivo ate   ?                          ³
//³ mv_par22  // Turma de             ?                          ³
//³ mv_par23  // Turma ate            ?                          ³
//³ mv_par24  // Ano Letivo de        ?                          ³
//³ mv_par25  // Ano Letivo ate       ?                          ³
//³ mv_par26  // Periodo do Ano de    ?                          ³
//³ mv_par27  // Periodo do Ano ate   ?                          ³
//³ mv_par28  // Area de              ?                          ³
//³ mv_par29  // Area ate             ?                          ³
//³ mv_par30  // Prefixo de           ?                          ³
//³ mv_par31  // Prefixo ate          ?                          ³
//³ mv_par32  // Habilitacao de       ?                          ³
//³ mv_par33  // Habilitacao ate      ?                          ³
//³ mv_par34  // Tipo                 ?                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACBordSX1( "ACX001" )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava o número do bordero sugerido no FINA060 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX1->( dbSetOrder( 1 ) )
SX1->( dbSeek( "ACX001" ) )
RecLock( "SX1", .F. )
SX1->X1_CNT01 := cNumBor
SX1->( MsUnlock() )

If ! Pergunte( "ACX001", .T. ) .or. ! F060Vld( mv_par06, mv_par07, mv_par08, mv_par09 )
	Return .F.
Endif

cSituacao  := mv_par09
cPort060   := mv_par06		// Preenche por referencia variavel cPort060 do FINA060
cAgen060   := mv_par07		// Preenche por referencia variavel cAgen060 do FINA060
cConta060  := mv_par08		// Preenche por referencia variavel cConta060 do FINA060
cContrato  := mv_par05		// Preenche por referencia variavel cContrato do FINA060
cPict06014 := PesqPict("SE1","E1_VALOR",16,nMoeda)
cPict06018 := PesqPict("SE1","E1_VALOR",18,nMoeda)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem de array para tratamento na MarkBrowse com o arquivo TRB  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aCampos,{"E1_OK",""," "," "})
dbSelectArea("SX3")
dbSeek("SE1")
While !Eof() .and. X3_ARQUIVO=="SE1"
	If x3Uso(x3_usado) .and. AllTrim(X3_CAMPO) != "E1_OK" .and. X3_CONTEXT != "V"
		AADD(aCampos,{SX3->X3_CAMPO,"",X3Titulo(),SX3->X3_PICTURE})
	EndIf
	dbSkip()
Enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria‡Æo da estrutura de TRB com base em SE1.                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( "SE1" )
dbSetOrder( IndexOrd() )
aStru := dbStruct()
aAdd( aStru, { "RECSE1", "N", 10, 0 } )
cFileWork := CriaTrab( aStru, .T. )

USE &cFileWork ALIAS TRB EXCLUSIVE NEW
IndRegua("TRB",cFileWork,SE1->(IndexKey()),,,STR0066)  //"Selecionando Registros..."

aStru    := SE1->(dbStruct())
nLenStru := Len(aStru)

if mv_par34 == 1 .or. mv_par34 == 3		// Ambos ou Educacional
	
	cQuery   := "SELECT DISTINCT "
	
	For nCpos := 1 to nLenStru
		cQuery += "SE1." + aStru[nCpos,1]+", "
	Next
	
	cQuery += " SE1.R_E_C_N_O_ RECNO "
	cQuery += "  FROM " + RetSqlName("SE1") + " SE1 , " + RetSqlName("JBE") + " JBE , " + RetSQLName("JAH") + " JAH , "
	cQuery += RetSQLName("JAF") + " JAF "
	if cFilDe == cFilAte
		cQuery += " WHERE E1_FILIAL  = '" + if( !Empty( xFilial("SE1") ), cFilDe, Space(2) ) + "' "
		cQuery += "   AND JBE_FILIAL = '" + if( !Empty( xFilial("JBE") ), cFilDe, Space(2) ) + "' "
		cQuery += "   AND JAH_FILIAL = '" + if( !Empty( xFilial("JAH") ), cFilDe, Space(2) ) + "' "
		cQuery += "   AND JAF_FILIAL = '" + if( !Empty( xFilial("JAF") ), cFilDe, Space(2) ) + "' "
	else
		cQuery += " WHERE E1_FILIAL  between '" + if( !Empty( xFilial("SE1") ), cFilDe, Space(2) ) + "' AND '"+ if( !Empty( xFilial("SE1") ), cFilAte, Space(2) ) + "'"
		cQuery += "   AND JBE_FILIAL between '" + if( !Empty( xFilial("JBE") ), cFilDe, Space(2) ) + "' AND '"+ if( !Empty( xFilial("JBE") ), cFilAte, Space(2) ) + "'"
		cQuery += "   AND JAH_FILIAL between '" + if( !Empty( xFilial("JAH") ), cFilDe, Space(2) ) + "' AND '"+ if( !Empty( xFilial("JAH") ), cFilAte, Space(2) ) + "'"
		cQuery += "   AND JAF_FILIAL between '" + if( !Empty( xFilial("JAF") ), cFilDe, Space(2) ) + "' AND '"+ if( !Empty( xFilial("JAF") ), cFilAte, Space(2) ) + "'"
	endif
	
	if (mv_par03 - mv_par02) <= 90 .or. Aviso( STR0095, STR0096+Chr(13)+Chr(10)+Chr(13)+Chr(10)+STR0097, {STR0098, STR0099} ) == 2
		cQuery += "   AND E1_VENCREA between '" + DtoS(mv_par02)+ "' AND '" + DtoS(mv_par03) + "'"
	endif
	if (mv_par11 - mv_par10) <= 90 .or. Aviso( STR0095, STR0100+Chr(13)+Chr(10)+Chr(13)+Chr(10)+STR0097, {STR0098, STR0099} ) == 2
		cQuery += "   AND E1_EMISSAO between '" + DtoS(mv_par10) + "' AND '" + DtoS(mv_par11) + "'"
	endif
	cQuery += "   AND E1_NUMRA   between '" + mv_par12 + "' AND '" + mv_par13 + "'"
	cQuery += "   AND JAF_COD    between '" + mv_par14 + "' AND '" + mv_par15 + "'"
	cQuery += "   AND JAH_UNIDAD between '" + mv_par16 + "' AND '" + mv_par17 + "'"
	cQuery += "   AND JAH_TURNO  between '" + mv_par18 + "' AND '" + mv_par19 + "'"
	cQuery += "   AND JBE_PERLET between '" + mv_par20 + "' AND '" + mv_par21 + "'"
	cQuery += "   AND JBE_HABILI between '" + mv_par32 + "' AND '" + mv_par33 + "'"
	cQuery += "   AND JBE_TURMA  between '" + mv_par22 + "' AND '" + mv_par23 + "'"
	cQuery += "   AND JBE_ANOLET between '" + mv_par24 + "' AND '" + mv_par25 + "'"
	cQuery += "   AND JBE_PERIOD between '" + mv_par26 + "' AND '" + mv_par27 + "'"
	cQuery += "   AND JAF_AREA   between '" + mv_par28 + "' AND '" + mv_par29 + "'"
	cQuery += "   AND E1_PREFIXO between '" + mv_par30 + "' AND '" + mv_par31 + "'"
	cQuery += "   AND E1_NRDOC <> '' "
	cQuery += "   AND E1_NUMRA <> '' "
	cQuery += "   AND E1_MOEDA   = " + Str(nMoeda,1)
	cQuery += "   AND E1_SITUACA = '0' "
	cQuery += "   AND E1_NUMBOR = '" + Space(6) + "' "
	cQuery += "   AND ( E1_SALDO > 0  OR E1_OCORREN = '02' ) "
	
	If !Empty(MVPROVIS) .Or. !Empty(MVRECANT) .Or. !Empty(MV_CRNEG) .Or. !Empty(MVENVBCOR)
		cQuery += "   AND E1_TIPO NOT IN " + FormatIn(MVPROVIS+"/"+MVRECANT+"/"+MV_CRNEG+"/"+MVENVBCOR,"/")
	Endif
	
	cQuery += "   AND E1_NUMRA = JBE_NUMRA "
	cQuery += "   AND ( ( SE1.E1_PREFIXO IN ('MAT','DEP','TUT','MES','ADA','DIS') "
	cQuery += "           AND ( SUBSTRING( E1_NRDOC, 1, 6 ) = JBE.JBE_CODCUR AND SUBSTRING( E1_NRDOC, 7, 2 ) = JBE.JBE_PERLET ) "
    cQuery += "           OR SUBSTRING( E1_NRDOC, 1, 6 ) = JBE.JBE_CODCUR "
	cQuery += "           OR SE1.E1_PREFIXO = 'REQ' )) "
	cQuery += "   AND JAH_CODIGO = JBE_CODCUR "
	cQuery += "   AND JAF_COD    = JAH_CURSO "
	// verificar versao jar
	cQuery += "   AND JAF_VERSAO = JAH_VERSAO "
	cQuery += "   AND JAH.D_E_L_E_T_ <> '*' "
	cQuery += "   AND JBE.D_E_L_E_T_ <> '*' "
	cQuery += "   AND JAF.D_E_L_E_T_ <> '*' "
	cQuery += "   AND SE1.D_E_L_E_T_ <> '*' "
	
	if mv_par34 == 1
		cQuery += " ORDER BY "+ SqlOrder(SE1->(IndexKey()))
	endif
	
endif

if mv_par34 == 3		// Ambos
	cQuery += " UNION "
endif

if mv_par34 == 2 .or. mv_par34 == 3		// Financeiro ou Ambos

	if mv_par34 == 3
		cQuery += "SELECT DISTINCT "
	else
		cQuery := "SELECT DISTINCT "
	endif

	For nCpos := 1 to nLenStru
		cQuery += "SE1." + aStru[nCpos,1]+", "
	Next

	cQuery += " SE1.R_E_C_N_O_ RECNO "
	cQuery += "  FROM " + RetSqlName("SE1") + " SE1 "
	
	if cFilDe == cFilAte
		cQuery += " WHERE E1_FILIAL  = '" + if( !Empty( xFilial("SE1") ), cFilDe, Space(2) ) + "' "
	else
		cQuery += " WHERE E1_FILIAL  between '" + if( !Empty( xFilial("SE1") ), cFilDe, Space(2) ) + "' AND '"+ if( !Empty( xFilial("SE1") ), cFilAte, Space(2) ) + "'"
	endif

	if mv_par34 == 3 .or. ((mv_par03 - mv_par02) <= 90 .or. Aviso( STR0095, STR0096+Chr(13)+Chr(10)+Chr(13)+Chr(10)+STR0097, {STR0098, STR0099} ) == 2)
		cQuery += "   AND E1_VENCREA between '" + DtoS(mv_par02)+ "' AND '" + DtoS(mv_par03) + "'"
	endif

	if mv_par34 == 3 .or. ((mv_par11 - mv_par10) <= 90 .or. Aviso( STR0095, STR0100+Chr(13)+Chr(10)+Chr(13)+Chr(10)+STR0097, {STR0098, STR0099} ) == 2)
		cQuery += "   AND E1_EMISSAO between '" + DtoS(mv_par10) + "' AND '" + DtoS(mv_par11) + "'"
	endif

	cQuery += "   AND E1_NUMRA   between '" + mv_par12 + "' AND '" + mv_par13 + "'"
	cQuery += "   AND E1_PREFIXO between '" + mv_par30 + "' AND '" + mv_par31 + "'"
	cQuery += "   AND ( E1_NRDOC = '' OR E1_PREFIXO = 'NEG' ) "
	cQuery += "   AND E1_MOEDA = " + Str(nMoeda,1)
	cQuery += "   AND E1_SITUACA = '0' "
	cQuery += "   AND E1_NUMBOR = '" + Space(6) + "' "
	cQuery += "   AND ( E1_SALDO > 0  OR E1_OCORREN = '02' ) "
	
	If !Empty(MVPROVIS) .Or. !Empty(MVRECANT) .Or. !Empty(MV_CRNEG) .Or. !Empty(MVENVBCOR)
		cQuery += "   AND E1_TIPO NOT IN " + FormatIn(MVPROVIS+"/"+MVRECANT+"/"+MV_CRNEG+"/"+MVENVBCOR,"/")
	Endif
	
	cQuery += "   AND SE1.D_E_L_E_T_ <> '*' "
	cQuery += " ORDER BY "+ SqlOrder(SE1->(IndexKey()))
	
endif

cQuery := ChangeQuery(cQuery)

dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'QRYSE1', .F., .T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa ponto de entrada para filtro no SE1³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("FA60FIL")
	cFilSE1 := ExecBlock("FA60FIL",.f.,.f.,{cPort060,cAgen060,cConta060,cSituacao,mv_par02,mv_par03,mv_par04,nMoeda,cContrato,mv_par10,mv_par11,Replicate("",TamSX3("A1_COD")[1]),Replicate("Z",TamSX3("A1_COD")[1])})
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Retorna as perguntas da rotina FINA060³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte("FIN060",.F.)

Processa( { || ACBorProc( aStru, cNumBor, cFilSE1 ) }, STR0067 )

QRYSE1->( dbCloseArea() )

dbSelectArea("SE1")
dbSetOrder(12)

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ ACBordSX1 º Autor ³ Gustavo Henrique  º Data ³ 01/06/2004  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cria as perguntas utilizadas na funcao ACBordero()         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPC1 - Nome do pergunte para criacao.                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional.                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACBordSX1( cPerg )

Local aPerg  := {}
Local nInd   := 0
Local nLen   := 0
Local nTam   := 0

Aadd(aPerg,{"01",STR0116 ,"C",06,0,"G","!empty(mv_par01) .And. FA060Num(mv_par01)",0,"","","","","","","",""}) //"Numero do Bordero ?"
Aadd(aPerg,{"02",STR0117    ,"D",08,0,"G","",0,"01/01/00","","","","","","",""}) //"Vencto Real de ?"
Aadd(aPerg,{"03",STR0118   ,"D",08,0,"G","FA060Data(mv_par02,mv_par03)",0,"31/12/04","","","","","","",""}) //"Vencto Real ate ?"
Aadd(aPerg,{"04",STR0119      ,"N",12,2,"G","(mv_par04 > 0)",0,"","","","","","","",""}) //"Limite Valor ?"
Aadd(aPerg,{"05",STR0120          ,"C",15,0,"G","",0,"","","","","","","SE9",""}) //"Contrato ?"
Aadd(aPerg,{"06",STR0121             ,"C",03,0,"G","CarregaSA6( @mv_par06, @mv_par07, @mv_par08, .F. )",0,"","","","","","","SA6","007"}) //"Banco ?"
Aadd(aPerg,{"07",STR0122           ,"C",05,0,"G","CarregaSA6( @mv_par06, @mv_par07, @mv_par08, .F. )",0,"","","","","","","","008"}) //"Agencia ?"
Aadd(aPerg,{"08",STR0123             ,"C",10,0,"G","CarregaSA6( @mv_par06, @mv_par07, @mv_par08, .F. )",0,"","","","","","","","009"}) //"Conta ?"
Aadd(aPerg,{"09",STR0124          ,"C",01,0,"G","(mv_par09 $ '1234567')",0,"","","","","","","07",""}) //"Situacao ?"
Aadd(aPerg,{"10",STR0125        ,"D",08,0,"G","",0,"01/01/00","","","","","","",""}) //"Emissao de ?"
Aadd(aPerg,{"11",STR0126       ,"D",08,0,"G","(mv_par11 >= mv_par10)",0,"31/12/04","","","","","","",""}) //"Emissao ate ?"
Aadd(aPerg,{"12",STR0127          ,"C",15,0,"G","",0,"","","","","","","JA2",""}) //"Aluno de ?"
Aadd(aPerg,{"13",STR0128         ,"C",15,0,"G","",0,"ZZZZZZZZZZZZZZZ","","","","","","JA2",""}) //"Aluno ate ?"
Aadd(aPerg,{"14",STR0129   ,"C",06,0,"G","",0,"","","","","","","J05",""}) //"Curso Padrao de ?"
Aadd(aPerg,{"15",STR0130  ,"C",06,0,"G","",0,"ZZZZZZ","","","","","","J05",""}) //"Curso Padrao ate ?"
Aadd(aPerg,{"16",STR0131        ,"C",06,0,"G","",0,"","","","","","","JA3",""}) //"Unidade de ?"
Aadd(aPerg,{"17",STR0131        ,"C",06,0,"G","",0,"ZZZZZZ","","","","","","JA3",""}) //"Unidade de ?"
Aadd(aPerg,{"18",STR0132          ,"C",03,0,"G","",0,"","","","","","","F5",""}) //"Turno de ?"
Aadd(aPerg,{"19",STR0133         ,"C",03,0,"G","",0,"ZZZ","","","","","","F5",""}) //"Turno ate ?"
Aadd(aPerg,{"20",STR0134 ,"C",02,0,"G","",0,"","","","","","","",""}) //"Periodo Letivo de ?"
Aadd(aPerg,{"21",STR0135,"C",02,0,"G","",0,"ZZ","","","","","","",""}) //"Periodo Letivo ate ?"
Aadd(aPerg,{"22",STR0136          ,"C",03,0,"G","",0,"","","","","","","",""}) //"Turma de ?"
Aadd(aPerg,{"23",STR0137         ,"C",03,0,"G","",0,"ZZZ","","","","","","",""}) //"Turma ate ?"
Aadd(aPerg,{"24",STR0138     ,"C",04,0,"G","",0,"","","","","","","",""}) //"Ano Letivo de ?"
Aadd(aPerg,{"25",STR0139    ,"C",04,0,"G","",0,"ZZZZ","","","","","","",""}) //"Ano Letivo ate ?"
Aadd(aPerg,{"26",STR0140 ,"C",02,0,"G","",0,"","","","","","","",""}) //"Periodo do Ano de ?"
Aadd(aPerg,{"27",STR0141,"C",02,0,"G","",0,"ZZ","","","","","","",""}) //"Periodo do Ano ate ?"
Aadd(aPerg,{"28",STR0142           ,"C",06,0,"G","",0,"","","","","","","JAG",""}) //"Area de ?"
Aadd(aPerg,{"29",STR0143          ,"C",06,0,"G","",0,"ZZZZZZ","","","","","","JAG",""}) //"Area ate ?"
Aadd(aPerg,{"30",STR0144        ,"C",03,0,"G","empty(mv_par30).or.(ascan(acprefixo(),mv_par30))#0",0,"","","","","","","",""}) //"Prefixo de ?"
Aadd(aPerg,{"31",STR0145       ,"C",03,0,"G","upper(mv_par31)='ZZZ'.or.(ascan(acprefixo(),mv_par31))#0",0,"ZZZ","","","","","","",""}) //"Prefixo ate ?"
Aadd(aPerg,{"32",STR0146    ,"C",06,0,"G","",0,"","","","","","","J50",""}) //"Habilitacao de ?"
Aadd(aPerg,{"33",STR0147   ,"C",06,0,"G","",0,"ZZZZZZ","","","","","","J50",""}) //"Habilitacao ate ?"
Aadd(aPerg,{"34",STR0148              ,"N",01,0,"C","",1,"",STR0149,STR0150,STR0151,"","","",""}) //"Tipo ?"###"Educacional"###"Financeiro"###"Ambos"

nLen := Len( aPerg )

SX1->( dbSetOrder(1) )
nTam:=Len(SX1->X1_GRUPO)

for nInd := 1 To nLen
	if SX1->( ! dbSeek( PADR(cPerg,nTam) + aPerg[nInd,1], .F. ) )
		RecLock( "SX1", .T. )
		SX1->X1_GRUPO	:= cPerg
		SX1->X1_ORDEM	:= aPerg[nInd,1]
		SX1->X1_PERGUNT	:= aPerg[nInd,2]
		SX1->X1_VARIAVL	:= "mv_ch" + if( Val(aPerg[nInd,1]) < 10, Str(Val(aPerg[nInd,1]),1), Lower(chr(55+Val(aPerg[nInd,1]))) )
		SX1->X1_TIPO	:= aPerg[nInd,3]
		SX1->X1_TAMANHO	:= aPerg[nInd,4]
		SX1->X1_DECIMAL	:= aPerg[nInd,5]
		SX1->X1_GSC		:= aPerg[nInd,6]
		SX1->X1_VALID	:= aPerg[nInd,7]
		SX1->X1_VAR01	:= "mv_par" + aPerg[nInd,1]
		SX1->X1_PRESEL  := aPerg[nInd,8]
		SX1->X1_CNT01	:= aPerg[nInd,9]
		SX1->X1_DEF01	:= aPerg[nInd,10]
		SX1->X1_DEF02	:= aPerg[nInd,11]
		SX1->X1_DEF03	:= aPerg[nInd,12]
		SX1->X1_DEF04	:= aPerg[nInd,13]
		SX1->X1_DEF05	:= aPerg[nInd,14]
		SX1->X1_F3		:= aPerg[nInd,15]
		SX1->X1_GRPSXG	:= aPerg[nInd,16]
		SX1->( msUnlock() )
	endif
next nInd

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACBorProc º Autor ³ Gustavo Henrique   º Data ³  02/06/04  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Gera arquivo temporario com a estrutura da tabela SE1      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPA1 - Array com a estrutura dos campos da tabela SE1.    º±±
±±º          ³ EXPC2 - Numero do bordero que sera gerado.                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACBordero - Gestao Educacional                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACBorProc( aStru, cNumBor, cFilSE1 )

local nLenStru := Len( aStru )
local nCposQry := QRYSE1->(FCount())
local nI	   := 0
local nCont    := 0

QRYSE1->( dbEval( { || nCont++} ) )
nCont := nCont + nLenStru

ProcRegua( nCont )

For nI := 1 to nLenStru
	IncProc()
	If aStru[ni,2] != 'C' .And. aStru[ni,2] != "M"
		TCSetField('QRYSE1', aStru[ni,1], aStru[ni,2],aStru[ni,3],aStru[ni,4])
	Endif
Next

QRYSE1->( dbGoTop() )
While QRYSE1->( ! Eof() )
	
	IncProc()
	
	If cFilSE1 != ".T."
		SE1->( dbGoTo(QRYSE1->RECNO) )
		If !SE1->( &(cFilSE1) )
			QRYSE1->( dbSkip() )
			Loop
		Endif
	Endif
	
	RecLock("TRB",.T.)
	
	For nI := 1 to nCposQry
		If TRB->(FieldName(nI)) == QRYSE1->(FieldName(nI))
			If QRYSE1->(ValType(FieldName(nI))) # "M"
				TRB->(FieldPut(nI,QRYSE1->(FieldGet(ni))))
			EndIf
		EndIf
	Next
	
	TRB->RECSE1    := QRYSE1->RECNO
	TRB->E1_OK     := "  "
	TRB->E1_NUMBOR := cNumBor
	TRB->( MsUnLock() )
	
	QRYSE1->( dbSkip() )
End

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACWFields ºAutor  ³Juliano Saggiomo    º Data ³  07/08/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta array com os campos usados de uma determinada tabela  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Inscricoes Web (P.S. e Cursos de Extensao)                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACWFields( cAlias )
Local aRetorno := {}

SX3->( dbSetOrder(1) )
SX3->( dbSeek(cAlias) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera o aHeader para os campos da GetDados - Disciplinas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While SX3->( !Eof() .And. X3_ARQUIVO == cAlias )
	
	// pergunto se eh obrigatorio
	If x3uso(SX3->X3_USADO)
		aAdd( aRetorno, { if( SubStr(BIN2STR(SX3->X3_OBRIGAT),1,1) == "x" .or. VerByte(SX3->X3_RESERV,7), 1, 2 ), ALLTRIM(SX3->X3_CAMPO) } )
	EndIf
	
	SX3 -> ( dbSkip() )
End

Return aRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACWSTROB  ºAutor  ³Wilker Valladares   º Data ³  07/08/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³FUNCAO PARA IMPRIMIR O SIMBOLO DE OBRIGATORIO (*) NA TELA DEº±±
±±º          ³PROCESSO SELETIVO                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Inscricoes web (P.S e Cursos de Extensao)                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACWSTROB( aFields, cCampo )
Return if( aScan( aFields, { |x| x[1] == 1 .AND. x[2] == cCampo } ) > 0 ,"(*)","")

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACTrfConflºAutor  ³Rafael Rodrigues    º Data ³ 13/Ago/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se a transferencia em questao ira causar conflitos º±±
±±º          ³na grade de aulas do aluno, pois este pode estar matriculadoº±±
±±º          ³em dependencias e adaptacoes em suas janelas.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Requerimentos de transferencia                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACTrfConfl( cNumRA, cCurOri, cPerOri, cHabOri, cTurOri, cCurDes, cPerDes, cHabDes, cTurDes, cSubTurOri, cSubTurDes )
Local aConflit := {}
Local oConflit
Local oDlgConf
Local aButton
Local nOpc
Local aDiaSem	:= {STR0078, STR0079, STR0080, STR0081, STR0082, STR0083, STR0084}	//"Domingo", "Segunda", "Terça", "Quarta", "Quinta", "Sexta", "Sábado"

Local lSubTurma 
Default cSubTurOri := ""
Default cSubTurDes := ""

//-- Existe SubTurma
lSubTurma := !Empty(cSubTurOri) .And. !Empty(cSubTurDes) .And. !Empty(JC7->( FieldPos("JC7_SUBTUR") ))

JBL->( dbSetOrder(3) )	//JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_DIASEM+JBL_ITEM
JC7->( dbSetOrder(1) )	//JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP+JC7_CODLOC...

JC7->( dbSeek( xFilial("JC7")+cNumRA+cCurOri+cPerOri+cHabOri+cTurOri ) )
while JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA == xFilial("JC7")+cNumRA+cCurOri+cPerOri+cHabOri+cTurOri )
	
	if lSubTurma .And. !Empty(JC7->JC7_SUBTUR) .And. JC7->JC7_SUBTUR <> cSubTurOri
		JC7->( dbSkip() )
		Loop
	endif

	if !Empty( JC7->JC7_OUTCUR )
		dDataA1 := ACDtCur( JC7->JC7_OUTCUR, JC7->JC7_OUTPER, JC7->JC7_OUTHAB, JC7->JC7_OUTTUR, JC7->JC7_DISCIP, 1 )
		dDataA2 := ACDtCur( JC7->JC7_OUTCUR, JC7->JC7_OUTPER, JC7->JC7_OUTHAB, JC7->JC7_OUTTUR, JC7->JC7_DISCIP, 2 )
		
		JBL->( dbSeek( xFilial("JBL")+cCurDes+cPerDes+cHabDes+cTurDes+JC7->JC7_DIASEM ) )
		while JBL->( !eof() .and. JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_DIASEM == xFilial("JBL")+cCurDes+cPerDes+cHabDes+cTurDes+JC7->JC7_DIASEM )
		
			if lSubTurma .And. !Empty(JBL->JBL_SUBTUR) .And. JBL->JBL_SUBTUR <> cSubTurDes
				JBL->( dbSkip() )
				Loop
			endif
				
			dDataB1 := ACDtCur( JC7->JC7_OUTCUR, JC7->JC7_OUTPER, JC7->JC7_OUTHAB, JC7->JC7_OUTTUR, JC7->JC7_DISCIP, 1 )
			dDataB2 := ACDtCur( JC7->JC7_OUTCUR, JC7->JC7_OUTPER, JC7->JC7_OUTHAB, JC7->JC7_OUTTUR, JC7->JC7_DISCIP, 2 )
			
			if ACConflit( JC7->JC7_HORA1, JC7->JC7_HORA2, JBL->JBL_HORA1, JBL->JBL_HORA2, JC7->JC7_DIASEM, JBL->JBL_DIASEM, dDataA1, dDataA2, dDataB1, dDataB2 )
				aAdd( aConflit, { JBL->JBL_DIASEM, JBL->JBL_HORA1, JBL->JBL_HORA2, JBL->JBL_CODDIS, JC7->JC7_DISCIP, JC7->JC7_SITDIS } )
			endif
			
			JBL->( dbSkip() )
		end
	endif
	JC7->( dbSkip() )
end

if !Empty( aConflit )
	
	while ( nOpc := Aviso( STR0071, STR0086+CRLF+CRLF+STR0087, {STR0088, STR0089, STR0090}, 2 ) ) == 3	//"Conflitos de horários"###"Esta operação gera conflitos na grade do aluno com relação às demais disciplinas de sua grade."###"Deseja prosseguir com o deferimento?"###"Prosseguir"###"Voltar"###"Detalhar"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Monta a janela para exibição dos conflitos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aButton	:= { { 'BMPVISUAL', { || ACConflRel( aConflit ) }, STR0091 } }  //"Relatório"
		
		DEFINE MSDIALOG oDlgConf TITLE STR0071 FROM 00,00 TO 250,700 PIXEL	//"Conflitos de horários"
		
		@ 15,05 LISTBOX oConflit Fields HEADER STR0072, STR0073, STR0074, STR0075, STR0085, STR0076, STR0085, STR0077  SIZE 340,100 NOSCROLL OF oDlgConf PIXEL	//"Dia", "Inicio", "Termino", "Disciplina", "Descrição", "Conflita com", "Descrição", "Situação"
		
		oConflit:SetArray(aConflit)
		oConflit:bLine := { ||{	aDiaSem[ Val(aConflit[oConflit:nAt,1]) ],;	// Dia
								aConflit[oConflit:nAt,2],;	// Hora Inicio
								aConflit[oConflit:nAt,3],;	// Hora Termino
								aConflit[oConflit:nAt,4],;	// Disciplina
								Alltrim( Posicione("JAE",1,xFilial("JAE")+aConflit[oConflit:nAt,4],"JAE_DESC")),;   // Descrição
								aConflit[oConflit:nAt,5],;	// Disciplina
								Alltrim( Posicione("JAE",1,xFilial("JAE")+aConflit[oConflit:nAt,5],"JAE_DESC")),;	// Descrição
								Tabela( "F3", aConflit[oConflit:nAt,6], .F. ) } } // Situação
		
		ACTIVATE MSDIALOG oDlgConf ON INIT EnchoiceBar(oDlgConf, { || oDlgConf:End() },{ || oDlgConf:End() },,aButton) CENTER
	end
	
	if nOpc == 1
		// zera o array aConflit para que retorne .T.
		aConflit := {}
	endif
endif

Return Empty( aConflit )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACConflRelºAutor  ³Rafael Rodrigues    º Data ³ 13/Ago/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Imprimir relatõrio com os conflitos encontrados            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACConflRel( aConflit )
Local cLogFile	:= ""
Local aInfo		:= {}
Local aLogs		:= Array( 1 )
Local nModOld	:= nModulo
Local nI
Local aDiaSem	:= {STR0078, STR0079, STR0080, STR0081, STR0082, STR0083, STR0084}	//"Domingo", "Segunda", "Terça", "Quarta", "Quinta", "Sexta", "Sábado"
Local nLenDia	:= 0
Local nLenSit	:= 0
Local aLogTitle := { STR0047 + Chr(13) + Chr(10) + Chr(13) + Chr(10) }	//"Conflitos nas grades dos alunos"

aEval( aDiaSem, {|x| nLenDia := Max( nLenDia, Len( x ) ) } )
aEval( aConflit, {|x| nLenSit := Max( nLenSit, Len( Tabela( "F3", x[6], .F. ) ) ) } )

aLogTitle[1] += PadR( STR0072, nLenDia + 2 )		//"Dia"
aLogTitle[1] += STR0073 + Space(2) 		//"Início"
aLogTitle[1] += STR0074 + Space(2)		//"Término"
aLogTitle[1] += PadR( STR0075, 50 + 2 )	//"Disciplina"
aLogTitle[1] += PadR( STR0076, 50 + 2 )	//"Conflita com"
aLogTitle[1] += PadR( STR0077, nLenSit )		//"Situação"

nModulo := 51

For nI := 1 To Len(aConflit)
	aAdd( aInfo,	PadR( aDiaSem[Val(aConflit[nI][1])], nLenDia ) + Space(2) + ;
					PadR( aConflit[nI][2], Len("Início") ) + Space(2) + ;
					PadR( aConflit[nI][3], Len("Término") ) + Space(2) + ;
					PadR( Alltrim( aConflit[nI][4] ) + " - " + Posicione("JAE",1,xFilial("JAE")+aConflit[nI][4],"JAE_DESC"), 50 ) + Space(2) + ;
					PadR( Alltrim( aConflit[nI][5] ) + " - " + Posicione("JAE",1,xFilial("JAE")+aConflit[nI][5],"JAE_DESC"), 50 ) + Space(2) + ;
					PadR( Tabela( "F3", aConflit[nI][6], .F. ), nLenSit ) )
Next nI

aLogs[1]  := aClone( aInfo )
cLogFile  := fMakeLog( aLogs,  aLogTitle, , , "ACAXFUN" , STR0071, "G" , "L" , , .F.)	//"Conflitos na grade de aulas do aluno"

nModulo := nModOld

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACDtCur   ºAutor  ³Rafael Rodrigues    º Data ³ 13/Ago/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna a data de inicio ou fim de um periodo letivo ou de  º±±
±±º          ³um modulo, se for o caso.                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Primordialmente em analises de conflitos                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACDtCur( cCodCur, cPerLet, cHabili, cTurma, cDiscip, nData )
Local aAreaJBL := JBL->( GetArea() )
Local aAreaJAR := JAR->( GetArea() )
Local dRet := Posicione( "JBL", 1, xFilial("JBL")+cCodCur+cPerLet+cHabili+cTurma+cDiscip, "JBL_DATA"+Str(nData,1) )

if Empty( dRet )
	dRet := Posicione( "JAR", 1, xFilial("JAR")+cCodCur+cPerLet+cHabili, "JAR_DATA"+Str(nData,1) )
	JAR->( RestArea( aAreaJAR ) )
endif

JBL->( RestArea( aAreaJBL ) )

Return dRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GEAjustaSXºAutor  ³Rafael Rodrigues    º Data ³ 24/Set/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza ajustes necessarios no dicionario de dados.         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGAESP                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/               
Function GEAjustaSX()
Local aCposHora	:= {"JA7_HORAF", "JAI_HRNDE", "JAI_HRNATE", "JAI_HREDE", "JAI_HREATE", "JAI_HRIGB", "JAC_HRILA", "JBD_HORA1", "JBD_HORA2" }
Local aCposSXG	:= {"E1_INSCRIC", "JA1_CODINS", "JA2_CODINS", "JAA_CODCAN", "JAP_CODCAN", "JAQ_CODCAN", "JAV_CODCAN", "JAX_CODCAN", "JB4_CODCAN", "JDL_CODINS"}
Local nInd		:= 0
Local cUsado	:= ""	//Conteudo do campo usado  que permita a alteracao do tamanho do campo
Local cReserv	:= ""   //Conteudo do campo reserv que permita a alteracao do tamanho do campo
Local aSXBMD    := {}            
Local i,j
Local aRegs
Local aCposSXG1	:= { "JA1_NUMTIT", "JIF_NUMTIT" }
Local aCposSXG2	:= {"JA1_DESCPR", "JA6_DESC","JA7_DCODIG","JA8_DCODIG","JAA_DESC","JAC_DCODIG","JAI_DCODIG","JAV_DPROCE","JB7_DPROSE"}
Local aCampos := {}
Local aEstrut := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Troca a chave da tabela JDD                                                     ³
//³De: JDD_FILIAL+JDD_COD+JDD_CURSO+JDD_ITEM                                       ³
//³Para: JDD_FILIAL+JDD_COD+JDD_CURSO+JDD_PERIO1+JDD_PERIO2+JDD_TURNO+JDD_UNIDAD   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX2->( dbSetOrder(1) )
if SX2->( dbSeek("JDD") ) .and. Alltrim(SX2->X2_UNICO) <> "JDD_FILIAL+JDD_COD+JDD_CURSO+JDD_PERIO1+JDD_PERIO2+JDD_TURNO+JDD_UNIDAD"
	if Select("JDD") > 0
		JDD->( dbCloseArea() )
	endif
	// So atualiza se conseguir acesso exclusivo aa tabela
	if ChkFile("JDD",.T.)
		RecLock("SX2",.F.)
		SX2->X2_UNICO := "JDD_FILIAL+JDD_COD+JDD_CURSO+JDD_PERIO1+JDD_PERIO2+JDD_TURNO+JDD_UNIDAD"
		SX2->( msUnlock() )
		
		// Fecha a Tabela para manipular o INDICE
		JDD->( dbCloseArea() )
		
		// Apaga e Recria INDICE no DATABASE
		TcSqlExec( "DROP INDEX "+RetSqlName("JDD")+"."+RetSQLName("JDD")+"_UNQ" )
		TcSqlExec( "CREATE INDEX "+RetSQLName("JDD")+"_UNQ ON "+RetSQLName("JDD")+" ( JDD_FILIAL, JDD_COD, JDD_CURSO, JDD_PERIO1, JDD_PERIO2, JDD_TURNO, JDD_UNIDAD, R_E_C_D_E_L_ )" )
	endif
	
	// Reabre a Tabela em modo compartilhado
	ChkFile("JDD",.F.)
endif

SX3->(dbSetOrder(2))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Troca a chave da tabela JDB caso exista o campo JDB_SUBTUR                                              ³
//³De:   JDB_FILIAL+JDB_CODCUR+JDB_PERLET+JDB_HABILI+JDB_TURMA+JDB_CODDIS+JDB_CODAVA+JDB_ATIVID            ³
//³Para: JDB_FILIAL+JDB_CODCUR+JDB_PERLET+JDB_HABILI+JDB_TURMA+JDB_CODDIS+JDB_CODAVA+JDB_ATIVID+JDB_SUBTUR ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if SX3->( dbSeek("JDB_SUBTUR") )
	SX2->( dbSetOrder(1) )
	if SX2->( dbSeek("JDB") ) .and. Alltrim(SX2->X2_UNICO) <> "JDB_FILIAL+JDB_CODCUR+JDB_PERLET+JDB_HABILI+JDB_TURMA+JDB_CODDIS+JDB_CODAVA+JDB_ATIVID+JDB_SUBTUR"
		if Select("JDB") > 0
			JDB->( dbCloseArea() )
		endif
		// So atualiza se conseguir acesso exclusivo aa tabela
		if ChkFile("JDB",.T.)
			RecLock("SX2",.F.)
			SX2->X2_UNICO := "JDB_FILIAL+JDB_CODCUR+JDB_PERLET+JDB_HABILI+JDB_TURMA+JDB_CODDIS+JDB_CODAVA+JDB_ATIVID+JDB_SUBTUR"
			SX2->( msUnlock() )
			
			// Fecha a Tabela para manipular o INDICE
			JDB->( dbCloseArea() )
			
			// Apaga e Recria INDICE no DATABASE
			TcSqlExec( "DROP INDEX "+RetSqlName("JDB")+"."+RetSQLName("JDB")+"_UNQ" )
			TcSqlExec( "CREATE INDEX "+RetSQLName("JDB")+"_UNQ ON "+RetSQLName("JDB")+" ( JDB_FILIAL, JDB_CODCUR, JDB_PERLET, JDB_HABILI, JDB_TURMA, JDB_CODDIS, JDB_CODAVA, JDB_ATIVID, JDB_SUBTUR, R_E_C_D_E_L_ )" )
		endif
		
		// Reabre a Tabela em modo compartilhado
		ChkFile("JDB",.F.)
	endif
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Troca a chave da tabela JBR caso exista o campo JBR_SUBTUR                       		      ³
//³De:   JBR_FILIAL+JBR_CODCUR+JBR_PERLET+JBR_HABILI+JBR_TURMA+JBR_CODDIS+JBR_CODAVA       		  |                               ³
//³Para: JBR_FILIAL+JBR_CODCUR+JBR_PERLET+JBR_HABILI+JBR_TURMA+JBR_CODDIS+JBR_CODAVA+JBR_SUBTUR   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SX3->( dbSeek("JBR_SUBTUR") )
	if SX2->( dbSeek("JBR") ) .and. .NOT. Alltrim(SX2->X2_UNICO) == "JBR_FILIAL+JBR_CODCUR+JBR_PERLET+JBR_HABILI+JBR_TURMA+JBR_CODDIS+JBR_CODAVA+JBR_SUBTUR"
		if Select("JBR") > 0
			JBR->( dbCloseArea() )
		endif
		// So atualiza se conseguir acesso exclusivo aa tabela
		if ChkFile("JBR",.T.)
			RecLock("SX2",.F.)
			SX2->X2_UNICO := "JBR_FILIAL+JBR_CODCUR+JBR_PERLET+JBR_HABILI+JBR_TURMA+JBR_CODDIS+JBR_CODAVA+JBR_SUBTUR"
			SX2->( msUnlock() )
		
			// Fecha a Tabela para manipular o INDICE
			JBR->( dbCloseArea() )
		
			// Apaga e Recria INDICE no DATABASE
			TcSqlExec( "DROP INDEX "+RetSqlName("JBR")+"."+RetSQLName("JBR")+"_UNQ" )
			TcSqlExec( "CREATE INDEX "+RetSQLName("JBR")+"_UNQ ON "+RetSQLName("JBR")+" ( JBR_FILIAL,JBR_CODCUR,JBR_PERLET,JBR_HABILI,JBR_TURMA,JBR_CODDIS,JBR_CODAVA,JBR_SUBTUR, R_E_C_D_E_L_ )" )
			TCSQLExec( "commit" )
		endif
	
		// Reabre a Tabela em modo compartilhado
		ChkFile("JBR",.F.)
	EndIf	
endif


//
// Demais ajustes
//

SXB->( dbSetOrder(1) )
if SXB->( dbSeek("J13   701") )
	// Elimina os filtros tipo 7
	RecLock("SXB",.F.)
	SXB->( dbDelete() )
	SXB->( msUnlock() )
endif

if SXB->( dbSeek("J13   702") )
	RecLock("SXB",.F.)
	SXB->( dbDelete() )
	SXB->( msUnlock() )
endif

// Altera o indice de busca
if SXB->( dbSeek("J13   2") )
	RecLock("SXB",.F.)
	SXB->XB_COLUNA	:= "01"
	SXB->( msUnlock() )
endif
// Exclui o filtro da consulta do curso padrao para trazer td as versoes
SXB->( dbSetOrder(1) )
if SXB->( dbSeek("J13   6") )
	// Elimina os filtros tipo 6
	RecLock("SXB",.F.)
	SXB->( dbDelete() )
	SXB->( msUnlock() )
endif

// criacao do campo JBL_DMODAL caso ainda nao exista
SX3->(dbSetOrder(2))
if  SX3->( dbSeek("JBL_MODALI") .and. !dbSeek("JBL_DMODAL") )
	RecLock( "SX3", .T. )
	SX3->X3_ARQUIVO := 'JBL'
	SX3->X3_ORDEM 	:= '33'
	SX3->X3_CAMPO   := 'JBL_DMODAL'
	SX3->X3_TIPO    := 'C'
	SX3->X3_TAMANHO := 30
	SX3->X3_TITULO  := STR0152 //'Descricão'
	SX3->X3_DESCRIC := STR0153 //'Descricão da Modalidade'
	SX3->X3_PICTURE := '@!'
	SX3->X3_NIVEL   := 1
	SX3->X3_RESERV  := '€€'
	SX3->X3_VISUAL  := 'V'
	SX3->X3_CONTEXT := 'V'
	SX3->X3_PYME    := 'S'
	SX3->( MsUnlock() )
endif



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclusão dos campos titulos e notas do GE no grupo 18³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SX3->( dbSetOrder(2) )
for nInd := 1 to len( aCposSXG1 )
	if SX3->( dbSeek( aCposSXG1[nInd] ) )
		RecLock( "SX3", .F. )
		SX3->X3_GRPSXG	:= "018"
		SX3->( msUnlock() )
	endif
next nInd

SXG->( dbSetOrder(1) )
if SXG->( !dbSeek("017") )
	
	// Cria o grupo de campos 017-Codigo do Candidato para permitir que seja alterado o tamanho do campo 'Código do Candidato'
	RecLock( "SXG", .T. )
	SXG->XG_GRUPO   := "017"
	SXG->XG_DESCRI  := "Codigo do Candidato"
	SXG->XG_SIZEMAX := 10
	SXG->XG_SIZEMIN := 6
	SXG->XG_SIZE    := 10
	SXG->XG_PICTURE := "@!"
	SXG->( msUnlock() )
	
	SX3->( dbSetOrder(2) )
	for nInd := 1 to len( aCposSXG )
		if SX3->( dbSeek( aCposSXG[nInd] ) )
			RecLock( "SX3", .F. )
			SX3->X3_GRPSXG	:= "017"
			SX3->( msUnlock() )
		endif
	next nInd
	
		
	dbUseArea(.T.,,"SXE","SXE",.F.)
	
	SXE->( dbGoTop() )
	While SXE->( !eof() )
		if SXE->XE_ALIAS == "JA1"
			RecLock( "SXE", .F. )
			SXE->( dbDelete() )
			SXE->( msUnlock() )
			Exit
		endif
		SXE->( dbSkip() )
	end
	
	SXE->( dbCloseArea() ) // fecha a area aberta acima
	
	dbUseArea(.T.,,"SXF","SXF",.F.)
	
	SXF->( dbGoTop() )
	While SXF->( !eof() )
		if SXF->XF_ALIAS == "JA1"
			RecLock( "SXF", .F. )
			SXF->( dbDelete() )
			SXF->( msUnlock() )
			Exit
		endif
		SXF->( dbSkip() )
	end
	SXF->( dbCloseArea() ) // fecha a area aberta acima
endif

dbSelectArea("JA2") // garantir que tenha uma tabela em uso

for nInd := 1 to len( aCposHora )
	if SX3->( dbSeek( aCposHora[nInd] ) ) .and. !("ACISHORA"$Upper(SX3->X3_VALID))
		RecLock("SX3",.F.)
		if !Empty( Alltrim( SX3->X3_VALID ) )
			if ".OR."$Upper( SX3->X3_VALID )
				SX3->X3_VALID := "("+Alltrim( SX3->X3_VALID )+") .and. ACIsHora()"
			else
				SX3->X3_VALID := Alltrim( SX3->X3_VALID )+" .and. ACIsHora()"
			endif
		else
			SX3->X3_VALID := "ACIsHora()"
		endif
		SX3->( msUnlock() )
	endif
next nInd

if SX3->( dbSeek("JDA_TIPO") ) .and. Alltrim(SX3->X3_RELACAO) <> "1" 
	RecLock("SX3",.F.)
	SX3->X3_RELACAO := "'1'"
	SX3->( msUnlock() )
endif
if SX3->( dbSeek("JBK_DLOCAL") ) .and. Alltrim(SX3->X3_RELACAO) == 'Iif(Inclui, " ", Posicione("JA3",1,xFilial("JA3")+M->JBK_CODLOC, "JA3_DESLOC"))'
	RecLock("SX3",.F.)
	SX3->X3_RELACAO := 'Iif(Inclui, " ", Posicione("JA3",1,xFilial("JA3")+JBO->JBO_CODLOC, "JA3_DESLOC"))'
	SX3->( msUnlock() )
endif

if SX3->( dbSeek("JBK_CODPRE") ) .and. Alltrim(SX3->X3_RELACAO) == 'Iif(Inclui, " ", Posicione("JBO",1,xFilial("JBO")+JBK->JBK_CODCUR+JBK->JBK_PERLET+JBK->JBK_HABILI+JBK->JBK_TURMA, "JBO_CODPRE"))'
	RecLock("SX3",.F.)
	SX3->X3_RELACAO := 'Iif(Inclui, " ", JBO->JBO_CODPRE)'
	SX3->( msUnlock() )
endif

if SX3->( dbSeek("JBK_DPREDI") ) .and. Alltrim(SX3->X3_RELACAO) == 'Iif(Inclui, " ", Posicione("JA4",1,xFilial("JA4")+M->JBK_CODLOC+M->JBK_CODPRE, "JA4_DESPRE"))'
	RecLock("SX3",.F.)
	SX3->X3_RELACAO := 'Iif(Inclui, " ", Posicione("JA4",1,xFilial("JA4")+JBO->(JBO_CODLOC+JBO_CODPRE), "JA4_DESPRE"))'
	SX3->( msUnlock() )
endif

if SX3->( dbSeek("JBK_ANDAR") ) .and. Alltrim(SX3->X3_RELACAO) == 'Iif(Inclui, " ", Posicione("JBO",1,xFilial("JBO")+JBK->JBK_CODCUR+JBK->JBK_PERLET+JBK->JBK_HABILI+JBK->JBK_TURMA, "JBO_ANDAR"))'
	RecLock("SX3",.F.)
	SX3->X3_RELACAO := 'Iif(Inclui, " ", JBO->JBO_ANDAR)'
	SX3->( msUnlock() )
endif

if SX3->( dbSeek("JBK_CODSAL") ) .and. Alltrim(SX3->X3_RELACAO) == 'Iif(Inclui, " ", Posicione("JBO",1,xFilial("JBO")+JBK->JBK_CODCUR+JBK->JBK_PERLET+JBK->JBK_HABILI+JBK->JBK_TURMA, "JBO_CODSAL"))'
	RecLock("SX3",.F.)
	SX3->X3_RELACAO := 'Iif(Inclui, " ", JBO->JBO_CODSAL)'
	SX3->( msUnlock() )
endif

if SX3->( dbSeek("JBK_DSALA") ) .and. Alltrim(SX3->X3_RELACAO) == 'Iif(Inclui, " ", Posicione("JA5",1,xFilial("JA5")+M->JBK_CODLOC+M->JBK_CODPRE+M->JBK_ANDAR+M->JBK_CODSAL, "JA5_DESCSA"))'
	RecLock("SX3",.F.)
	SX3->X3_RELACAO := 'Iif(Inclui, " ", Posicione("JA5",1,xFilial("JA5")+JBO->(JBO_CODLOC+JBO_CODPRE+JBO_ANDAR+JBO_CODSAL), "JA5_DESCSA"))'
	SX3->( msUnlock() )
endif

if SX3->( dbSeek("JBE_ATIVO") ) .and. !"B="$SX3->X3_CBOX
	RecLock("SX3",.F.)
	SX3->X3_CBOX := '1=Sim;2=Nao;3=Transferido;4=Trancado;5=Formado;6=Cancelado;7=Desistencia;8=Obito;9=Debitos Financeiros;A=Integralizado;B=Evadido'
	SX3->( msUnlock() )
endif


// filtro na consulta JAE
SXB->( dbSetOrder(1) )
if SXB->( !dbSeek("JAE   601") )
	RecLock("SXB",.T.)
	SXB->XB_ALIAS	:= Padr("JAE",6)
	SXB->XB_TIPO	:= "6"
	SXB->XB_SEQ		:= "01"
	SXB->XB_CONTEM	:= 'JAE->JAE_APLICA == ACFilJAE()'
	SXB->( msUnlock() )
endif

SX3->( DbSetOrder(2) )
 If SX3->(DbSeek("JF6_AGENCI") .and. (X3_GRPSXG <> "008"))//Agencia
	RecLock("SX3",.F.)
	SX3->X3_GRPSXG  := "008"
	SX3->( MsUnlock() )
 EndIf
 If SX3->(DbSeek("JF7_AGENCI") .and. (X3_GRPSXG <> "008"))//Agencia
	RecLock("SX3",.F.)
	SX3->X3_GRPSXG  := "008"
	SX3->( MsUnlock() )
 EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Libera a alteração do tamanho dos campos JCL_NOME e JA3_DESLOC         |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->( DbSetOrder(2) )
If SX3->(DbSeek("JA2_NOME  "))
	cUsado  := SX3->X3_USADO
	cReserv := SX3->X3_RESERV
	If SX3->(DbSeek("JA3_DESLOC"))
		If SX3->X3_USADO <> cUsado
			RecLock("SX3",.F.)
			SX3->X3_USADO  := cUsado
			SX3->( MsUnlock() )
		EndIf
		If SX3->X3_RESERV <> cReserv
			RecLock("SX3",.F.)
			SX3->X3_RESERV  := cReserv
			SX3->( MsUnlock() )
		EndIf
	EndIf
	If SX3->(DbSeek("JCL_NOME  "))
		If SX3->X3_USADO <> cUsado
			RecLock("SX3",.F.)
			SX3->X3_USADO  := cUsado
			SX3->( MsUnlock() )
		EndIf
		If SX3->X3_RESERV <> cReserv
			RecLock("SX3",.F.)
			SX3->X3_RESERV  := cReserv
			SX3->( MsUnlock() )
		EndIf
	EndIf
Endif

SX3->( dbSetOrder(2) )
if SX3->( dbSeek("JA7_HORAF") )
	If Alltrim(SX3->X3_CAMPO) == "JA7_HORAF"
		
		if !"ACISHORA"$Upper(SX3->X3_VALID)
			RecLock("SX3",.F.)
			if !Empty( Alltrim( SX3->X3_VALID ) )
				if ".OR."$Upper( SX3->X3_VALID )
					SX3->X3_VALID := "("+Alltrim( SX3->X3_VALID )+") .and. ACIsHora()"
				else
					SX3->X3_VALID := "("+Alltrim( SX3->X3_VALID )+") .and. ACIsHora()"
				endif
			else
				SX3->X3_VALID := "ACIsHora()"
			endif
			SX3->( msUnlock() )
		endif
		
	endif
endif

if SX3->( dbSeek("JAI_HRNDE") )
	If Alltrim(SX3->X3_CAMPO) $ "JAI_HRNDE"
		
		if !"ACISHORA"$Upper(SX3->X3_VALID)
			RecLock("SX3",.F.)
			if !Empty( Alltrim( SX3->X3_VALID ) )
				if ".OR."$Upper( SX3->X3_VALID )
					SX3->X3_VALID := "("+Alltrim( SX3->X3_VALID )+") .and. ACIsHora()"
				else
					SX3->X3_VALID := "("+Alltrim( SX3->X3_VALID )+") .and. ACIsHora()"
				endif
			else
				SX3->X3_VALID := "ACIsHora()"
			endif
			SX3->( msUnlock() )
		endif
		
	endif
endif

if SX3->( dbSeek("JAI_HRNATE") )
	If Alltrim(SX3->X3_CAMPO) $ "JAI_HRNATE"
		
		if !"ACISHORA"$Upper(SX3->X3_VALID)
			RecLock("SX3",.F.)
			if !Empty( Alltrim( SX3->X3_VALID ) )
				if ".OR."$Upper( SX3->X3_VALID )
					SX3->X3_VALID := "("+Alltrim( SX3->X3_VALID )+") .and. ACIsHora()"
				else
					SX3->X3_VALID := "("+Alltrim( SX3->X3_VALID )+") .and. ACIsHora()"
				endif
			else
				SX3->X3_VALID := "ACIsHora()"
			endif
			SX3->( msUnlock() )
		endif
		
	endif
endif

if SX3->( dbSeek("JAI_HREDE") )
	If Alltrim(SX3->X3_CAMPO) $ "JAI_HREDE"
		
		if !"ACISHORA"$Upper(SX3->X3_VALID)
			RecLock("SX3",.F.)
			if !Empty( Alltrim( SX3->X3_VALID ) )
				if ".OR."$Upper( SX3->X3_VALID )
					SX3->X3_VALID := "("+Alltrim( SX3->X3_VALID )+") .and. ACIsHora()"
				else
					SX3->X3_VALID := "("+Alltrim( SX3->X3_VALID )+") .and. ACIsHora()"
				endif
			else
				SX3->X3_VALID := "ACIsHora()"
			endif
			SX3->( msUnlock() )
		endif
		
	endif
endif

if SX3->( dbSeek("JAI_HREATE") )
	If Alltrim(SX3->X3_CAMPO) $ "JAI_HREATE"
		
		if !"ACISHORA"$Upper(SX3->X3_VALID)
			RecLock("SX3",.F.)
			if !Empty( Alltrim( SX3->X3_VALID ) )
				if ".OR."$Upper( SX3->X3_VALID )
					SX3->X3_VALID := "("+Alltrim( SX3->X3_VALID )+") .and. ACIsHora()"
				else
					SX3->X3_VALID := "("+Alltrim( SX3->X3_VALID )+") .and. ACIsHora()"
				endif
			else
				SX3->X3_VALID := "ACIsHora()"
			endif
			SX3->( msUnlock() )
		endif
		
	endif
endif

if SX3->( dbSeek("JAI_GRIGB") )
	
	If Alltrim(SX3->X3_CAMPO) $ "JA7_HORAF"
		
		if !"ACISHORA"$Upper(SX3->X3_VALID)
			RecLock("SX3",.F.)
			if !Empty( Alltrim( SX3->X3_VALID ) )
				if ".OR."$Upper( SX3->X3_VALID )
					SX3->X3_VALID := "("+Alltrim( SX3->X3_VALID )+") .and. ACIsHora()"
				else
					SX3->X3_VALID := "("+Alltrim( SX3->X3_VALID )+").and. ACIsHora()"
				endif
			else
				SX3->X3_VALID := "ACIsHora()"
			endif
			SX3->( msUnlock() )
		endif
		
	endif
	
endif

if SX3->( dbSeek("JAC_HRILA") )
	
	If Alltrim(SX3->X3_CAMPO) $ "JAC_HRILA"
		
		if !"ACISHORA"$Upper(SX3->X3_VALID)
			RecLock("SX3",.F.)
			if !Empty( Alltrim( SX3->X3_VALID ) )
				if ".OR."$Upper( SX3->X3_VALID )
					SX3->X3_VALID := "("+Alltrim( SX3->X3_VALID )+") .and. ACIsHora()"
				else
					SX3->X3_VALID := "("+Alltrim( SX3->X3_VALID )+") .and. ACIsHora()"
				endif
			else
				SX3->X3_VALID := "ACIsHora()"
			endif
			SX3->( msUnlock() )
		endif
		
	endif
	
endif

if SX3->( dbSeek("JBD_HORA1") )
	If Alltrim(SX3->X3_CAMPO) $ "JBD_HORA1"
		
		if !"ACISHORA"$Upper(SX3->X3_VALID)
			RecLock("SX3",.F.)
			if !Empty( Alltrim( SX3->X3_VALID ) )
				if ".OR."$Upper( SX3->X3_VALID )
					SX3->X3_VALID := "("+Alltrim( SX3->X3_VALID )+") .and. ACIsHora()"
				else
					SX3->X3_VALID := "("+Alltrim( SX3->X3_VALID )+") .and. ACIsHora()"
				endif
			else
				SX3->X3_VALID := "ACIsHora()"
			endif
			SX3->( msUnlock() )
		endif
		
	endif
endif

if SX3->( dbSeek("JBD_HORA2") )
	If Alltrim(SX3->X3_CAMPO) $ "JBD_HORA2"
		
		if !"ACISHORA"$Upper(SX3->X3_VALID)
			RecLock("SX3",.F.)
			if !Empty( Alltrim( SX3->X3_VALID ) )
				if ".OR."$Upper( SX3->X3_VALID )
					SX3->X3_VALID := "("+Alltrim( SX3->X3_VALID )+") .and. ACIsHora()"
				else
					SX3->X3_VALID := "("+Alltrim( SX3->X3_VALID )+") .and. ACIsHora()"
				endif
			else
				SX3->X3_VALID := "ACIsHora()"
			endif
			SX3->( msUnlock() )
		endif
		
	endif
endif

SIX->( dbSetOrder(1) )
SIX->( dbSeek("SE1") )

While SIX->( !eof() .And. INDICE == "SE1" )
	If Alltrim(SIX->CHAVE)=='E1_FILIAL+E1_NUMRA+DTOS(E1_VENCTO)+E1_PREFIXO'
		RecLock( "SIX", .F. )
		SIX->NICKNAME := 'SE116'
		SIX->( MsUnlock() )
	EndIf
	SIX->( dbSkip() )
EndDo

//Altera os Campos E1_DTDESC1, E1_DTDESC2 E E1_DTDESC3 / PARA USADO COM AS MESMAS CONFIGURACOES DO E1_VLBOLSA
If SX3->( dbSeek("E1_VLBOLSA") )
	
	cUsado	:= SX3->X3_USADO
	cReserv	:= SX3->X3_RESERV
	
	if SX3->( dbSeek("E1_DTDESC1") )
		RecLock("SX3",.F.)
		SX3->X3_USADO	:= cUsado
		SX3->X3_RESERV  := cReserv
		SX3->( MsUnlock() )
	endif
	
	if SX3->( dbSeek("E1_DTDESC2") )
		RecLock("SX3",.F.)
		SX3->X3_USADO	:= cUsado
		SX3->X3_RESERV  := cReserv
		SX3->( MsUnlock() )
	endif
	
	if SX3->( dbSeek("E1_DTDESC3") )
		RecLock("SX3",.F.)
		SX3->X3_USADO	:= cUsado
		SX3->X3_RESERV  := cReserv
		SX3->( MsUnlock() )
	endif
	
Endif

//Associa o campo JIF_PARTIT ao Grupo de Campos (011-Parcela)
if SX3->( dbSeek("JIF_PARTIT") )
	RecLock("SX3",.F.)
	SX3->X3_GRPSXG := "011"
	SX3->( MsUnlock() )
endif


// cria valid para o campo JAF_CODMOD
if SX3->( dbSeek("JAF_CODMOD") ) 
	RecLock("SX3",.F.)
	If Alltrim(SX3->X3_VALID) <> "ExistCpo('JHV',M->JAF_CODMOD,1) .and. A210VlMod(M->JAF_CODMOD)"
		SX3->X3_VALID := "Vazio() .or. (ExistCpo('JHV',M->JAF_CODMOD,1) .and. A210VlMod(M->JAF_CODMOD))"
	EndIf
	If !Empty(SX3->X3_WHEN)
		SX3->X3_VALID := ""
	EndIf	
	SX3->( MsUnlock() )
endif

if SX3->( dbSeek("JI2_CODGRP") ) 
	RecLock("SX3",.F.)
	If Alltrim(SX3->X3_TRIGGER) <> "S"
		SX3->X3_TRIGGER := "S"
	EndIf
	If Alltrim(SX3->X3_VALID) <> "A210VALGRP() .AND. ExistCpo('JHX',M->JI2_CODGRP)"
		SX3->X3_VALID := "A210VALGRP() .AND. ExistCpo('JHX',M->JI2_CODGRP)"
	EndIf
		
	SX3->( MsUnlock() )
endif
//altera consulta padrao JHV para filtrar somente modelo curricular disponivel
aADD(aSXBMD,{ "JHV   ",; //XB_ALIAS
"6",; //XB_TIPO
"01",;//XB_SEQ
"",;//XB_COLUNA
"",;//XB_DESCRI
"JHV_STATUS = '1'"  })//XB_CONTEM


SXB->( dbSetOrder(1) ) //XB_ALIAS+XB_TIPO+XB_SEQ+XB_COLUNA
if SXB->( dbSeek(aSXBMD[1,1] + aSXBMD[1,2] + aSXBMD[1,3] + aSXBMD[1,4] ) )
	if SXB->(Alltrim(XB_DESCRI)+Alltrim(XB_CONTEM)) <> aSXBMD[1,5] + aSXBMD[1,6]
		RecLock("SXB",.F.)                      
		SXB->XB_DESCRI	:= aSXBMD[1,5]                    
		SXB->XB_CONTEM	:= aSXBMD[1,6]                                                      
		SXB->( msUnlock() )
   	EndIf
Else
	RecLock("SXB",.T.)
	SXB->XB_ALIAS	:= aSXBMD[1,1]
	SXB->XB_TIPO	:= aSXBMD[1,2]
	SXB->XB_SEQ		:= aSXBMD[1,3]                 
	SXB->XB_COLUNA	:= aSXBMD[1,4] 
	SXB->XB_DESCRI	:= aSXBMD[1,5]                    
	SXB->XB_CONTEM	:= aSXBMD[1,6]                    
	SXB->( msUnlock() )

EndIf
        
            
SXB->(dbSetOrder(1))
If SXB->( dbSeek("J27   101"))  .and. (SXB->XB_WCONTEM <> SXB->XB_CONTEM)
	While SXB->( ! Eof() .And. Left( XB_ALIAS, 3 ) == "J27" )      
	
		IF (SXB->XB_TIPO == "1") .or. ((SXB->XB_TIPO == "4") .and. (SXB->XB_COLUNA == "05")) .or.  (SXB->XB_TIPO == "5") 	
				If SXB->XB_WCONTEM <> SXB->XB_CONTEM
					RecLock( "SXB", .F. )
					SXB->XB_WCONTEM := SXB->XB_CONTEM 
					SXB->( msUnlock() )
				Endif
	    ENDIF	   
	    	    
	    IF (SXB->XB_TIPO == "6") .and.  (SXB->XB_WCONTEM <> 'JBK->( JBK_CODCUR == aDados[2] .and. JBK_PERLET == aDados[4] .and. JBK_HABILI == aDados[8] .and. JBK_ATIVO == "1" ) .and. JBK->JBK_TURMA # aDados[3]')
        	RecLock( "SXB", .F. )
	        SXB->XB_WCONTEM	:= 'JBK->( JBK_CODCUR == aDados[2] .and. JBK_PERLET == aDados[4] .and. JBK_HABILI == aDados[8] .and. JBK_ATIVO == "1" ) .and. JBK->JBK_TURMA # aDados[3]'                                                                                                      
        	SXB->( msUnlock() )
	    ENDIF 	
	    					
		SXB->( dbSkip() )
	Enddo
EndIf                                               
//Libera a alteração do tamanho do campo JBE_BOLETO e JC7_BOLETO

SX3->( DbSetOrder(2) )
If SX3->(DbSeek("E1_NRDOC  "))
	cUsado  := SX3->X3_USADO
	cReserv := SX3->X3_RESERV
	If SX3->(DbSeek("JBE_BOLETO"))
		If SX3->X3_USADO <> cUsado
			RecLock("SX3",.F.)
			SX3->X3_USADO  := cUsado
			SX3->( MsUnlock() )
		EndIf
		If SX3->X3_RESERV <> cReserv
			RecLock("SX3",.F.)
			SX3->X3_RESERV  := cReserv
			SX3->( MsUnlock() )
		EndIf
	EndIf 
	If SX3->(DbSeek("JC7_BOLETO"))
		If SX3->X3_USADO <> cUsado
			RecLock("SX3",.F.)
			SX3->X3_USADO  := cUsado
			SX3->( MsUnlock() )
		EndIf
		If SX3->X3_RESERV <> cReserv
			RecLock("SX3",.F.)
			SX3->X3_RESERV  := cReserv
			SX3->( MsUnlock() )
		EndIf
	EndIf
Endif            

//Ajusta SX5 inclusao na tabela FR - alunos evadidos
DbSelectArea("SX5")
SX5->(dbSetOrder( 1 ))
if !dbseek( xFilial("SX5") + "FR" +  "B" )
	
	RecLock( "SX5", .T. )
	
	SX5->X5_FILIAL := xFilial("SX5")
	SX5->X5_TABELA := "FR"
	SX5->X5_CHAVE := "B"
	SX5->X5_DESCRI := "Evadido"
	SX5->X5_DESCSPA := "Evadido"
	SX5->X5_DESCENG := "Evadido"
	
	MsUnlock()           
endif             

SX3->( DbSetOrder(2) )
// INCLUSÃO DA VALIDAÇÃO PARA VALIDAR NA FORMA DE PAGTO A VALIDADE DA BOLSA
// FONTE ACAXFUNA
If SX3->( dbSeek("JIF_VENCTO") ) .and. alltrim(SX3->X3_VALID) <> 'AcValAcols() .AND. ACADTBOLSA("JIF_VENCTO")'
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'AcValAcols() .and. ACADTBOLSA("JIF_VENCTO")'
	SX3->( msUnlock() )
Endif	

If SX3->( dbSeek("JIF_VALOR") ) .and. alltrim(SX3->X3_VALID) <> 'Positivo() .and. AcValAcols() .and. ACADTBOLSA("JIF_VALOR")'
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'Positivo() .and. AcValAcols() .and. ACADTBOLSA("JIF_VALOR")'
	SX3->( msUnlock() )
Endif	

If SX3->( dbSeek("JIF_VBOLSA") ) .and. alltrim(SX3->X3_VALID) <> 'Positivo() .and. AC060VldBo() .and. AcValAcols()'
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'Positivo() .and. AC060VldBo() .and. AcValAcols()'
	SX3->( msUnlock() )
Endif	

//Inclsao do novo indice na tabela JIF (indice 3)
SIX->( dbSetOrder(1) )
if SIX->( dbSeek("JIF") )
	if !SIX->( dbSeek("JIF3") )
		RecLock("SIX",.T.)
	    SIX->INDICE := "JIF"
	    SIX->ORDEM  := "3"
	    SIX->CHAVE  := "JIF_FILIAL+JIF_CODPLA+JIF_CODSER+JIF_ITEM"
	    SIX->DESCRICAO:= "Plano+Servico+Item"
	    SIX->PROPRI := "S"
		SIX->( msUnlock() )
	endif
endif

//Inclusao da Consulta padrao JA2001 (Alunos x Clientes)
dbSelectArea("SXB")
dbSetOrder(1)
aRegs:={}

//XB_ALIAS,XB_TIPO,XB_SEQ,XB_COLUNA,XB_DESCRI,XB_DESCRISPA,XB_DESCENG,XB_CONTEM,XB_WCONTEM
AADD(aRegs,{'JA2001',"1","01","DB","Alunos x Clientes"  ,"Alunos x Clientes"    ,"Alunos x Clientes"  ,"JA2"  						,""})
AADD(aRegs,{'JA2001',"2","01","01","Numero do Ra"		,"Numero de Ra"			,"Ra No."			  ,""	  						,""})
AADD(aRegs,{'JA2001',"2","02","02","Cpf"				,"Cpf"					,"Cpf"				  ,""	  						,""})
AADD(aRegs,{'JA2001',"4","01","01","Numero do Ra"		,"Numero de Ra"			,"Ra No."			  ,"JA2_NUMRA"  				,""})
AADD(aRegs,{'JA2001',"4","01","02","Nome"				,"Nombre"				,"Name"				  ,"JA2_NOME"   				,""})
AADD(aRegs,{'JA2001',"4","01","03","Cliente"			,"Cliente"				,"Customer"			  ,"JA2_CLIENT" 				,""})
AADD(aRegs,{'JA2001',"4","01","04","Loja"				,"Tienda"				,"Unit"				  ,"JA2_LOJA"					,""})
AADD(aRegs,{'JA2001',"4","02","01","Numero do RA"		,"Numero de RA"			,"RA No."			  ,"JA2_NUMRA"					,""})
AADD(aRegs,{'JA2001',"4","02","02","Nome"				,"Nombre"				,"Name"				  ,"JA2_NOME"					,""})
AADD(aRegs,{'JA2001',"4","02","03","Cliente"			,"Cliente"				,"Customer"			  ,"JA2_CLIENT"					,""})
AADD(aRegs,{'JA2001',"4","02","04","Loja"				,"Tienda"				,"Unit"				  ,"JA2_LOJA"		 			,""})
AADD(aRegs,{'JA2001',"5","01",""  ,""					,""		 				,""					  ,"JA2->JA2_NUMRA"  			,""})
AADD(aRegs,{'JA2001',"5","02",""  ,""					,""						,""					  ,"JA2->JA2_CLIENT"         	,""})
AADD(aRegs,{'JA2001',"5","03",""  ,""					,""						,""					  ,"JA2->JA2_LOJA"           	,""})
AADD(aRegs,{'JA2001',"6","01",""  ,""					,""						,""					  ,"#AcSXBFil('JA2', 'JA2')"    ,""})

//VERIFICA SE SXB JA POSSUI AS CONSULTAS
FOR i := 1 to LEN(aRegs)   
	IF !dbSeek('JA2001'+aRegs[i,2]+aRegs[i,3]+aRegs[i,4])  
	   	if	RecLock("SXB",.T.)
			FOR j := 1 to FCount()
				IF j <= LEN(aRegs[i])
					FieldPut(j,aRegs[i,j])
				ENDIF
			NEXT
		SXB->(MsUnlock())
		endif       
	ENDIF
NEXT

SXB->( dbSetOrder(1))
IF !(SXB->( dbSeek("J19001") ))
	Begin Transaction
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J19001"
		SXB->XB_TIPO	:= "1"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "DB"
		SXB->XB_DESCRI	:= "Curso X Alunos"
		SXB->XB_DESCSPA := ""
		SXB->XB_DESCENG	:= ""
		SXB->XB_CONTEM	:= "JBE"   
		SXB->XB_WCONTEM	:= "JBE"
		MsUnlock()
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J19001"
		SXB->XB_TIPO	:= "2"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "01"
		SXB->XB_DESCRI	:= "Numero Ra + Cod.curs"
		SXB->XB_DESCSPA := ""
		SXB->XB_DESCENG	:= ""
		MsUnlock()
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J19001"
		SXB->XB_TIPO	:= "4"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "01"
		SXB->XB_DESCRI	:= "Cod.Curso"
		SXB->XB_DESCSPA := ""
		SXB->XB_DESCENG	:= ""
		SXB->XB_CONTEM	:="JBE->JBE_CODCUR"
		SXB->XB_WCONTEM	:="JBE->JBE_CODCUR"
		MsUnlock()
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J19001"
		SXB->XB_TIPO	:= "4"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "02"
		SXB->XB_DESCRI	:= "Descricao"
		SXB->XB_DESCSPA := ""
		SXB->XB_DESCENG	:= ""
		SXB->XB_CONTEM	:= 'Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_DESC")'
		SXB->XB_WCONTEM	:= 'Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_DESC")'
		MsUnlock()
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J19001"
		SXB->XB_TIPO	:= "4"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA	:= "03"
		SXB->XB_DESCRI	:= "Per.Letivo"
		SXB->XB_DESCSPA := ""
		SXB->XB_DESCENG	:= ""
		SXB->XB_CONTEM	:= 'Posicione("JAR",1,xFilial("JAR")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI,"JAR_DPERLET")'
		SXB->XB_WCONTEM	:= 'Posicione("JAR",1,xFilial("JAR")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI,"JAR_DPERLET")'
		MsUnlock()
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J19001"
		SXB->XB_TIPO	:= "4"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_COLUNA 	:= "04"
		SXB->XB_DESCRI	:= "Habilitacao"
		SXB->XB_DESCSPA := ""
		SXB->XB_DESCENG	:= ""
		SXB->XB_CONTEM	:= 'Posicione("JDK",1,xFilial("JDK")+JBE->JBE_HABILI,"JDK_DESC")' 
		SXB->XB_WCONTEM	:= 'Posicione("JDK",1,xFilial("JDK")+JBE->JBE_HABILI,"JDK_DESC")'
		MsUnlock()
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J19001"
		SXB->XB_TIPO	:= "5"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_CONTEM	:= "JBE->JBE_CODCUR"
		SXB->XB_WCONTEM	:= "JBE->JBE_CODCUR"
		MsUnlock()
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J19001"
		SXB->XB_TIPO	:= "5"
		SXB->XB_SEQ		:= "02" 
		SXB->XB_CONTEM	:= 'Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_DESC")'
		SXB->XB_WCONTEM	:= 'Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_DESC")'
		MsUnlock()
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J19001"
		SXB->XB_TIPO	:= "5"
		SXB->XB_SEQ		:= "03" 
		SXB->XB_CONTEM	:= "JBE->JBE_PERLET"
		SXB->XB_WCONTEM	:= "JBE->JBE_PERLET"
		MsUnlock() 
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J19001"
		SXB->XB_TIPO	:= "5"
		SXB->XB_SEQ		:= "04" 
   		SXB->XB_CONTEM	:= "JBE->JBE_HABILI"
		SXB->XB_WCONTEM	:= "JBE->JBE_HABILI"
		MsUnlock()    
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J19001"
		SXB->XB_TIPO	:= "5"
		SXB->XB_SEQ		:= "05" 
		SXB->XB_CONTEM	:= 'Posicione("JDK",1,xFilial("JDK")+JBE->JBE_HABILI,"JDK_DESC")'
		SXB->XB_WCONTEM	:= 'Posicione("JDK",1,xFilial("JDK")+JBE->JBE_HABILI,"JDK_DESC")'
		MsUnlock() 
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J19001"
		SXB->XB_TIPO	:= "5"
		SXB->XB_SEQ		:= "06" 
		SXB->XB_CONTEM	:= "JBE->JBE_TURMA"
		SXB->XB_WCONTEM	:= "JBE->JBE_TURMA"
		MsUnlock()
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J19001"
		SXB->XB_TIPO	:= "5"
		SXB->XB_SEQ		:= "07" 
		SXB->XB_CONTEM	:= 'Posicione("JAR",1,xFilial("JAR")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI,"JAR_ANOLET")'
		SXB->XB_WCONTEM	:= 'Posicione("JAR",1,xFilial("JAR")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI,"JAR_ANOLET")'
		MsUnlock()
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J19001"
		SXB->XB_TIPO	:= "5"
		SXB->XB_SEQ		:= "08" 
		SXB->XB_CONTEM	:= 'Posicione("JAR",1,xFilial("JAR")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI,"JAR_PERIOD")'
		SXB->XB_WCONTEM	:= 'Posicione("JAR",1,xFilial("JAR")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI,"JAR_PERIOD")'
		MsUnlock() 
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J19001"
		SXB->XB_TIPO	:= "5"
		SXB->XB_SEQ		:= "09" 
		SXB->XB_CONTEM	:= 'Posicione("JA2",1,xFilial("JA2")+JBE->JBE_NUMRA,"JA2_FRESID")'
		SXB->XB_WCONTEM	:= 'Posicione("JA2",1,xFilial("JA2")+JBE->JBE_NUMRA,"JA2_FRESID")'
		MsUnlock()
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J19001"
		SXB->XB_TIPO	:= "5"
		SXB->XB_SEQ		:= "10" 
		SXB->XB_CONTEM	:= 'Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_UNIDAD")'
		SXB->XB_WCONTEM	:= 'Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_UNIDAD")'
		MsUnlock()
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J19001"
		SXB->XB_TIPO	:= "5"
		SXB->XB_SEQ		:= "11" 
		SXB->XB_CONTEM	:= 'Posicione("JA3",1,xFilial("JA3")+JAH->JAH_UNIDAD,"JA3_DESLOC")'
		SXB->XB_WCONTEM	:= 'Posicione("JA3",1,xFilial("JA3")+JAH->JAH_UNIDAD,"JA3_DESLOC")'
		MsUnlock()  
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J19001"
		SXB->XB_TIPO	:= "5"
		SXB->XB_SEQ		:= "12" 
		SXB->XB_CONTEM	:= "JAH->JAH_CURSO"
		SXB->XB_WCONTEM	:= "JAH->JAH_CURSO"
		MsUnlock()
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J19001"
		SXB->XB_TIPO	:= "5"
		SXB->XB_SEQ		:= "13" 
		SXB->XB_CONTEM	:= 'Posicione("JAF",1,xFilial("JAF")+JAH->JAH_CURSO+JAH->JAH_VERSAO,"JAF_DESC")'
		SXB->XB_WCONTEM	:= 'Posicione("JAF",1,xFilial("JAF")+JAH->JAH_CURSO+JAH->JAH_VERSAO,"JAF_DESC")'
		MsUnlock()
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J19001"
		SXB->XB_TIPO	:= "5"
		SXB->XB_SEQ		:= "14" 
		SXB->XB_CONTEM	:= "JAH->JAH_VERSAO"
		SXB->XB_WCONTEM	:= "JAH->JAH_VERSAO"
		MsUnlock()
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J19001"
		SXB->XB_TIPO	:= "7"
		SXB->XB_SEQ		:= "01" 
		SXB->XB_CONTEM	:= 'xFilial("JBE")+Alltrim(M->JBH_CODIDE)'
		SXB->XB_WCONTEM	:= 'xFilial("JBE")+aDados[1]'
		MsUnlock() 
		Reclock( "SXB", .T.)
		SXB->XB_ALIAS	:= "J19001"
		SXB->XB_TIPO	:= "7"
		SXB->XB_SEQ		:= "02" 
		SXB->XB_CONTEM	:= 'xFilial("JBE")+Alltrim(M->JBH_CODIDE)'
		SXB->XB_WCONTEM	:= 'xFilial("JBE")+aDados[1]'
		MsUnlock()
	End Transaction
EndIf

//Ajusta SX7
dbSelectArea( "SX7" )
dbSetOrder( 1 )//X7_CAMPO+X7_SEQUENC

if SX7->( dbseek( "JGX_DISEQV"+"001" ) ) .and. SX7->X7_CDOMIN <> "JGX_DDISEQ"
	RecLock("SX7",.F.)
	SX7->X7_CDOMIN := "JGX_DDISEQ"
	SX7->( msUnlock() )
endif

DbSelectArea("SX3")
dbSetOrder( 2 )

If SX3->( DBSeek( "JBI_STATUS" ) )

	If SX3->X3_VALID != "A410ValDep()"

		RecLock("SX3",.F.)
		SX3->X3_VALID := "A410ValDep()"
		SX3->( msUnlock() )

	EndIf

Endif




dbSelectArea('SXB')
SXB->(dbSetOrder(1))  
if SXB->(dbSeek('JAH   40207')) .and. alltrim(SXB->XB_CONTEM) == 'AC080VLSXB(M->JA6_ANOLET,JAH->JAH_CODIGO)'
	RecLock('SXB',.F.)
	SXB->XB_CONTEM := 'Posicione("JAR",1,xFilial("JAR") + JAH->JAH_CODIGO,"JAR_ANOLET")'
	SXB->(msUnlock())
endif
if SXB->(dbSeek('JAH   40103')) .and. alltrim(SXB->XB_CONTEM) == 'AC080VLSXB(M->JA6_ANOLET,JAH->JAH_CODIGO)'
	RecLock('SXB',.F.)
	SXB->XB_CONTEM := 'Posicione("JAR",1,xFilial("JAR") + JAH->JAH_CODIGO,"JAR_ANOLET")'
	SXB->(msUnlock())
endif
                      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria a consulta padrao JAH001 caso esta nao exista.        ³
//³Utilizada no cadastro do processo seletivo para considerar ³
//³os cursos do tipo nao ciclico                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('SXB')
SXB->(dbSetOrder(1))  
if SXB->(!dbSeek('JAH001'))
	aCampos  := {}
	aEstrut  := {"XB_ALIAS", "XB_TIPO", "XB_SEQ", "XB_COLUNA", "XB_DESCRI", "XB_DESCSPA", "XB_DESCENG", "XB_CONTEM", "XB_WCONTEM"}
	aADD(aCampos,{'JAH001','1','01','DB','Curso Vigente','Curso Vigente','Curso Vigente','JAH'            })
	aADD(aCampos,{'JAH001','2','01','01','Codigo'       ,'Codigo'       ,'Codigo'       ,''               })
	aADD(aCampos,{'JAH001','2','02','02','Descricao'    ,'Descricao'    ,'Descricao'    ,''               })
	aADD(aCampos,{'JAH001','4','01','01','Codigo'       ,'Codigo'       ,'Codigo'       ,'JAH->JAH_CODIGO'})
	aADD(aCampos,{'JAH001','4','01','02','Descricao'    ,'Descricao'    ,'Descricao'    ,'JAH->JAH_DESC'  })
	aADD(aCampos,{'JAH001','4','01','03','Ano Letivo'   ,'Ano Letivo'   ,'Ano Letivo'   ,'AC080VLSXB(M->JA6_ANOLET,JAH->JAH_CODIGO)'})
	aADD(aCampos,{'JAH001','4','01','04','Turno'        ,'Turno'        ,'Turno'        ,"Tabela('F5',JAH->JAH_TURNO,.F.)"})
	aADD(aCampos,{'JAH001','4','02','01','Codigo'       ,'Codigo'       ,'Codigo'       ,'JAH->JAH_CODIGO'})
	aADD(aCampos,{'JAH001','4','02','02','Descricao'    ,'Descricao'    ,'Descricao'    ,'JAH->JAH_DESC'  })
	aADD(aCampos,{'JAH001','4','02','03','Ano Letivo'   ,'Ano Letivo'   ,'Ano Letivo'   ,'AC080VLSXB(M->JA6_ANOLET,JAH->JAH_CODIGO)'})
	aADD(aCampos,{'JAH001','4','02','04','Turno'        ,'Turno'        ,'Turno'        ,"Tabela('F5',JAH->JAH_TURNO,.F.)"})
	aADD(aCampos,{'JAH001','5','01','  ',''             ,''             ,''             ,'JAH->JAH_CODIGO'})
	aADD(aCampos,{'JAH001','6','01','  ',''             ,''             ,''             ,'#ACSXBFIL("JAH","JAH")'         })
	aADD(aCampos,{'JAH001','8','01','  ',''             ,''             ,''             ,'ACA110SXB()'    })
	
	For i := 1 To Len(aCampos)
		RecLock("SXB",.T.)
		For j:=1 To Len(aCampos[i])
			If FieldPos(aEstrut[j]) > 0
				FieldPut(FieldPos(aEstrut[j]),aCampos[i,j])
			EndIf
		Next j
		SXB->(MsUnLock())
	Next i
endif

//Substitui a consulta padrao JAH por JAH001 no campo JA7_CODCUR
dbSelectArea('SX3')
SX3->(dbSetOrder(2))
If SX3->(dbSeek('JA7_CODCUR')) .and. alltrim(SX3->X3_F3) != 'JAH001'
	RecLock('SX3',.F.)
	SX3->X3_F3 := 'JAH001'
	SX3->(msUnlock())
endif

//Inclui campo JA1_PARTIT no grupo de campo 011 - Parcela
If SX3->(dbSeek('JA1_PARTIT')) .and. alltrim(SX3->X3_GRPSXG) != '011'
	RecLock('SX3',.F.)
	SX3->X3_GRPSXG := '011'
	SX3->(msUnlock())
endif


SXG->( dbSetOrder(1) )
if SXG->( dbSeek("018") )
	// Altera tamanho do grupo 018 
	RecLock( "SXG", .F. )
	SXG->XG_DESCRI  := "Titulos"
	SXG->XG_SIZEMAX := 9
	SXG->XG_SIZEMIN := 6
	SXG->XG_SIZE    := 9
	SXG->( msUnlock() )
endif	

SXG->( dbSetOrder(1) )
if SXG->( !dbSeek("019") )

	// Criacao do Grupo 019 - Descricao do Processo Seletivo
	RecLock( "SXG", .T. )
	SXG->XG_GRUPO   := "019"
	SXG->XG_DESCRI  := "Descricao do Processo Seletivo"
	SXG->XG_SIZEMAX := 30
	SXG->XG_SIZEMIN := 30
	SXG->XG_SIZE    := 30
	SXG->XG_PICTURE := "@!"
	SXG->( msUnlock() )

Endif	
         

SX3->( dbSetOrder(2) )
for nInd := 1 to len( aCposSXG2 )
	if SX3->( dbSeek( aCposSXG2[nInd] ) )
		RecLock( "SX3", .F. )
		SX3->X3_GRPSXG	:= "019"
		SX3->( msUnlock() )
	endif
next nInd


SX3->(DbSetOrder(2))
If SX3->(DbSeek("JAE_CARGA"))
	
	RECLOCK("SX3" , .F.)
	X3_TAMANHO	:= 7
	X3_DECIMAL	:= 2 
	X3_PICTURE	:= '@E 9,999.99'	
	SX3->(MsUnlock())
	
	if SELECT("JAE") > 0
		JAE->(dbCloseArea())
	endif

	X31UpdTable("JAE")
	dbSelectArea("JAE")	
	
Endif

DbSelectArea("SXB")
SXB->(DbSetOrder(1))
                 
if SXB->( dbSeek("J1L   701") )
	RecLock("SXB",.F.)
	SXB->( dbDelete() )
	SXB->( msUnlock() )
endif

if SXB->( dbSeek("J1L   702") )
	RecLock("SXB",.F.)
	SXB->( dbDelete() )
	SXB->( msUnlock() )
endif

if SXB->( dbSeek("J1L   601") ) .AND. SXB->XB_CONTEM <> 'ACFILJDA()'
	RecLock("SXB",.F.)
	SXB->XB_CONTEM := 'ACFILJDA()'
	SXB->( msUnlock() )
endif

DbSelectArea("SX3")
DbSetOrder(2)

If SX3->(DbSeek("JBF_DOCUM")) 
	If X3_TAMANHO <> 254
		RECLOCK("SX3" , .F.)
		X3_TAMANHO	:= 254
		SX3->(MsUnlock())	
	Endif
Endif                 

If SX3->(DbSeek("JBG_DOCUM")) 
	If X3_TAMANHO <> 254
		RECLOCK("SX3" , .F.)
		X3_TAMANHO	:= 254
		SX3->(MsUnlock())	
	Endif
Endif               

If SX3->(DbSeek("JC9_DOCTO")) 
	If X3_TAMANHO <> 254
		RECLOCK("SX3" , .F.)
		X3_TAMANHO	:= 254
		SX3->(MsUnlock())	
	Endif
Endif

If SX3->(DbSeek("JIY_ARQUIV")) 
	If X3_TAMANHO <> 254
		RECLOCK("SX3" , .F.)
		X3_TAMANHO	:= 254
		SX3->(MsUnlock())	
	Endif
Endif

If SX3->(DbSeek("JIY_RESPAU")) 
	If X3_TAMANHO <> 254
		RECLOCK("SX3" , .F.)
		X3_TAMANHO	:= 254
		SX3->(MsUnlock())	
	Endif
Endif

If SX3->(DbSeek("JBF_DOCUM")) 
	If X3_RESERV <> '†€'
		RECLOCK("SX3" , .F.)
		X3_RESERV	:= '†€'
		SX3->(MsUnlock())	
	Endif
Endif                 

If SX3->(DbSeek("JBG_DOCUM")) 
	If X3_RESERV <> '†€'
		RECLOCK("SX3" , .F.)
		X3_RESERV	:= '†€'
		SX3->(MsUnlock())	
	Endif
Endif                 
                    
If SX3->(DbSeek("JIY_ARQUIV")) 
	If X3_RESERV <> 'ƒ€'
		RECLOCK("SX3" , .F.)
		X3_RESERV	:= 'ƒ€'
		SX3->(MsUnlock())	
	Endif
Endif                 

If SX3->(DbSeek("JIY_RESPAU")) 
	If X3_RESERV <> 'ƒ€'
		RECLOCK("SX3" , .F.)
		X3_RESERV	:= 'ƒ€'
		SX3->(MsUnlock())	
	Endif
Endif                 
DbSelectArea("SXB")
SXB->(DbSetOrder(1))
If SXB->(dbSeek('JCB   601')) 
	RecLock("SXB", .F.)
	SXB->( dbDelete() )
	SXB->( msUnlock() )
Endif

//se a Consulta JA1 tiver opção de inclusao, chamar a rotina cadastro de candidato
If SXB->( DbSeek( "JA1   301" ) ) .And. ! (Alltrim(SXB->XB_CONTEM) == "01#Acaa070()" ) 
	SXB->( RecLock("SXB", .F.) )
	SXB->XB_CONTEM  := "01#Acaa070()"
	SXB->( MsUnlock() )
EndIf
     
If SX3->(DbSeek("JIF_CODSER"))
	//pega item nao usado
	cUsado  := SX3->X3_USADO
	If SX3->(DbSeek("JIF_ITEM  ")) .and. SX3->X3_USADO <> cUsado	
		Reclock("SX3", .F.)
		SX3->X3_USADO := cUsado	
		SX3->( MSUnlock() )
	EndIf
	If SX3->(DbSeek("JC1_PERREQ"))	 .and. SX3->X3_USADO <> cUsado	
		Reclock("SX3", .F.)
		SX3->X3_USADO := cUsado	
		SX3->( MSUnlock() )
	EndIf

EndIf                          
If SX3->(DbSeek("JC1_EST   "))	 .and. SX3->X3_F3 <> "12"
	Reclock("SX3", .F.)
	SX3->X3_F3 := "12"	
	SX3->( MSUnlock() )
EndIf

SX3->( DBSetOrder(2) )
If SX3->( DbSeek("JD1_TIPCUR") ) .and. Alltrim(SX3->X3_F3) <> "FC"
	Reclock("SX3", .F.)
	SX3->X3_F3 := "FC"
	SX3->X3_VALID := "ExistCpo('SX5','FC'+M->JD1_TIPCUR)"	
	SX3->( MsUnlock() )
EndIf 

If SX3->( DbSeek("JD1_CODINS") ) .and. Alltrim(SX3->X3_VALID) <> "EMPTY(M->JD1_CODINS) .OR. ExistCpo('JCL',M->JD1_CODINS)"
	Reclock("SX3", .F.)
	SX3->X3_VALID := "EMPTY(M->JD1_CODINS) .OR. ExistCpo('JCL',M->JD1_CODINS)"	
	SX3->( MsUnlock() )
EndIf 

SXB->( dbSetOrder(1))
IF SXB->( dbSeek("JCL00140101") ) .and.  !(Alltrim(SXB->XB_CONTEM)== "JCL->JCL_CODIGO")
	Reclock( "SXB", .F.)
	SXB->XB_CONTEM	:= "JCL->JCL_CODIGO"
	SXB->(MsUnlock()) 
EndIf
IF SXB->( dbSeek("JCL00140102") ) .and.  !(Alltrim(SXB->XB_CONTEM)== "JCL->JCL_NOME")	
	Reclock( "SXB", .F.)
	SXB->XB_CONTEM	:= "JCL->JCL_NOME"
	SXB->(MsUnlock())
EndIf
IF SXB->( dbSeek("JCL00140201") ) .and.  !(Alltrim(SXB->XB_CONTEM)== "JCL->JCL_CODIGO")			
		Reclock( "SXB", .F.)
		SXB->XB_CONTEM	:= "JCL->JCL_CODIGO"
		SXB->(MsUnlock())        
EndIf	
IF SXB->( dbSeek("JCL00140202") ) .and.  !(Alltrim(SXB->XB_CONTEM)== "JCL->JCL_NOME")			
		Reclock( "SXB", .F.)
		SXB->XB_CONTEM	:= "JCL->JCL_NOME"
		SXB->(MsUnlock())
EndIf
IF SXB->( dbSeek("JCL001501") ) .and.  !(Alltrim(SXB->XB_CONTEM)== "JCL->JCL_CODIGO")			
		Reclock( "SXB", .F.)
		SXB->XB_CONTEM	:= "JCL->JCL_CODIGO"
		SXB->(MsUnlock())
EndIf
IF SXB->( dbSeek("JCL001502") ) .and.  !(Alltrim(SXB->XB_CONTEM)== "JCL->JCL_NOME")			
		Reclock( "SXB", .F.)
		SXB->XB_CONTEM	:= "JCL->JCL_NOME"
		SXB->(MsUnlock())
EndIf


Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACGetProf ºAutor  ³Rafael Rodrigues    º Data ³ 28/Out/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o professor alocado para uma determinada aula ou    º±±
±±º          ³disciplina.                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACGetProf( cCodCur, cPerLet, cHabili, cTurma, cCodDis, cDiaSem, cHoraRef, dDataRef, nProfessor, cSubtur )
Local cQuery	:= ""
Local cTrb		:= CriaTrab(,.F.)
Local cRet		:= Space(TamSX3("JBL_MATPRF")[1])
Local cAlias	:= Alias()

Default cDiaSem		:= ""
Default cHoraRef	:= ""
Default dDataRef	:= ctod(space(8))
Default nProfessor	:= 1
Default cSubtur		:= ""

cQuery += "select JBL_MATPR"+if( nProfessor == 1, "F", Str(nProfessor,1) )+" MATPRF "
cQuery += "  from "+RetSQLName("JBL")
cQuery += " where JBL_FILIAL = '"+xFilial("JBL")+"' "
cQuery += "   and JBL_CODCUR = '"+cCodCur+"' "
cQuery += "   and JBL_PERLET = '"+cPerLet+"' "
cQuery += "   and JBL_HABILI = '"+cHabili+"' "
cQuery += "   and JBL_TURMA  = '"+cTurma+"' "
cQuery += "   and JBL_CODDIS = '"+cCodDis+"' "
if !Empty( cDiaSem )
	cQuery += "   and JBL_DIASEM = '"+cDiaSem+"' "
endif
if !Empty( cHoraRef )
	cQuery += "   and '"+cHoraRef+"' between JBL_HORA1 and JBL_HORA2 "
endif
if !Empty( dDataRef )
	cQuery += "   and '"+dtos(dDataRef)+"' between JBL_DATA1 and JBL_DATA2 "
endif      
If lSubTurma .and. !Empty(cSubtur)
	cQuery += "   and JBL_SUBTUR = '"+cSubtur+"' "
EndIf
cQuery += "   and D_E_L_E_T_ <> '*' "

dbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), cTrb, .F., .F. )
if (cTrb)->( !eof() )
	cRet := (cTrb)->MATPRF
endif

(cTrb)->( dbCloseArea() )

if !Empty(cAlias)
	dbSelectArea(cAlias)
endif

Return cRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACRepDPRepºAutor  ³Ivan e Rafael       º Data ³ 25/Nov/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se o aluno reprovou, de acordo com o campo         º±±
±±º          ³JAR_DEPREP do curso vigente.                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ACAA290, ACAA480, ACAA350                                   º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³18/10/2006³Fabiana Leal   ³Verifica se possui configuração na discipli ³±±
±±³          ³Pereira        ³na para reprovacao ou DP (Caso tenha essa   ³±±
±±³          ³               ³vai prevalecer em relacao a do curso vigente³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACRepDPRep( cNumRA, cCodCur, cPerLet, cHabili, cTurma )
Local cSitRep   := ""
Local aSitRep   := {}
Local lJasDepRep:= JAS->( FieldPos( "JAS_DEPREP" ) ) > 0
Local aDPREP    := {} 
Local lVerDisp  := .F.	//-- Verifica se eh na disciplina ou no periodo letivo que verificamos dp/reprova
Local nI        := 0
Local lAprovComp := .f.             
Local aDiscRp := {}
Local nCont
          
If lJasDepRep
	
	//-- Se tiver uma disciplina que esteja vazia NAO CONSIDERAR campo
	cQuery := "SELECT JAS.JAS_CODDIS, JAS.JAS_DEPREP "
	cQuery += "  FROM " + RetSQLName("JAS") + " JAS " 
	cQuery += "  WHERE JAS.JAS_CODCUR = '" + cCodCur + "' "
	cQuery += "  	AND JAS.D_E_L_E_T_ = ' ' "
	cQuery += "  	AND JAS.JAS_FILIAL = '" + xFilial("JAS") + "' "
	cQuery += "  	AND JAS.JAS_PERLET = '" + cPerLet + "' "
	cQuery += "  	AND NOT EXISTS( "
	cQuery += "  		SELECT * " 
	cQuery += "  		FROM " + RetSQLName("JAS") + " "
	cQuery += "  		WHERE JAS_CODCUR = '" + cCodCur + "' "
	cQuery += "  			AND D_E_L_E_T_ = ' ' "
	cQuery += "  			AND JAS_FILIAL = '" + xFilial("JAS") + "' "
	cQuery += "  			AND JAS_PERLET = '" + cPerLet + "' "
	cQuery += "  			AND JAS_DEPREP = '') "
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRYDPREP", .F., .F.)
    
    //-- Verifica a reprovacao por disciplina ou pelo periodo letivo      
	If QRYDPREP->( !eof() )
		lVerDisp  := .T.
	Else
		lVerDisp  := .F.
	EndIf 
	
	while QRYDPREP->( !eof() )

		//verifica se disciplina pertence a componente e se esta aprovado
		lAprovComp := ACVerDPComp(cNumRA, cCodCur, cPerLet, cHabili, QRYDPREP->JAS_CODDIS )                                      	

		If QRYDPREP->JAS_DEPREP == "2" .and. !lAprovComp //-- 1=Dependencia;2=Reprovacao e Não aprovado por componente
			aAdd( aDPREP, QRYDPREP->JAS_CODDIS )
			
			// adiciona as disciplinas aprovadas porem reprovada pelo componente
			aDiscRp := ACVerRPComp(cNumRA, cCodCur, cPerLet, cHabili, QRYDPREP->JAS_CODDIS )
			nCont := 1
			While nCont <= Len(aDiscRp)
				nElem := Ascan( aDPREP, aDiscRp[nCont][1] )
				If Empty( nElem )
					Aadd(aDPREP, aDiscRp[nCont][1])
				EndIf	
				nCont++
			EndDo
			
		EndIf
		QRYDPREP->( dbSkip() )
	endDo
	
	QRYDPREP->( dbCloseArea() )
	dbSelectArea( "JA2" )       

EndIf

If lVerDisp .OR. Posicione( "JAR", 1, xFilial("JAR")+cCodCur+cPerLet, "JAR_DEPREP" ) == "2" //-- 1=Dependencia;2=Reprovacao
	cQuery := "Select distinct JC7.JC7_SITUAC, JC7.JC7_DISCIP, JAY.JAY_STATUS "
	cQuery += "  from " + RetSQLName("JC7") + " JC7, " + RetSQLName("JAH") + " JAH, " + RetSQLName("JAY") + " JAY "
	cQuery += " where JC7.JC7_FILIAL = '" + xFilial("JC7") + "' "
	cQuery += "   and JAH.JAH_FILIAL = '" + xFilial("JAH") + "' "
	cQuery += "   and JAY.JAY_FILIAL = '" + xFilial("JAY") + "' "
	cQuery += "   and JC7.JC7_CODCUR =  JAH.JAH_CODIGO "
	cQuery += "   and JAH.JAH_CURSO  = JAY.JAY_CURSO    "
	cQuery += "   and JAH.JAH_VERSAO = JAY.JAY_VERSAO  "
	cQuery += "   and JC7.JC7_PERLET = JAY.JAY_PERLET  "	
	cQuery += "   and JC7.JC7_HABILI = JAY.JAY_HABILI  "	
	cQuery += "   and JC7.JC7_DISCIP = JAY.JAY_CODDIS  "
	cQuery += "   and JC7.JC7_NUMRA  = '" + cNumRA  + "' "
	cQuery += "   and JC7.JC7_CODCUR = '" + cCodCur + "' "
	cQuery += "   and JC7.JC7_PERLET = '" + cPerlet + "' "
	cQuery += "   and JC7.JC7_HABILI = '" + cHabili + "' "
	cQuery += "   and JC7.JC7_TURMA  = '" + cTurma  + "' "
	cQuery += "   and JC7.JC7_SITUAC in ('3', '4', '5' ) " //-- 1=Cursando;2=Aprovado;3=Reprov.Nota;4=Reprov.Falta;5=Reprov.Exame;6=Exame;7=Trancado;8=Dispensado;9=Cancelado;A=A Cursar
	cQuery += "   and JC7.JC7_DPBAIX <> '1' "
	cQuery += "   and JC7.JC7_SITDIS not in ('003', '011') "
	cQuery += "   and JC7.D_E_L_E_T_ = ' ' "
	cQuery += "   and JAH.D_E_L_E_T_ = ' ' " 
	cQuery += "   and JAY.D_E_L_E_T_ = ' ' "	
	cQuery += "Order by JC7.JC7_SITUAC, JC7.JC7_DISCIP"
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRYSIT", .F., .F.)
	      
	//-- Armazenar disciplinas e situacao
	while QRYSIT->( !eof() )
		//verifica se disciplina pertence a componente e se esta aprovado
		lAprovComp := ACVerDPComp(cNumRA, cCodCur, cPerLet, cHabili, QRYSIT->JC7_DISCIP )                                      	

        If !lAprovComp .and. QRYSIT->JAY_STATUS == "1"
			aAdd( aSitRep, {QRYSIT->JC7_DISCIP , QRYSIT->JC7_SITUAC} )
			// adiciona as disciplinas aprovadas porem reprovada pelo componente
			aDiscRp := ACVerRPComp(cNumRA, cCodCur, cPerLet, cHabili, QRYSIT->JC7_DISCIP )
			nCont := 1
			While nCont <= Len(aDiscRp)
				nElem := Ascan( aSitRep, aDiscRp[nCont][1] )
				If Empty( nElem )
					Aadd( aSitRep, { aDiscRp[nCont][1],aDiscRp[nCont][6] } )
				EndIf	
				nCont++
			EndDo



		EndIf
		QRYSIT->( dbSkip() )
	end
	QRYSIT->( dbCloseArea() )
	dbSelectArea( "JA2" )
	If !lVerDisp //-- Se nao verifiquei por disciplina
		//-- 1=Cursando;2=Aprovado;3=Reprov.Nota;4=Reprov.Falta;5=Reprov.Exame;6=Exame;7=Trancado;8=Dispensado;9=Cancelado;A=A Cursar	
		if aScan( aSitRep,{|aSitRep| aSitRep[2] == "4" } ) > 0     //-- 4=Reprov.Falta
			cSitRep := "4"
		elseif aScan( aSitRep,{|aSitRep| aSitRep[2] == "3"} ) > 0 //-- 3=Reprov.Nota
			cSitRep := "3"
		elseif aScan( aSitRep,{|aSitRep| aSitRep[2] == "5"} ) > 0 //-- 5=Reprov.Exame
			cSitRep := "5"
		endif
	Else //-- Reprovacao/DP depende da configuracao da disciplina
	
		nI := aScan( aSitRep,{|aSitRep| aSitRep[2] == "4"} ) //-- 4=Reprov.Falta    
		If nI > 0
			While nI <= Len(aSitRep) .AND. aSitRep[nI][2] == "4" .AND. cSitRep == ""
			    //-- Verificar se para alguma disciplina com situacao 4 temos configurado reprovacao              
				If aScan( aDPREP, aSitRep[nI][1] ) > 0
				    cSitRep := "4"
			    EndIf
				nI := nI + 1
			EndDo
	    EndIf
	    
	    nI := aScan( aSitRep,{|aSitRep| aSitRep[2] == "3"} ) //-- 3=Reprov.Nota    
		If nI > 0
			While nI <= Len(aSitRep) .AND. aSitRep[nI][2] == "3" .AND. cSitRep == ""
			    //-- Verificar se para alguma disciplina com situacao 4 temos configurado reprovacao              
				If aScan( aDPREP, aSitRep[nI][1] ) > 0
				    cSitRep := "3"
			    EndIf
				nI := nI + 1
			EndDo
	    EndIf
	
	    nI := aScan( aSitRep,{|aSitRep| aSitRep[2] == "5"} ) //-- 5=Reprov.Exame    
		If nI > 0
			While nI <= Len(aSitRep) .AND. aSitRep[nI][2] == "5" .AND. cSitRep == ""
			    //-- Verificar se para alguma disciplina com situacao 4 temos configurado reprovacao              
				If aScan( aDPREP, aSitRep[nI][1] ) > 0
				    cSitRep := "5"
			    EndIf
				nI := nI + 1
			EndDo
	    EndIf
	
	endif

EndIf

Return cSitRep


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACEncerra ºAutor  ³Fernando Salvatori  º Data ³  01/17/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Chama rotina para encerrar notas.                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico.                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACEncerra(cNumRA, cCodCur, cCodDis)
Local cQuery := ""
Local nCont1 := 0
Local nCont2 := 0
Local lWeb   := IsBlind()

Default cCodCur := ""
Default cCodDis := ""

cQuery := "Select Distinct JBE_CODCUR, JBE_PERLET, JBE_HABILI, JBE_TURMA, JC7_DISCIP, JBQ_CODAVA, JAS_TIPNOT, '2' as OUTRAT, JC7_NUMRA, JC7_CODPRF "
cQuery += "  From "
cQuery += RetSQLName("JAR") + " JAR, "
cQuery += RetSQLName("JAS") + " JAS, "
cQuery += RetSQLName("JBQ") + " JBQ, "
cQuery += RetSQLName("JC7") + " JC7, "
cQuery += RetSQLName("JH2") + " JH2, "
cQuery += RetSQLName("JBE") + " JBE "
cQuery += " Where JAR_FILIAL = '"+xFilial("JAR")+"' "
cQuery += "   and JAS_FILIAL = '"+xFilial("JAS")+"' "
cQuery += "   and JBQ_FILIAL = '"+xFilial("JBQ")+"' "
cQuery += "   and JC7_FILIAL = '"+xFilial("JC7")+"' "
cQuery += "   and JBE_FILIAL = '"+xFilial("JBE")+"' "
cQuery += "   and JH2_FILIAL = '"+xFilial("JH2")+"' "
cQuery += "   and JBQ_DTAPON < '"+dtos(dDatabase)+"' "
cQuery += "   and JC7_OUTCUR = '"+space(TamSX3("JC7_OUTCUR")[1])+"' "
cQuery += "   and JC7_NUMPRO = '"+space(TamSX3("JC7_NUMPRO")[1])+"' "

cQuery += "   and JH2_CODCUR = JBE_CODCUR "
cQuery += "   and JH2_CODCUR = JC7_CODCUR "
cQuery += "   and JH2_CODCUR = JAR_CODCUR "
cQuery += "   and JAR_CODCUR = JBE_CODCUR "
cQuery += "   and JAR_CODCUR = JC7_CODCUR "
cQuery += "   and JAR_CODCUR = JBQ_CODCUR "
cQuery += "   and JC7_CODCUR = JBQ_CODCUR "
cQuery += "   and JC7_CODCUR = JBE_CODCUR "
cQuery += "   and JC7_CODCUR = JAS_CODCUR "

cQuery += "   and JAR_PERLET = JC7_PERLET "
cQuery += "   and JAR_PERLET = JBQ_PERLET "
cQuery += "   and JC7_PERLET = JBQ_PERLET "
cQuery += "   and JC7_PERLET = JAS_PERLET "
cQuery += "   and JC7_PERLET = JBE_PERLET "

cQuery += "   and JAR_HABILI = JC7_HABILI "
cQuery += "   and JAR_HABILI = JBQ_HABILI "
cQuery += "   and JC7_HABILI = JBQ_HABILI "
cQuery += "   and JC7_HABILI = JAS_HABILI "
cQuery += "   and JC7_HABILI = JBE_HABILI "

cQuery += "   and JC7_DISCIP = JAS_CODDIS "
cQuery += "   and JC7_NUMRA  = JBE_NUMRA  "

cQuery += "   and JBE_NUMRA  = '"+cNumRA+"' "

If !Empty(cCodCur)
	cQuery += "   and JBE_CODCUR  = '"+cCodCur+"' "
EndIf

If !Empty(cCodDis)
	cQuery += "   and JC7_DISCIP  = '"+cCodDis+"' "
EndIf



cQuery += "   and JC7_TURMA  = JBE_TURMA "
cQuery += "   and JBE_ATIVO  in ('1','2') "
cQuery += "   and JBE_SITUAC = '2' "
cQuery += "   and ( ( JBQ_TIPO =  '4' and JAS_TIPNOT =  '1' ) "
cQuery += "      or ( JBQ_TIPO <> '4' and JAS_TIPNOT <> '1' ) ) "
cQuery += "   and ( JC7_SITUAC in ('1','6') "
cQuery += "      or JC7_NUMRA not in ( Select JBS_NUMRA "
cQuery += "                            From "
cQuery +=                                   RetSQLName("JBS") + " JBS "
cQuery += "                           where JBS_FILIAL = '"+xFilial("JBS")+"' "
cQuery += "                             and JBS_NUMRA  = JC7_NUMRA "
cQuery += "                             and JBS_CODCUR = JC7_CODCUR "
cQuery += "                             and JBS_PERLET = JC7_PERLET "
cQuery += "                             and JBS_TURMA  = JC7_TURMA "
cQuery += "                             and JBS_CODDIS = JC7_DISCIP "
cQuery += "                             and JBS_CODAVA = JBQ_CODAVA "
cQuery += "                             and D_E_L_E_T_ <> '*' ) ) "
cQuery += "   and JAR.D_E_L_E_T_ <> '*' "
cQuery += "   and JAS.D_E_L_E_T_ <> '*' "
cQuery += "   and JBQ.D_E_L_E_T_ <> '*' "
cQuery += "   and JC7.D_E_L_E_T_ <> '*' "
cQuery += "   and JBE.D_E_L_E_T_ <> '*' "
cQuery += "   and JH2.D_E_L_E_T_ <> '*' "

cQuery += " Union "

cQuery += "Select Distinct JBE_CODCUR, JBE_PERLET, JBE_HABILI, JBE_TURMA, JC7_DISCIP, JBQ_CODAVA, JAS_TIPNOT, '1' as OUTRAT, JC7_NUMRA, JC7_CODPRF "
cQuery += "  From "
cQuery += RetSQLName("JAR") + " JAR, "
cQuery += RetSQLName("JAS") + " JAS, "
cQuery += RetSQLName("JBQ") + " JBQ, "
cQuery += RetSQLName("JC7") + " JC7, "
cQuery += RetSQLName("JH2") + " JH2, "
cQuery += RetSQLName("JBE") + " JBE "
cQuery += " Where JAR_FILIAL = '"+xFilial("JAR")+"' "
cQuery += "   and JAS_FILIAL = '"+xFilial("JAS")+"' "
cQuery += "   and JBQ_FILIAL = '"+xFilial("JBQ")+"' "
cQuery += "   and JC7_FILIAL = '"+xFilial("JC7")+"' "
cQuery += "   and JBE_FILIAL = '"+xFilial("JBE")+"' "
cQuery += "   and JH2_FILIAL = '"+xFilial("JH2")+"' "
cQuery += "   and JBQ_DTAPON < '"+dtos(dDatabase)+"' "
cQuery += "   and JC7_NUMPRO = '"+space(TamSX3("JC7_NUMPRO")[1])+"' "
cQuery += "   and JH2_CODCUR = JC7_OUTCUR "
cQuery += "   and JAR_CODCUR = JC7_OUTCUR "
cQuery += "   and JAR_CODCUR = JBQ_CODCUR "
cQuery += "   and JC7_OUTCUR = JBQ_CODCUR "
cQuery += "   and JAR_PERLET = JC7_OUTPER "
cQuery += "   and JAR_PERLET = JBQ_PERLET "
cQuery += "   and JC7_OUTPER = JBQ_PERLET "
cQuery += "   and JC7_OUTCUR = JAS_CODCUR "
cQuery += "   and JC7_OUTPER = JAS_PERLET "
cQuery += "   and JC7_DISCIP = JAS_CODDIS "
cQuery += "   and JC7_NUMRA  = JBE_NUMRA "

cQuery += "   and JAR_HABILI = JC7_HABILI "
cQuery += "   and JAR_HABILI = JBQ_HABILI "
cQuery += "   and JC7_HABILI = JBQ_HABILI "
cQuery += "   and JC7_HABILI = JAS_HABILI "
cQuery += "   and JC7_HABILI = JBE_HABILI "


cQuery += "   and JBE_NUMRA  = '"+cNumRA+"' "

If !Empty(cCodCur)
	cQuery += "   and JBE_CODCUR  = '"+cCodCur+"' "
EndIf

If !Empty(cCodDis)
	cQuery += "   and JC7_DISCIP  = '"+cCodDis+"' "
EndIf

cQuery += "   and JC7_CODCUR = JBE_CODCUR "
cQuery += "   and JC7_PERLET = JBE_PERLET "
cQuery += "   and JC7_TURMA  = JBE_TURMA "
cQuery += "   and JBE_ATIVO  in ('1','2') "
cQuery += "   and JBE_SITUAC = '2' "
cQuery += "   and ( ( JBQ_TIPO =  '4' and JAS_TIPNOT =  '1' )
cQuery += "      or ( JBQ_TIPO <> '4' and JAS_TIPNOT <> '1' ) )
cQuery += "   and ( JC7_SITUAC in ('1','6') "
cQuery += "      or JC7_NUMRA not in ( Select JBS_NUMRA "
cQuery += "                            From "
cQuery +=                                   RetSQLName("JBS") + " JBS "
cQuery += "                           where JBS_FILIAL = '"+xFilial("JBS")+"' "
cQuery += "                             and JBS_NUMRA  = JC7_NUMRA "
cQuery += "                             and JBS_CODCUR = JC7_OUTCUR "
cQuery += "                             and JBS_PERLET = JC7_OUTPER "
cQuery += "                             and JBS_TURMA  = JC7_OUTTUR "
cQuery += "                             and JBS_CODDIS = JC7_DISCIP "
cQuery += "                             and JBS_CODAVA = JBQ_CODAVA "
cQuery += "                             and D_E_L_E_T_ <> '*' ) ) "
cQuery += "   and JAR.D_E_L_E_T_ <> '*' "
cQuery += "   and JAS.D_E_L_E_T_ <> '*' "
cQuery += "   and JBQ.D_E_L_E_T_ <> '*' "
cQuery += "   and JC7.D_E_L_E_T_ <> '*' "
cQuery += "   and JBE.D_E_L_E_T_ <> '*' "
cQuery += "   and JH2.D_E_L_E_T_ <> '*' "

cQuery += " order by JBE_CODCUR, JBE_PERLET, JBE_TURMA, JC7_DISCIP, OUTRAT, JC7_NUMRA, JC7_CODPRF "

cQuery := ChangeQuery( cQuery )

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery),"QRY820", .F., .F. )

QRY820->( dbGoTop() )

If !lWeb
	QRY820->( dbEval( {|| nCount1++ } ) )
	QRY820->( dbGoTop() )
	ProcRegua( nCont1 )
EndIf

while QRY820->( !eof() )
	If !lWeb
		IncProc( STR0010+Alltrim(Str(nCont2++))+"/"+Alltrim(Str(nCont1)) )
	EndIf
	
	JBQ->( dbSetOrder(3) )
	if JBQ->( dbSeek( xFilial("JBQ")+QRY820->( JBE_CODCUR+JBE_PERLET+JBQ_CODAVA ) ) )
		if JBQ->JBQ_TIPO # "2"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se a disciplina for por Nota Unica, processa apenas as avaliacoes por nota unica ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if QRY820->JAS_TIPNOT == "1" .and. JBQ->JBQ_TIPO == "4"
				A820GerApo( QRY820->JAS_TIPNOT,QRY820->JC7_NUMRA,QRY820->JBE_CODCUR,QRY820->JBE_PERLET,QRY820->JBE_HABILI,QRY820->JBE_TURMA,QRY820->JC7_DISCIP,QRY820->JC7_CODPRF,QRY820->OUTRAT )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se a disciplina for por avaliacao, processa as avaliacoes do tipo regular ou integrada |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			elseif QRY820->JAS_TIPNOT $ "23" .and. JBQ->JBQ_TIPO $ "13"
				A820GerApo( QRY820->JAS_TIPNOT,QRY820->JC7_NUMRA,QRY820->JBE_CODCUR,QRY820->JBE_PERLET,QRY820->JBE_HABILI,QRY820->JBE_TURMA,QRY820->JC7_DISCIP,QRY820->JC7_CODPRF,QRY820->OUTRAT )
			endif
		endif
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processa para alunos em exame ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nao processa disciplinas de nota unica ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if QRY820->JAS_TIPNOT # "1"
		JBQ->( dbSetOrder(1) )
		JBQ->( dbSeek( xFilial("JBQ")+QRY820->( JBE_CODCUR+JBE_PERLET ) ) )
		while JBQ->( !eof() .and. JBQ_FILIAL+JBQ_CODCUR+JBQ_PERLET == xFilial("JBQ")+QRY820->( JBE_CODCUR+JBE_PERLET ) )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Soh processa avaliacoes de exame. |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if JBQ->JBQ_TIPO == "2"
				A820GerApo( QRY820->JAS_TIPNOT,QRY820->JC7_NUMRA,QRY820->JBE_CODCUR,QRY820->JBE_PERLET,QRY820->JBE_HABILI,QRY820->JBE_TURMA,QRY820->JC7_DISCIP,QRY820->JC7_CODPRF,QRY820->OUTRAT )
			endif
			JBQ->( dbSkip() )
		end
	endif
	QRY820->( dbSkip() )
end

QRY820->( dbCloseArea() )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACPerAtualºAutor  ³Rafael Rodrigues    º Data ³ 19/Mai/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica qual o periodo letivo atual do aluno em determinadoº±±
±±º          ³curso vigente.                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function ACPerAtual( cNumRA, cCodCur )
Local cRet
Local cQuery
Local cTrb                    := CriaTrab(,.F.)
Local cAlias      := Alias()

cQuery := "select Max( JBE_PERLET ) as JBE_PERLET "
cQuery += "  from "+RetSQLName("JBE")+" JBE "
cQuery += " where JBE_FILIAL = '"+xFilial("JBE")+"' "
cQuery += "   and JBE_NUMRA  = '"+cNumRA+"' "
cQuery += "   and JBE_CODCUR = '"+cCodCur+"' "
cQuery += "   and D_E_L_E_T_ <> '*' "

cQuery := ChangeQuery( cQuery )

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cTrb, .F., .F. )

cRet := (cTrb)->JBE_PERLET

(cTrb)->( dbCloseArea() )

if !Empty( cAlias )
	dbSelectArea( cAlias )
endif

Return cRet




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ACCoefRend³ Autor ³ Cristiane Moreto      ³ Data ³ 10/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcula o Coeficiente de Rendimento do Aluno por periodo   ³±±
±±³          ³ letivo e geral por curso                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpN1 : Coeficiente de Rendimento                          ³±±
±±³          ³ Formula: A  = Nota da Disciplina x Credito da Disciplina   ³±±
±±³          ³          CF = Somatoria de A / Somatoria dos Creditos das  ³±±
±±³          ³          disciplinas                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1    : Numero do RA do Aluno   (Obrigatorio)           ³±±
±±³          ³ ExpC2    : Codigo do Curso Vigente (Obrigatorio)           ³±±
±±³          ³ ExpC3    : Periodo Letivo Inicial  (Opcional)              ³±±
±±³          ³ ExpC4    : Periodo Letivo Final    (Opcional)              ³±±
±±³          ³ ExpL1    : Indica se a funcao calculara (.T.) ou nao (.F.) ³±±
±±³          ³            o coeficiente de rendimento acumulado. O calcu- ³±±
±±³          ³            lo tomara como referencia o intervalo dos perio ³±±
±±³          ³            dos letivos informados nos parametros ExpC3 e   ³±±
±±³          ³            Expc4, que sao opcionais. Caso ExpL1 nao seja   ³±±
±±³          ³            informado, sera adotado como padrao o valor .F. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function acCoefRend(cNumRA,cCurVig,cPerIni,cPerFim,lAcum)
Local cQuery   := ""
Local aCoefs   := {}
Local nCoefAcu := 0
Local nTotMed  := 0
Local nTotCre  := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se os Periodos Incial e Final nao forem preenchidos, considera todos os periodos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cPerIni := If(Empty(cPerIni),"  ",Padr(cPerIni,TamSx3("JBE_PERLET")[1]))
cPerFim := If(Empty(cPerFim),"ZZ",Padr(cPerFim,TamSx3("JBE_PERLET")[1]))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se o Parametro que indica que e para calcular o coeficiente acumulado ou nao, nao³
//³ for preenchido, assume .F.                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(lAcum)
	lAcum := .F.
Endif

cQuery += "SELECT JBE.JBE_NUMRA NUMRA, JBE.JBE_CODCUR CURSO, JBE.JBE_PERLET PERIODO,"
cQuery += " SUM(JC7.JC7_MEDFIM * JAS.JAS_CREDIT)MEDCRED, SUM(JAS.JAS_CREDIT) CREDITOS,"
cQuery += " SUM(JC7.JC7_MEDFIM * JAS.JAS_CREDIT)/SUM(JAS.JAS_CREDIT) COEF"
cQuery += " FROM " + RetSqlName("JBE") + " JBE,"
cQuery += RetSqlName("JC7") + " JC7,"
cQuery += RetSqlName("JAS") + " JAS"
cQuery += " WHERE JBE.JBE_NUMRA = '" + cNumRA + "'"
cQuery += " AND JBE.JBE_CODCUR = '" + cCurVig + "'"
cQuery += " AND JBE.JBE_PERLET BETWEEN '" + cPerIni + "' AND '" + cPerFim + "'"
cQuery += " AND JBE.JBE_CODCUR = JC7.JC7_CODCUR"
cQuery += " AND JBE.JBE_PERLET = JC7.JC7_PERLET"
cQuery += " AND JBE.JBE_HABILI = JC7.JC7_HABILI"
cQuery += " AND JBE.JBE_TURMA = JC7.JC7_TURMA"
cQuery += " AND JBE.JBE_NUMRA = JC7.JC7_NUMRA"
cQuery += " AND JC7.JC7_SITDIS IN('001','002','006','010')"
cQuery += " AND JC7.JC7_SITUAC IN('2','3','4','5')"
cQuery += " AND JC7.JC7_CODCUR = JAS.JAS_CODCUR"
cQuery += " AND JC7.JC7_PERLET = JAS.JAS_PERLET "
cQuery += " AND JC7.JC7_DISCIP = JAS.JAS_CODDIS "
cQuery += " AND JBE.D_E_L_E_T_ = ' '"
cQuery += " AND JC7.D_E_L_E_T_ = ' '"
cQuery += " AND JAS.D_E_L_E_T_ = ' '"
cQuery += " GROUP BY JBE.JBE_NUMRA, JBE.JBE_CODCUR, JBE.JBE_PERLET"
dbUseArea( .T., "TOPCONN", TCGENQRY( , ,cQuery ), "TRB001", .F., .T. )
TCSetField( "TRB001", "COEF", "N", 5, 2 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava array aCoefs, de retorno dessa funcao                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("TRB001")
While !Eof()
	AAdd( aCoefs,{TRB001->PERIODO,TRB001->COEF} )
	nTotMed += TRB001->MEDCRED
	nTotCre += TRB001->CREDITOS
	DbSkip()
EndDo
If lAcum  // Calcula Coeficiente Acumulado
	nCoefAcu := nTotMed/nTotCre
	AAdd( aCoefs,{"ZZ",nCoefAcu})
Endif

TRB001->(DbCloseArea())

Return aCoefs




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACSequenceºAutor  ³Denis Dias          º Data ³ 01/Jun/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera sequencia de codigo para formacao de chave unica nas taº±±
±±º          ³belas JBE E JC7.(Problemas de duplicidade - Inclusao ciclica)±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³cNumra   - RA                                               º±±
±±º          ³cCodCur  - Curso                                            º±±
±±º          ³cPerlet  - Perlet                                           º±±
±±º          ³cTurma   - Turma                                            º±±
±±º          ³cHabili  - Habili                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³aRet     - Sequencia de codigo apos filtro executado        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACSequence(cNumra, cCodCur, cPerlet, cTurma, cHabili, lProximo)
Local cRet		:= ""
Local aAreaJBE	:= JBE->( GetArea() )

Default lProximo := .T.

if JBE->( FieldPos("JBE_SEQ") ) > 0   

	// Rafael 05/10/2006
	// A query foi retirada pois em quase todos os casos de inclusao na JC7, o registro da JBE também foi incluido
	// na mesma transacao, mas ainda nao foi commitado na base. Dessa forma, a query faz leitura suja e nao enxerga
	// este registro da JBE, e por isso retorna um valor incorreto (o anterior ao que deveria)

	JBE->( dbSetOrder(1) )
	JBE->( dbSeek( xFilial("JBE")+cNumRA+cCodCur+cPerLet+cHabili+cTurma ) )
	while JBE->( !eof() .and. JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA == xFilial("JBE")+cNumRA+cCodCur+cPerLet+cHabili+cTurma )
		if JBE->JBE_SEQ > cRet
			cRet := JBE->JBE_SEQ
		endif
		JBE->( dbSkip() )
	end
	
	if Empty( cRet )
		cRet := "001"
	elseif lProximo
		cRet := Soma1( cRet )
	endif

	JBE->( RestArea(aAreaJBE) )

endif

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACSeqJC7 ºAutor  ³ Alberto Deviciente º Data ³ 11/Abr/2008 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Busca o ultimo SEQ na JC7 de acordo com os parametros       º±±
±±º          ³passados                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³cNumra   - RA                                               º±±
±±º          ³cCodCur  - Curso                                            º±±
±±º          ³cPerlet  - Perlet                                           º±±
±±º          ³cTurma   - Turma                                            º±±
±±º          ³cHabili  - Habili                                           º±±
±±º          ³cDiscip  - Disciplina                                       º±±
±±º          ³lOutCur  - Aluno de Outro Curso (.T.=Sim ; .F.=Nao)         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³cRet     - Sequencia de codigo apos filtro executado        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACSeqJC7(cNumra, cCodCur, cPerlet, cTurma, cHabili, cDiscip, lOutCur)
Local cRet		:= ""
Local aAreaJC7

if JC7->( FieldPos("JC7_SEQ") ) > 0   
	
	aAreaJC7	:= JC7->( GetArea() )
	if empty(cDiscip)
		cDiscip := ""
	endif
	
	if lOutCur //OUT CUR
		JC7->( dbSetOrder(8) ) //JC7_FILIAL+JC7_NUMRA+JC7_OUTCUR+JC7_OUTPER+JC7_OUTHAB+JC7_OUTTUR+JC7_DISCIP
	else
		JC7->( dbSetOrder(1) ) //JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP+...
	endif
	
	if JC7->( dbSeek( xFilial("JC7")+cNumRA+cCodCur+cPerLet+cHabili+cTurma+cDiscip ) )
		cRet := JC7->JC7_SEQ
	endif
	while JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP == xFilial("JC7")+cNumRA+cCodCur+cPerLet+cHabili+cTurma+cDiscip )
		If Val(JC7->JC7_SEQ) > Val(cRet)
			cRet := JC7->JC7_SEQ
		Endif
		JC7->( dbSkip() )
	end
	
	JC7->( RestArea(aAreaJC7) )

endif

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACIncPdr  ºAutor  ³Denis Dias          º Data ³ 02/Jun/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Insere valor padrao 001 nas tabelas JBE e JC7 para evitar   º±±
±±º          ³redundancia ciclica durante a inclusao de informacoes       º±±
±±º          ³(JBE_SEQ E JC7_SEQ).                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
//AjustaSX() - RETIRAR ESTA FUNCAO DO FONTE PARA A VERSAO 9
Function ACIncPdr()

Local cArqTrbT   := CriaTrab(,.F.) // Cria Arquivo de trabalho Temporario
Local cQuery     := ""
Local aAux       := {}
Local i          := 0
Local cRA        := ""
Local cCurso     := ""
Local cPerlet    := ""
Local cHabili    := ""
Local cTurma     := ""
Local aAlias     := {"JBE","JC7"} // Tabelas utilizadas - redundancia ciclica
Local j          := 0
Local cAlias     := ""
Local cUniqJBE   := ""
Local cUniqJC7   := ""

// Verifica e atualiza se necessario os indices JBE_UNQ e JC7_UNQ
SX2->( DbSetorder(1) )
if SX2->( dbSeek("JBE") ) .AND. SX2->X2_UNICO <> 'JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA+JBE_SEQ'
	Reclock("SX2",.F.)
	SX2->X2_UNICO := 'JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA+JBE_SEQ'
	SX2->( MSUnlock() )
	cUniqJBE := Alltrim(SX2->X2_UNICO)
endif

// Recriando o indice JC7_UNQ na SX2
if SX2->( dbSeek("JC7") ) .AND. SX2->X2_UNICO <> 'JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP+JC7_CODLOC+JC7_CODPRE+JC7_ANDAR+JC7_CODSAL+JC7_DIASEM+JC7_HORA1+JC7_SEQ'
	Reclock("SX2",.F.)
	SX2->X2_UNICO := 'JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP+JC7_CODLOC+JC7_CODPRE+JC7_ANDAR+JC7_CODSAL+JC7_DIASEM+JC7_HORA1+JC7_SEQ'
	SX2->( MSUnlock() )
	cUniqJC7 := Alltrim(SX2->X2_UNICO)
endif

dbSelectArea( "SIX" )
SIX->( dbSetOrder(1) )            
if ! SIX->( dbSeek( "JAM"+"5" ) )
	RecLock("SIX", .T. )	

	SIX->INDICE 	 := "JAM"
	SIX->ORDEM 		 := "5"  
	SIX->CHAVE		 := "JAM_FILIAL+JAM_CODGAB+JAM_TIPO"
	SIX->DESCRICAO	 := "Cod.Gabarito + Tipo Questao"
	SIX->DESCSPA	 := "Cod.Gabarito + Tipo Questao"
	SIX->DESCENG	 := "Cod.Gabarito + Tipo Questao"
	SIX->PROPRI		 :=	"S"
	SIX->F3			 :=	""
	SIX->NICKNAME	 :=	""
	SIX->SHOWPESQ	 :=	"S"	
	SIX->( msUnlock() )
		
endif


#IFDEF TOP
	for j := 1 to len( aAlias )
		cAlias := Alltrim(aAlias[j])
		
		cQuery := " SELECT "+cAlias+"."+cAlias+"_SEQ SEQ,"
		cQuery += " "+cAlias+"."+cAlias+"_NUMRA  NUMRA,"
		cQuery += " "+cAlias+"."+cAlias+"_CODCUR CODCUR,"
		cQuery += " "+cAlias+"."+cAlias+"_PERLET PERLET,"
		cQuery += " "+cAlias+"."+cAlias+"_TURMA  TURMA,"
		cQuery += " "+cAlias+"."+cAlias+"_HABILI HABILI"
		cQuery += " FROM "+RetSqlName(cAlias)+" "+cAlias+" "
		cQuery += " WHERE  "+cAlias+"."+cAlias+"_FILIAL='"+xFilial(cAlias)+"' "
		cQuery += " AND  "+cAlias+".D_E_L_E_T_<>'*' "
		cQuery += " AND  ("+cAlias+"."+cAlias+"_SEQ = '' OR "+cAlias+"."+cAlias+"_SEQ IS NULL) "
		
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrbT, .F., .F. )
		
		while (cArqTrbT)->(!Eof())              // Monta o Arquivo de Trabalho com Sequencias Nulas
			aAdd( aAux, {(cArqTrbT)->SEQ    ,; 	//01  Sequencia
			(cArqTrbT)->NUMRA  ,;				//02  RA
			(cArqTrbT)->CODCUR ,;				//03  Curso
			(cArqTrbT)->PERLET ,;				//04  Periodo
			(cArqTrbT)->TURMA  ,;				//05  Turma
			(cArqTrbT)->HABILI } )	            //06  Habilitacao
			(cArqTrbT)->( dbSkip() )
		end
		
		dbSelectArea(cAlias)
		dbSetOrder(1)
		
		if len( aAux ) # 0
			for i := 1 to len( aAux )
				cRA     := PADR(aAux[i][2],TamSX3( "JC7_NUMRA"  )[1])
				cCurso  := PADR(aAux[i][3],TamSX3( "JC7_CODCUR" )[1])
				cPerlet := PADR(aAux[i][4],TamSX3( "JC7_PERLET" )[1])
				cHabili := PADR(aAux[i][6],TamSX3( "JC7_HABILI" )[1])
				cTurma  := PADR(aAux[i][5],TamSX3( "JC7_TURMA"  )[1])
				
				if (cAlias)->(dbSeek(xFilial(cAlias) + cRA + cCurso + cPerlet + cHabili + cTurma ))
					if cAlias == "JBE"
						// Atualiza campo JBE_SEQ quando o mesmo encontrar-se em branco ou nulo
						cQuery := " UPDATE "
						cQuery += " "+ RetSqlName("JBE") +" "
						cQuery += " SET   JBE_SEQ = '001' "
						cQuery += " WHERE JBE_FILIAL = '  ' "
						cQuery += " AND   D_E_L_E_T_ <>'*' "
						cQuery += " AND   JBE_NUMRA  = '"+cRA+"' "
						cQuery += " AND   JBE_CODCUR = '"+cCurso+"' "
						cQuery += " AND   JBE_PERLET = '"+cPerlet+"' "
						cQuery += " AND   JBE_TURMA  = '"+cTurma+"' "
						cQuery += " AND   JBE_HABILI = '"+cHabili+"' "
						cQuery += " AND   JBE_ANOLET = '"+Alltrim(Str(Year(dDatabase)))+"' "
						
						TcSqlExec( cQuery )
						
					else
						// Atualiza campo JC7_SEQ quando o mesmo encontrar-se em branco ou nulo
						cQuery := " UPDATE "
						cQuery += " "+ RetSqlName("JC7") +" "
						cQuery += " SET   JC7_SEQ = '001' "
						cQuery += " WHERE JC7_FILIAL = '  ' "
						cQuery += " AND   D_E_L_E_T_ <>'*' "
						cQuery += " AND   JC7_NUMRA  = '"+cRA+"' "
						cQuery += " AND   JC7_CODCUR = '"+cCurso+"' "
						cQuery += " AND   JC7_PERLET = '"+cPerlet+"' "
						cQuery += " AND   JC7_TURMA  = '"+cTurma+"' "
						cQuery += " AND   JC7_HABILI = '"+cHabili+"' "
						
						TcSqlExec( cQuery )
						
					endif
				endif
				
			next i
		endif
		(cAlias)->( dbCloseArea() )
		(cArqTrbT)->(dbCloseArea())
		
	next j
	
	// Verifica e atualiza se necessario os indices JBE_UNQ e JC7_UNQ
	if Select( "JBE" ) > 0
		JBE->( dbCloseArea() )
	endif
	
	if Select( "JC7" ) > 0
		JC7->( dbCloseArea() )
	endif
	
	// APAGA E RECRIA INDICE NO DATABASE COM NOVO CAMPO
	cQuery := "DROP INDEX "+RetSqlName("JBE")+"."+RetSQLName("JBE")+"_UNQ "
	TcSqlExec( cQuery )
	cUniqJBE := StrTran(cUniqJBE,"+",",")
	cQuery := "CREATE UNIQUE INDEX "+RetSQLName("JBE")+"_UNQ ON "+RetSQLName("JBE")+" ("+cUniqJBE+")" // Recria - indice
	TcSqlExec( cQuery )
	
	// APAGA E RECRIA INDICE NO DATABASE COM NOVO CAMPO
	cQuery := "DROP INDEX "+RetSqlName("JC7")+"."+RetSQLName("JC7")+"_UNQ "
	TcSqlExec( cQuery )
	cUniqJC7 := StrTran(cUniqJC7,"+",",")
	cQuery := "CREATE UNIQUE INDEX "+RetSQLName("JC7")+"_UNQ ON "+RetSQLName("JC7")+" ("+cUniqJC7+")" // Recria - indice
	TcSqlExec( cQuery )
	
#ENDIF	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACCoReq   ºAutor  ³Denis e Rafael      º Data ³  06/21/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica os co-requisitos de uma disciplina                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACCoReq( cCodDis )
Local i := 0
Local aCoReq := {}
Local aAreaJAE	:= JAE->( GetArea() )

ACVeCoReq( cCodDis, aCoReq )
while i < len( aCoReq )
	ACVeCoReq( aCoReq[++i], aCoReq )
end

JAE->( RestArea( aAreaJAE ) )
Return aCoReq


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACVeCoReq ºAutor  ³Denis e Rafa        ³  06/21/05          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica arvore de co-requisitos existentes                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACVeCoReq( cCodDis, aCoReq )

JAE->( dbSetOrder(1) )
JAE->( dbSeek( xFilial("JAE")+cCodDis ) )
if JAE->( !Empty( JAE_COREQ ) .and. JAE_COREQ <> JAE_CODIGO )
	if aScan( aCoReq, JAE->JAE_COREQ ) == 0
		aAdd( aCoReq, JAE->JAE_COREQ )
	endif
endif

JAE->( dbSetOrder(4) )
JAE->( dbSeek( xFilial("JAE")+cCodDis ) )
while JAE->( !Eof() .and. JAE_COREQ == cCodDis .and. JAE_COREQ <> JAE_CODIGO )
	if aScan( aCoReq, JAE->JAE_CODIGO ) == 0
		aAdd( aCoReq, JAE->JAE_CODIGO )
	endif
	JAE->( dbSkip() )
end

Return aCoReq


/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACAjConcei³ Autora³ Solange Zanardi       ³ Data ³ 18/09/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta funcao deve ser chamada do menu para recalcular a med. ³±±
±±³          ³dos cursos parametrizados para notas com conceito em alguns ³±±
±±³          ³momentos o sistema nao calculou devido a um problema no     ³±±
±±³          ³ACAA290                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACAjConcei()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Gestao Educacional                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
//AjustaSX() - RETIRAR ESTA FUNCAO DO FONTE PARA A VERSAO 9
Function ACAjConcei()

Local cArqTrb	   	:= CriaTrab(,.F. ) 		// Cria Arquivo de trabalho Temporario
Local cQuery    	:= ""					// Query para execução

cQuery := " SELECT 	JC7.R_E_C_N_O_ , JDF.JDF_NOTAPO , JDF.JDF_CONCEI "
cQuery += " FROM "
cQuery += " " + RetSQLName("JC7") + " JC7 , "
cQuery += " " + RetSQLName("JAR") + " JAR , "
cQuery += " " + RetSQLName("JDF") + " JDF   "
cQuery += " WHERE JAR_CRIAVA = '2'  AND "
cQuery += "	JC7_CODCUR = JAR_CODCUR AND "
cQuery += "	JC7_PERLET = JAR_PERLET AND "
cQuery += "	JC7_HABILI = JAR_HABILI AND "
cQuery += " JDF_CODIGO = JAR_EQVCON AND "
cQuery += " JC7_MEDFIM BETWEEN JDF_NOTINI AND JDF_NOTFIN AND "
cQuery += " JC7_MEDCON = ' ' AND "
cQuery += " JC7_FILIAL = '" + xFilial("JC7") + "' AND JC7.D_E_L_E_T_ <> '*' AND "
cQuery += " JAR_FILIAL = '" + xFilial("JAR") + "' AND JAR.D_E_L_E_T_ <> '*' AND "
cQuery += " JDF_FILIAL = '" + xFilial("JDF") + "' AND JDF.D_E_L_E_T_ <> '*' "
cQuery += " UNION "
cQuery += " SELECT 	JC7.R_E_C_N_O_ , JDF.JDF_NOTAPO , JDF.JDF_CONCEI "
cQuery += " FROM "
cQuery += " " + RetSQLName("JC7") + " JC7 , "
cQuery += " " + RetSQLName("JAR") + " JAR , "
cQuery += " " + RetSQLName("JDF") + " JDF   "
cQuery += " WHERE JAR_CRIAVA = '2'  AND "
cQuery += "	JC7_OUTCUR = JAR_CODCUR AND "
cQuery += "	JC7_OUTPER = JAR_PERLET AND "
cQuery += "	JC7_OUTHAB = JAR_HABILI AND "
cQuery += " JDF_CODIGO = JAR_EQVCON AND "
cQuery += " JC7_MEDFIM BETWEEN JDF_NOTINI AND JDF_NOTFIN AND "
cQuery += " JC7_MEDCON = ' ' AND "
cQuery += " JC7_FILIAL = '" + xFilial("JC7") + "' AND JC7.D_E_L_E_T_ <> '*' AND "
cQuery += " JAR_FILIAL = '" + xFilial("JAR") + "' AND JAR.D_E_L_E_T_ <> '*' AND "
cQuery += " JDF_FILIAL = '" + xFilial("JDF") + "' AND JDF.D_E_L_E_T_ <> '*' "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T. , "TopConn" , TCGenQry( , , cQuery) , cArqTrb , .F. , .F. )

Processa( {|| ACPrConcei( cArqTrb ) } )

Return


/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACPrConcei³ Autora³ Solange Zanardi       ³ Data ³ 18/09/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Processa os dados gerados pela funcao ACAjConcei            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACPrConcei(cAlias)                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Gestao Educacional                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
//AjustaSX() - RETIRAR ESTA FUNCAO DO FONTE PARA A VERSAO 9

Static Function ACPrConcei( cArqTrb )
Local nCont := 0

(cArqTrb)->( dbEval( {|| nCont++ } ) )
(cArqTrb)->( dbGoTop() )

ProcRegua( nCont )

While (cArqTrb)->(!Eof())
	IncProc()
	JC7->(DbGoTo((cArqTrb)->R_E_C_N_O_))
	If JC7->JC7_MEDFIM == 0
		If Empty( JC7->JC7_OUTCUR )
			If !AC290CMA( JC7->JC7_NUMRA, JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_HABILI, JC7->JC7_TURMA, JC7->JC7_DISCIP )
				(cArqTrb)->(DbSkip())
				Loop
			Endif
		Else
			If !AC290CMA( JC7->JC7_NUMRA, JC7->JC7_OUTCUR, JC7->JC7_OUTPER, JC7->JC7_OUTHAB, JC7->JC7_OUTTUR, JC7->JC7_DISCIP )
				(cArqTrb)->(DbSkip())
				Loop
			Endif
		Endif
	Endif
	
	JC7->(RecLock("JC7", .F.))
	JC7->JC7_MEDCON := (cArqTrb)->JDF_CONCEI
	JC7->(MsUnLock())
	
	(cArqTrb)->(DbSkip())
End

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACSubTurmaºAutor  ³Robson Alves        º Data ³ 03/06/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se a disciplina foi quebrada em sub-turmas.        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACSubTurma( cCodCur, cPerLet, cHabilitacao, cTurma, cCodDis, cSubTur, nTipo, lMsg )
Local cQuery     := ""
Local cAlias     := GetNextAlias()
Local aArea      := GetArea()
Local lRet       := .T.
Local lSubTurma  := JBL->( FieldPos( "JBL_SUBTUR" ) ) > 0

Default lMsg := .T.

If !lSubTurma
	Return( .F. )
EndIf

cQuery := "SELECT DISTINCT JBL_SUBTUR FROM " + RetSqlName("JBL")
cQuery += " WHERE JBL_FILIAL = '" + xFilial("JBL") + "' AND"
cQuery += " JBL_CODCUR = '" + cCodCur + "' AND"
cQuery += " JBL_PERLET = '" + cPerLet + "' AND"
cQuery += " JBL_HABILI = '" + cHabilitacao + "' AND"
cQuery += " JBL_TURMA = '"  + cTurma + "' AND"
cQuery += " JBL_CODDIS = '" + cCodDis + "' AND"
If nTipo == 1
	cQuery += " JBL_SUBTUR = '" + cSubTur + "' AND"
Else
	cQuery += " JBL_SUBTUR <> ' ' AND"
EndIf
cQuery += " D_E_L_E_T_ = ' '"
cQuery := ChangeQuery( cQuery )

dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )

If (cAlias)->( Eof() ) .And. nTipo == 1 .AND. !Empty(cSubTur)
	if lMsg 
 		MsgAlert(STR0154) //"Nao existe a Sub-Turma informada.
 	endif
	lRet := .F.
ElseIf (cAlias)->( !Eof() ) .And. nTipo == 2
	if lMsg 
 		MsgAlert(STR0155) //Essa disciplina possui Sub-Turma."
 	endif
	lRet := .T.	
ElseIf Empty(cSubTur) .Or. (cAlias)->( !Eof() ) .And. nTipo == 1
	lRet := .F.
EndIf

(cAlias)->( dbCloseArea() )

RestArea( aArea )

Return( lRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACEquivEsp º Autor ³ Gustavo Henrique  º Data ³  07/05/05  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Apresentar tela de cadastro de disciplinas do aluno com    º±±
±±º          ³ equivalencias especias.                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpN1 - Opcao da mBrowse                                   º±±
±±º          ³ ExpL1 - Indica se deve guardar e restaurar a posicao da    º±±
±±º          ³         aCols anterior a de equivalencias especificas      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACEquivEsp( nOpc, lPosCols, cNumra )

local oDlg
local oGetDJGX

local aArea		 := GetArea()	// Salva ambiente anterior
local aColsTmp   := aCols		// Salva aCols anterior
local aHeaderTmp := aHeader		// Salva aHeader anterior
local aRotinaTmp := aRotina    	// Salva aRotina anterior
local nPosCols	 := 0			// Indica a posicao do aCols de origem antes de criar o aCols de equivalencias especificas
local nOpcA	  	 := 0      		// Indica a opcao selecionada no dialogo de equivalencias especificas (Ok=1;Cancela=2)
local lRet       := .T.

Default lPosCols := .F.			// Indica se deve guardar/salvar a posicao do aCols anterior
Default cNumra   := ""
if FunName() == "ACAA671" .and. Empty(cNumra)
	lRet := .F.
endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera um novo aRotina padrao pois o que eh utilizado no ACAA060 tem todas  ³
//³ as opcoes como 2 que corresponde a "Visualizar"                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lRet
	if nOpc == NIL
		aRotina := { { , , 0, 1 },;	// Pesquisar
		{ , , 0, 2 },;	// Visualizar
		{ , , 0, 3 },;	// Incluir
		{ , , 0, 4 },;	// Alterar
		{ , , 0, 5 } }	// Excluir
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Guarda posicao do aCols anterior, antes de iniciar o aCols de equivalencias especificas ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if lPosCols
		nPosCols := n
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se a variavel "n" do aCols existir, guarda back-up da posicao original ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCols	:= aColsJGX
	aHeader	:= aHeaderJGX
	
	dbSelectArea( "JGX" )
	
	DEFINE MSDIALOG oDlg TITLE STR0105 FROM 00,00 TO 300,770 OF oMainWnd PIXEL	// Equivalencias Especificas
	
	oGetDJGX := MsGetDados():New( 20, 05, 145, 381, 3,"ACEqvEspLOk","AlwaysTrue","+JGX_ITEM",.T.)
	
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg, { || Iif(oGetDJGX:TudoOk(),(nOpcA:=1,oDlg:End()),nOpcA:=0) }, { || oDlg:End() }) CENTER
	
	if nOpcA == 1
		aColsJGX	:= aCols
		aHeaderJGX	:= aHeader
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Restaura ambiente de aCols, aHeader e aRotina anteriores ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCols	:= aColsTmp
	aHeader	:= aHeaderTmp
	aRotina := aRotinaTmp
	
	// Restaura posicao no aCols anterior
	if lPosCols
		n := nPosCols
	endif
	
else
	MsgAlert(STR0156) //"Selecione o Código do Aluno para prosseguir com a operação !"
	lRet := .F.
endif
RestArea( aArea )

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACEqvEspLOk º Autor ³ Gustavo Henrique º Data ³  07/07/05  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Valida o cadastro de uma equivalencia especial de          º±±
±±º          ³ disciplina.                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional - Funcao ACEquivEsp()                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACEqvEspLOk()

local nPosDiscip := aScan( aHeader, { |x| AllTrim(x[2]) == "JGX_CODDIS" } )		// Posicao da disciplina origem
local nPosDisEqv := aScan( aHeader, { |x| AllTrim(x[2]) == "JGX_DISEQV" } )		// Posicao da disciplina equivalente
local nPosCurEqv := aScan( aHeader, { |x| AllTrim(x[2]) == "JGX_CUREQV" } )		// Posicao do curso da equivalencia da disciplina

local cDiscip    := ""		// Disciplina de origem
local cDisEqv    := ""		// Disciplina equivalente
local cCurEqv    := ""		// Curso da equivalencia

local nInd		 := 0		// Contador generico
local nAchou     := 0		// Indica se a chave disciplina + discip. equivalente + curso equivalencia jah foi cadastrada na GetDados

local lRet 		 := .T.		// Retorno da funcao: .T. - linha valida; .F. - linha invalida

if !GDDeleted()
	
	if !Empty(aCols[n,nPosDiscip]) .and. aCols[n,nPosDiscip] == aCols[n,nPosDisEqv]
		Aviso( STR0095, STR0106, { "Ok" } )		// Problema ### A disciplina equivalente não pode ser igual a disciplina origem.
		lRet := .F.
	endif
	
	if lRet .and. Empty( aCols[n,nPosDisEqv] )
		Aviso( STR0095, STR0107, { "Ok" } )		// Problema ### A disciplina equivalente deve ser informada.
		lRet := .F.
	endif
	
	if lRet
		
		cDiscip := aCols[ n, nPosDiscip ]
		cDisEqv := aCols[ n, nPosDisEqv ]
		cCurEqv := aCols[ n, nPosCurEqv ]
		
		for nInd := 1 to len( aCols )
			if nInd # n .and. aCols[ nInd, nPosDiscip ] + aCols[ nInd, nPosDisEqv ] + aCols[ nInd, nPosCurEqv ] == cDiscip + cDisEqv + cCurEqv
				nAchou := nInd
				exit
			endif
		next nInd
		
		if nAchou > 0 .and. nAchou # n .and. !GDDeleted(nAchou)
			// Problema ### Esta equivalencia ja esta cadastrada para o aluno no curso
			Aviso( STR0093, STR0108, { "Ok" } )
			lRet := .F.
		endif
		
	endif
	
endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACFilEqvEsp º Autor ³ Gustavo Henrique º Data ³  08/07/05  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Filtra as disciplinas do campo de disciplinas (JGX_CODDIS) º±±
±±º          ³ somente com as disciplinas da grade do curso do aluno.     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional - Consulta SXB: J7B                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACFilEqvEsp()

local cRet  := xFilial("JAY")

JAH->( dbSetOrder( 1 ) )

if FunName() == "ACAA060"
	JAH->( dbSeek( xFilial("JAH")+cCurso ) )
elseif FunName() == "ACAA670"
	JAH->( dbSeek( xFilial("JAH")+M->JCS_CURSO ) )
endif

cRet += JAH->( JAH_CURSO + JAH_VERSAO )

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACCriaJGX    º Autor ³ Gustavo Henrique º Data ³ 07/07/05 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Gera a estrutura da aCols e aHeader para a tabela de      º±±
±±º          ³ equivalencias especificas de disciplina (JGX)             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpC1 - Numero do RA do aluno                             º±±
±±º          ³ ExpC2 - Codigo do curso vigente do aluno                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACCriaJGX( cNumRA, cCodCur )

local aAreaJAH	:= JAH->( GetArea() )
local aAreaJAE  := JAE->( GetArea() )
local aAreaJAF  := JAF->( GetArea() )

local nUsado	:= 0
local nCont 	:= 0

local cCampo	:= ""

SX3->( dbSetOrder(1) )
SX3->( dbSeek("JGX") )

do while SX3->( !eof() .and. X3_ARQUIVO == "JGX" )
	if SX3->( X3Uso(X3_USADO) ) .and. cNivel >= SX3->X3_NIVEL
        nUsado++
        Aadd(aHeaderJGX, {	Trim( SX3->( X3Titulo() ) ),;
	                  	SX3->X3_CAMPO,;
						SX3->X3_PICTURE,;
						SX3->X3_TAMANHO,;
						SX3->X3_DECIMAL,;
						SX3->X3_VALID,;
						SX3->X3_USADO,;
						SX3->X3_TIPO,;
						SX3->X3_ARQUIVO,;
						SX3->X3_CONTEXT })
	endif
	SX3->( dbSkip()	)
enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso não tenham itens na aCols, busca na tabela JGX ou gera uma linha para inclusao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JGX->( dbSetOrder( 1 ) )
JAE->( dbSetOrder( 1 ) )
JAF->( dbSetOrder( 6 ) )
JAH->( dbSetOrder( 1 ) )
JAH->( dbSeek( xFilial("JAH") + cCodCur ) )

if JGX->( dbSeek( xFilial( "JGX" ) + cNumRA + JAH->( JAH_CURSO + JAH_VERSAO ) ) )
	do while JGX->( ! EoF() .and. JGX_FILIAL == xFilial( "JGX" ) .and. JGX_NUMRA + JGX_CURSO + JGX_VERSAO == cNumRA + JAH->(JAH_CURSO+JAH_VERSAO) )
		Aadd(aColsJGX,Array(nUsado+1))
		For nCont := 1 To nUsado
			cCampo := AllTrim(aHeaderJGX[nCont,2])
			If aHeaderJGX[nCont,10] # "V"
				aColsJGX[Len(aColsJGX),nCont] := JGX->(FieldGet(FieldPos(cCampo)))
			Else
				if Upper( Alltrim(aHeaderJGX[nCont,2] ) ) == "JGX_ITEM"
					aColsJGX[Len(aColsJGX),nCont] := StrZero(1,TamSX3("JGX_ITEM")[1])
				elseif Upper( Alltrim(aHeaderJGX[nCont,2] ) ) == "JGX_DDISCI"
					JAE->( dbSeek( xFilial( "JAE" ) + JGX->JGX_CODDIS ) )
					aColsJGX[Len(aColsJGX),nCont] := JAE->JAE_DESC
				elseif Upper( Alltrim(aHeaderJGX[nCont,2] ) ) == "JGX_DDISEQ"
					JAE->( dbSeek( xFilial( "JAE" ) + JGX->JGX_DISEQV ) )
					aColsJGX[Len(aColsJGX),nCont] := JAE->JAE_DESC
				elseif Upper( Alltrim(aHeaderJGX[nCont,2] ) ) == "JGX_CUREQV"
					JAF->( dbSeek( xFilial( "JAF" ) + "1" + JGX->JGX_CUREQV ) )
					aColsJGX[Len(aColsJGX),nCont] := JAF->JAF_DESC
				else
					aColsJGX[Len(aColsJGX),nCont] := CriaVar(cCampo)
				endif
			EndIf
		Next nCont
		aColsJGX[Len(aColsJGX)][nUsado+1] := .F.
		JGX->( dbSkip() )
	enddo
else
	Aadd( aColsJGX, Array( nUsado + 1 ) )
	For nCont := 1 To nUsado
		if Upper( Alltrim(aHeaderJGX[nCont,2] ) ) == "JGX_ITEM"
			aColsJGX[1,nCont] := StrZero(1,TamSX3("JGX_ITEM")[1])
		else
			aColsJGX[1,nCont] := CriaVar(aHeaderJGX[nCont,2])
		endif
	Next nCont
	aColsJGX[1,nUsado+1] := .F.
endif

RestArea( aAreaJAH )
RestArea( aAreaJAE )
RestArea( aAreaJAF )

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACGrvEqvEsp º Autor ³ Gustavo Henrique   º Data ³ 07/11/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Efetiva a gravacao dos dados sobre equivalencias especificas º±±
±±º          ³ na tabela JGX                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpC1 - Numero do RA do aluno                                º±±
±±º          ³ ExpC2 - Codigo do curso vigente do aluno                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºChamado   ³ AC060GrvMv() - Rotina de gravacao da Movimentacao de Alunos  º±±
±±º          ³ Acaa670Grv() - Rotina de gravacao da Analise de Grade        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACGrvEqvEsp( cNumRA, cCodCur, lEstorno )

local nCpo		  := 0		// Contador de campos da tabela
local nInd		  := 0		// Contador generico
local nExc		  := 0		// Contador de registros excluidos
local nTamColsJGX := 0		// Tamanho do vetor de linhas da GetDados da tabela JGX
local nTamHeadJGX := 0		// Tamanho do vetor de colunas da GetDados da tabela JGX
local nPosDisJGX  := aScan( aHeaderJGX, { |x| AllTrim(x[2]) == "JGX_CODDIS" } )		// Posicao do campo referente a disciplina

local aAreaJGX    := JGX->( GetArea() )
local aAreaJAH    := JAH->( GetArea() )

local lAtuDados	  := .T.

default lEstorno  := .F.

nTamColsJGX := len( aColsJGX   )
nTamHeadJGX := len( aHeaderJGX )

JGX->( dbSetOrder(1) )   		// Ordem: RA + Curso + Versao + Disciplina + Discip. Equiv. + Curso

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona tabela de cursos vigentes no curso selecionado para o aluno e selecionar o numero de RA ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JAH->( dbSetOrder( 1 ) )
JAH->( dbSeek( xFilial("JGX") + cCodCur ) )

if ! empty( aColsJGX[ 1, nPosDisJGX ] )
	
	for nInd := 1 to nTamColsJGX
		
		if JGX->( dbSeek( xFilial("JGX") + cNumRA + JAH->(JAH_CURSO+JAH_VERSAO) + StrZero(nInd,2) ) )
			RecLock("JGX",.F.)
			if lEstorno .or. aColsJGX[nInd,nTamHeadJGX+1]		// Opcao estorno ou aCols deletado
				JGX->( dbDelete() )
				nExc++
			else
				lAtuDados := .T.
			endif
			
		else
			if ! aColsJGX[nInd,nTamHeadJGX+1]		// aCols habilitado
				RecLock("JGX",.T.)
				JGX->JGX_FILIAL := xFilial("JGX")
				JGX->JGX_NUMRA	:= cNumRA
				JGX->JGX_CURSO  := JAH->JAH_CURSO
				JGX->JGX_VERSAO	:= JAH->JAH_VERSAO
				lAtuDados := .T.
			endif
		endif
		
		if lAtuDados
			for nCpo := 1 to JGX->(FCount())
				if AllTrim(JGX->(Field(nCpo)))=="JGX_ITEM"
					JGX->(FieldPut(nCpo,StrZero(nInd-nExc,2)))
				else
					nPosCpo := aScan( aHeaderJGX, { |x| AllTrim(x[2]) == JGX->(Field(nCpo)) } )
					if nPosCpo > 0
						JGX->(FieldPut(nCpo,aColsJGX[nInd][nPosCpo]))
					endif
				endif
			next nCpo
			lAtuDados := .F.
			JGX->( MsUnLock() )
		endif
		
	next nInd
	
endif

RestArea( aAreaJGX )
RestArea( aAreaJAH )

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACIsHora  ºAutor  ³Rafael Rodrigues    º Data ³  17/12/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se o horario passado como parametro eh valido.     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Generico                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACIsHora( cHorario, lEmpty )
Local lRet	:= .T.
Local cHora	:= ""
Local cMin	:= ""

Default cHorario := &( ReadVar() )
Default lEmpty := .F.

cHora	:= Subs( cHorario, 1, 2 )
cMin	:= Subs( cHorario, 4, 2 )


	lRet := lRet .and. Subs( cHorario, 3, 1 ) == ':'
	lRet := lRet .and. ( cHora == StrZero( Val( cHora ), 2 ) .or. if( lEmpty, cHora == Space(2), .F. ) )
	lRet := lRet .and. ( cMin == StrZero( Val( cMin ), 2 ) .or. if( lEmpty, cMin == Space(2), .F. ) )
	lRet := lRet .and. Val( cHora ) <= 23
	lRet := lRet .and. Val( cMin ) <= 59

if !lRet
	Aviso(STR0093, STR0109, {"Ok"} )
endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACFilJAE()  º Autor ³Rodrigo Fazan       º Data ³ 29/08/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Filtro para a consulta padrao JAE                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Retorna 1 se aplicacao for para o curso                      º±±
±±º          ³ Retorna 2 se aplicacao for para o processo seletivo          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACFilJAE()
Return if(FunName() == "ACAA050","2","1")


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACCanExBolºAutor  ³Rafael e Fazan      º Data ³ 14/Set/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Avalia se o titulo posicionado no SE1 pode ser eliminado.  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Todos os pontos de eliminacao de titulos do GE             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACCanExBol( lEstorno )
Local lRet := .T.

Default lEstorno := .F.

if !GetNewPar( "MV_ACBLDLB", .F. ) .or. GetNewPar("MV_ACEXBOL","2") == "2"
	// Quando o parametro estiver bloqueando, so permite deletar quando for estorno de matricula.
	lRet := (FunName() == "ACAA060" .or. FunName() == "ACAA241") .and. lEstorno
else
	lRet := ! ExistBlock( "AC060DLB" ) .or. ExecBlock( "AC060DLB", .F., .F., { lEstorno } )
endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACWVPOOL  ºAutor  ³Wilker Valladares   º Data ³  31/10/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna os cursos de pool, atraves da informacao de um cursoº±±
±±º          ³de grade livre                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpC1 - Código do Curso Vigente                             º±±
±±º          ³ExpC2 - Período Letivo do Curso                             º±±
±±º          ³ExpC3 - Turma                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Eduacional - Portal do Professor                     º±±
±±º          ³                    Central do Coordenador                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACWVPOOL( cCodCur, cPerlet, cHabili, cTurma )
Local cQuery := ""
Local cRet   := "" // retornar os cursos em uma query list, ex 'xx','yy','zz'

cQuery := " SELECT DISTINCT JC7_OUTCUR "
cQuery += " FROM "+RetSqlName("JC7")+ " JC7, "+ RetSqlName("JAH")+ " JAH "
cQuery += "  WHERE JC7_FILIAL = '"+xFilial("JC7")+"'"
cQuery += "  AND JC7_CODCUR = '" + cCodCur  +"'" 
cQuery += "  AND JC7_PERLET = '" + cPerlet +"'" 
cQuery += "  AND JC7_HABILI = '" + cHabili +"'" 
cQuery += "  AND JC7_TURMA  = '" + cTurma  +"'" 
cQuery += "  AND JC7_OUTCUR <> ' ' "
cQuery += "  AND JC7.D_E_L_E_T_ = ' '  "
cQuery += "  AND JAH_FILIAL = '" + xFilial("JAH")+"'"
cQuery += "  AND JAH_CODIGO = JC7_OUTCUR "
cQuery += "  AND JAH_TIPO = '006' " // apenas POOL
cQuery += "  AND JAH_STATUS = '1' " // apenas POOL
cQuery += "  AND JAH.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRYPOOL", .F., .F. )

While ! QRYPOOL->( Eof() )
  cRet += "'"+ QRYPOOL->JC7_OUTCUR + "'," 

 QRYPOOL->( dbskip() )
End
     
QRYPOOL->( dbCloseArea() )
        
// retirar a ultima virgula
cRet := Substr(cRet,1,Len(cRet)-1)

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AcBolsaIndºAutor  ³Alessandro Eric     º Data ³  24/08/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao generica para calculo da bolsa do aluno.             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GE                                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/              
Function AcBolsaInd(cRA)
Local cQuery := ""
Local cSitua := ""
Local aRet := {}
Local nPer := 0
Local nValor := 0
Local i := 0
Local aArea :=  GetArea()

JC4->(dbSetOrder(1))

cQuery := "SELECT JA21.JA2_NUMRA , JA21.JA2_INDICA, JBE.JBE_SITUAC, JBE.JBE_ATIVO, "
cQuery += "       JA21.JA2_PERIND, JA21.JA2_NOME, JA21.JA2_TIPIND "
cQuery += "       FROM " + RetSqlName("JA2") + " JA21 "
cQuery += " INNER JOIN " + RetSqlName("JA2") + " JA22 ON JA21.JA2_INDICA = JA22.JA2_NUMRA "
cQuery += " INNER JOIN " + RetSqlName("JBE") + " JBE  ON JA21.JA2_NUMRA = JBE.JBE_NUMRA "
cQuery += " WHERE JA22.D_E_L_E_T_ = '' AND JA21.D_E_L_E_T_ = '' AND JBE.D_E_L_E_T_ = '' "
cQuery += " AND JA21.JA2_FILIAL = '" + xFilial("JA2") + "' "
cQuery += " AND JA22.JA2_FILIAL = '" + xFilial("JA2") + "' "
cQuery += " AND  JBE.JBE_FILIAL = '" + xFilial("JBE") + "' "
cQuery += " AND JA21.JA2_INDICA = '" + cRA            + "' "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QUERY", .F., .T.)
dbSelectArea("QUERY")

//aRet[1] = JA2_NUMRA
//aRet[2] = ALUNO/EXTERNO
//aRet[3] = JA2_NOME
//aRet[4] = JA2_PERIND
//aRet[5] = STATUS DO INDICADO (1=ATIVO; 2=ENCERRADO; 3=POSSIVEL INDICADO)
//aRet[6] = PERCENTUAL
//aRet[7] = CODIGO DA BOLSA TIPO INDICACAO
//aRet[8] = VALOR DA BOLSA

While !QUERY->(EOF())
	If QUERY->JBE_SITUAC == "2" .AND. QUERY->JBE_ATIVO == "1"
		cSitua := "1"
		nPer := nPer + QUERY->JA2_PERIND
		If JC4->(MsSeek(xFilial("JC4")+QUERY->JA2_TIPIND))
			nValor := nValor + JC4->JC4_VLRRES
		endif
	ElseIf QUERY->JBE_SITUAC == "1"
		cSitua := "2"
	ElseIf QUERY->JBE_ATIVO  <> "1"
		cSitua := "3"
	Endif

	aadd(aRet,{QUERY->JA2_NUMRA, STR0007, QUERY->JA2_NOME, QUERY->JA2_PERIND, cSitua, 0, QUERY->JA2_TIPIND, 0 }) //"ALUNO"
	QUERY->(dbSkip())
End

QUERY->(dbCloseArea())

cQuery := "SELECT JCR.JCR_RG    , JCR.JCR_INDICA, JBE.JBE_SITUAC, JBE.JBE_ATIVO, "
cQuery += "       JCR.JCR_PERIND, JCR.JCR_NOME, JA2.JA2_TIPIND "
cQuery += "       FROM " + RetSqlName("JA2") + " JA2 "
cQuery += " INNER JOIN " + RetSqlName("JCR") + " JCR ON JCR.JCR_RG =JA2.JA2_INDICA "
cQuery += " INNER JOIN " + RetSqlName("JBE") + " JBE ON JA2.JA2_NUMRA  = JBE.JBE_NUMRA "
cQuery += " WHERE JCR.D_E_L_E_T_ = '' AND JA2.D_E_L_E_T_ = '' AND JBE.D_E_L_E_T_ = '' "
cQuery += " AND JA2.JA2_FILIAL = '" + xFilial("JA2") + "' "
cQuery += " AND JCR.JCR_FILIAL = '" + xFilial("JCR") + "' "
cQuery += " AND JBE.JBE_FILIAL = '" + xFilial("JBE") + "' "
cQuery += " AND JA2.JA2_INDICA = '" + cRA            + "' "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QUERY", .F., .T.)
dbSelectArea("QUERY")

//aRet[1] = JCR_RG
//aRet[2] = ALUNO/EXTERNO
//aRet[3] = JCR_NOME
//aRet[4] = JCR_PERIND
//aRet[5] = STATUS DO INDICADO (1=ATIVO; 2=ENCERRADO; 3=POSSIVEL INDICADO)
//aRet[6] = PERCENTUAL
//aRet[7] = CODIGO DA BOLSA TIPO INDICACAO

While !QUERY->(EOF())
	If QUERY->JBE_SITUAC == "2" .AND. QUERY->JBE_ATIVO == "1"
		cSitua := "1"
		nPer := nPer + QUERY->JA2_PERIND
		If JC4->(MsSeek(xFilial("JC4")+QUERY->JA2_TIPIND))
			nValor := nValor + JC4->JC4_VLRRES
		endif
	ElseIf QUERY->JBE_SITUAC == "1"
		cSitua := "2"
	ElseIf QUERY->JBE_ATIVO  <> "1"
		cSitua := "3"
	Endif

	aadd(aRet,{QUERY->JCR_NUMRA, "EXTERNO", QUERY->JCR_NOME, QUERY->JCR_PERIND, cSitua, 0, QUERY->JA2_TIPIND, 0 })
	QUERY->(dbSkip())
End
For i = 1 to len(aRet)
	aRet [i][6] := nPer
	aRet [i][8] := nValor
Next i

QUERY->(dbCloseArea())
RestArea( aArea )

Return aRet     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AcPercAproºAutor  ³Alessandro Eric     º Data ³  24/08/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao generica para calculo do percentual de               º±±
±±º          ³aproveitamento minimo do aluno.                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpC1 - Numero do RA do aluno                              º±±
±±º          ³ ExpC2 - Codigo do curso vigente do aluno                   º±±
±±º          ³ ExpC3 - Periodo letivo                                     º±±
±±º          ³ ExpC4 - Codigo da habilitacao                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GE                                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AcPercApro(cRA, cCurVig, cPerLet, cHabili)
Local nPer  := 0
Local nCont := 0
Local cChave := ""
Local aArea := GetArea()

cRA     := PadR( cRA    , Space(TamSx3("JBE_NUMRA")[1]) )
cCurVig := PadR( cCurVig, Space(TamSx3("JBE_CODCUR")[1]))
cPerLet := PadR( cPerLet, Space(TamSx3("JBE_PERLET")[1]))
cHabili := PadR( cHabili, Space(TamSx3("JBE_HABILI")[1]))

JC7->(dbSetOrder(1))//JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP+JC7_CODLOC+JC7_CODPRE+JC7_ANDAR+JC7_CODSAL+JC7_DIASEM+JC7_HORA1

If JC7->(MsSeek(xFilial("JC7")+cRa+cCurVig+cPerLet+cHabili))
	cChave := xFilial("JC7")+cRa+cCurVig+cPerLet+cHabili
EndIF

While JC7->(!EOF()) .AND. cChave == JC7->(JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI)
	IF JC7->JC7_SITUAC <> "8"
		cDisci := JC7->JC7_DISCIP
		nPer  := nPer + JC7->JC7_MEDANT
		nCont += 1
		While JC7->(!EOF()) .AND. cChave+cDisci == JC7->(JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_DISCIP)
			JC7->(dbSkip())
		End
	Else
		JC7->(dbSkip())
	Endif
End

nPer := (nPer / nCont) /100
RestArea( aArea )

Return nPer

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AcMbrowse ºAutora ³Solange Zanardi     º Data ³ 04/Nov/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Nova função que substituirá todas MBrowses do SIGAGE devido º±±
±±º          ³a utilização da Visibilidade                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros|01 n1				- Reservado								  º±±			
±±º          |02 n2				- Reservado								  º±±			
±±º          |03 n3				- Reservado								  º±±			
±±º          |04 n4				- Reservado								  º±±			
±±º          |05 cAlias 		- Alias do arq. a ser visualizado		  º±±			
±±º          |06 aFixe			- Array com campos fixos para exibição	  º±±			
±±º          |07 cCpo			- Utilizado qdo a 1a coluna e BitMap  	  º±±			
±±º          |08 n5				- Reservado (No de conf. do Sigamat)  	  º±±			
±±º          |09 cFun			- Funçao para tratamento de Bitmap	      º±±			
±±º          |10 nClickDef		- No da opção do aRotina                  º±±			
±±º          |11 aColors		- Array para o uso de #s bitmaps 		  º±±			
±±º          |12 cTopFun		- Função de limite superior do filtro     º±±			
±±º          |13 cBotFun		- Função de limite inferior do filtro     º±±			
±±º          |14 n6				- Parâmetro reservado				      º±±			
±±º          |15 bInitBloc 		- Bloco de cod. executado no ON INIT	  º±±			
±±º          |16 lNoMnuFilter	- Define a opção de filtro 			      º±±			
±±º          |17 lSeeAll 		- Mostrar todas as filiais			      º±±			
±±º          |18 lChgAll 		- Alterar todas as filiais			      º±±			
±±º          |19 cFiltro		- Expressão @Filtro					      º±±			
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Controle de visibilidade                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AcMbrowse(n1,n2,n3,n4,cAlias,aFixe,cCpo,n5,cFun,nClickDef,aColors,cTopFun,cBotFun,n6,bInitBloc,lNoMnuFilter,lSeeAll,lChgAll,cFiltro)
Local nPos		:= 0 										//Posicão onde foi localizado o aLias a ser filtrado
Local cParVisib	:= GetNewPar( "MV_ACVISIB", "222222" )  	//Parametro que controla a regra da visibilidade

Default n1				:= NIL								//Reservado
Default n2				:= NIL								//Reservado
Default n3				:= NIL 								//Reservado
Default n4				:= NIL      						//Reservado
Default cAlias 			:= NIL      						//Alias do arquivo que será visualizado no browse.
Default aFixe			:= NIL								//Array bi-dimensional contendo os nomes dos campos fixos pré-definidos, obrigando a exibição de uma ou mais colunas ou a definição das colunas quando a função é utilizada com arquivos de trabalho
Default cCpo			:= NIL      						//Campo a ser validado se está vazio ou não para exibição do bitmap de status
Default n5				:= NIL      						//Reservado
Default cFun			:= NIL      						//Função que retornará um valor lógico para exibição do bitmap de status
Default nClickDef		:= NIL      						//Número da opção do aRotina que será executada quando for efetuado um duplo clique em um registro do browse
Default aColors			:= NIL      						//Array bi-dimensional para possibilitar o uso de difentes bitmaps de status 
Default cTopFun			:= NIL      						//Função que retorna o limite superior do filtro baseado na chave de índice selecionada
Default cBotFun			:= NIL      						//Função que retorna o inferior do filtro baseado na chave de índice selecionada
Default n6				:= NIL      						//Parâmetro reservado
Default bInitBloc 		:= NIL      						//Bloco de código que será executado no ON INIT da janela do browse
Default lNoMnuFilter	:= NIL      						//Valor lógico que define se a opção de filtro será exibida no menu da MBrowse 
Default lSeeAll 		:= NIL      						//Identifica se o Browse deverá mostrar todas as filiais
Default lChgAll 		:= NIL      						//Identifica se o registro de outra filial está autorizado para modificação
Default cFiltro			:= NIL      						//Expressão @FILTRO a ser utilizado diretamente pelo TopConnect

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄh¿
//³Utilizar o filtro somente em rotinas chamadas pelo GE que possuam o controle de visibilidade³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄhÙ
If nModulo == 49 .And. SubStr(cParVisib,1,1) == "1"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Devido a Interface MDI tivemos que incluir novamente a chamada da tela para a seleção dos segmentos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(AcRetFil()) == 0
		AcSelSeg()
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Efetua a atualização dos dados da array aFiltros                                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPos	:= Ascan( aFiltros, {|x| x[1]==cAlias} )
	If nPos > 0
		cFiltro := aFiltros[nPos][2]
	EndIf
	
EndIf

MBrowse(n1,n2,n3,n4,cAlias,aFixe,cCpo,n5,cFun,nClickDef,aColors,cTopFun,cBotFun,n6,bInitBloc,lNoMnuFilter,lSeeAll,lChgAll,cFiltro)

Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACSelSeg  ºAutora ³Solange Zanardi     º Data ³ 04/Nov/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua a chamada para tela de seleção de segmentos          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Controle de visibilidade                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AcSelSeg()
Local aSegs				:= {}									//Segmentos que o usuario possui acesso no controle de visibilidade 
Local cDescSeg			:= ""									//Descricao dos Segmentos para Aparecer na Barra Inferior da Tela

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Abre a tela para o usuário selecionar os segmentos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSegs := ACAM060()
If Ascan( aSegs , {|x|  x[3] == "1" }  ) == 0
	aSegmentos := {}
Else
	aSegmentos := {}
	aEval( aSegs, {|x| If(x[3]=="1",Aadd(aSegmentos,x),NIL) } )
EndIf
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Deixa armazenado em memoria todos os segmentos onde o usuário possui de manutenção independende ou movimentação |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSegManute	:= aClone(aSegs)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Deixa armazenado em memoria todos os segmentos onde o usuário possui acesso de manutenção ou movimentação |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSegManMov  := Acm060Gera(,,,"1")

If FindFunction("SetThreadValue")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Somente na interface MDI preciso salvar as variaveis estaticas com os novos comandos pois a cada entrada de   |
	//|menu o sistema abria a tela de selecao de segmentos por perder tais variaveis de memoria                      |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SetThreadValue ( "aSegmentos" , Array2Strx(aSegmentos) )
	SetThreadValue ( "aSegManute" , Array2Strx(aSegManute) )
	SetThreadValue ( "aSegManMov" , Array2Strx(aSegManMov) )
EndIf
                  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Acionar a montagem dos filtros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AcMonFil()  

aEval( aSegmentos, {|x| cDescSeg += " "+AllTrim(x[2])+" " } )

/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³O Titulo foi retirado temporariamente até que a tecnologia disponibilize um novo local para tal exibição³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If At(" - "+STR0110,oMainWnd:cTitle) > 0
	oMainWnd:cTitle := SubStr(oMainWnd:cTitle,1,At(" - "+STR0110,oMainWnd:cTitle))
EndIf
oMainWnd:cTitle := oMainWnd:cTitle + If(!Empty(cDescSeg)," - "+STR0110+": "+cDescSeg,"")	//Segmento(s)
*/

Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AcMonFil  ºAutor  ³Solange Zanardi     º Data ³ 04/Nov/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta uma array com todas as tabelas utilizadas pelo GE e   º±±
±±º          ³seus respectivos filtros                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Controle de visibilidade                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AcMonFil()
Local aFiltUsr		:=	{}									//Array para controle de filtros a serem adicionados pelo usuário
Local nFor			:=  0 									//Contador de laço 	
Local cSegmentos	:= " "              					//String com segmentos selecionados para utilização em querys
Local cFiltCV		:= AcFilSeg("JAH_CODIGO")				//Filtro utilizando curso vigente para utilizacao no PE
Local cFiltCP		:= AcFilSeg("JAF_COD")					//Filtro utilizando curso padrao para utilizacao no PE 
Local cParVisib		:= GetNewPar( "MV_ACVISIB", "222222" )  //Parametro que controla a regra da visibilidade
Local lCurso		:= Subs( cParVisib, 2, 1 ) == "1"       //Indica se utiliza o curso padrao para controle de visibilidade algumas tabelas so podem ser filtradas quando acionado este parametro
Local lUnidade		:= Subs( cParVisib, 3, 1 ) == "1"		//Indica se utiliza a unidade para controle de visibilidade algumas tabelas so podem ser filtradas quando acionado este parametro
Local lTurno		:= Subs( cParVisib, 4, 1 ) == "1"		//Indica se utiliza o turno para controle de visibilidade algumas tabelas so podem ser filtradas quando acionado este parametro
Local lGrupo		:= Subs( cParVisib, 5, 1 ) == "1"		//Indica se utiliza o grupo para controle de visibilidade algumas tabelas so podem ser filtradas quando acionado este parametro
Local lArea			:= Subs( cParVisib, 6, 1 ) == "1"		//Indica se utiliza a área para controle de visibilidade algumas tabelas so podem ser filtradas quando acionado este parametro

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta uma string com os segmentos selecionados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aSegmentos) == 0
	Return Nil
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta uma string com os segmentos selecionados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEval( aSegmentos, {|x| cSegmentos += "'"+x[1]+"'," } )
cSegmentos := AllTrim(Left( cSegmentos, Len(cSegmentos) -1 ))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³As tabelas listadas a seguir possuem mBrowse ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//JA2 - Cadastro de Alunos 
AcSetFil( "JA2" , "JA2_FILIAL = '"+xFilial("JA2")+"' AND D_E_L_E_T_ = ' ' AND JA2_NUMRA IN ( SELECT JBE_NUMRA FROM "+RetSqlName("JBE")+" JBE "+" WHERE JBE_FILIAL = '"+xFilial("JBE")+"' AND JBE_NUMRA = JA2_NUMRA AND JBE_CODCUR IN ( "+AcFilSeg("JAH_CODIGO")+" ) ) OR JA2_NUMRA NOT IN ( SELECT JBE_NUMRA FROM "+RetSqlName("JBE")+" JBE "+" WHERE JBE_FILIAL = '"+xFilial("JBE")+"' AND JBE_NUMRA = JA2_NUMRA AND D_E_L_E_T_ = ' ')" )
//JA3 - Cadastro de Locais
If lUnidade
	ACSetFil( "JA3" , "JA3_FILIAL = '"+xFilial("JA3")+"' AND D_E_L_E_T_ = ' ' AND JA3_CODLOC IN ( SELECT JHD_UNIDAD FROM "+RetSqlName("JHD")+" JHD "+" WHERE JHD_FILIAL = '"+xFilial("JHD")+"' AND D_E_L_E_T_ = ' ' AND JA3_CODLOC = JHD_UNIDAD AND JHD_CODSEG IN ("+cSegmentos+") )" )
EndIf
//JAE - Cadastro de Disciplinas
ACSetFil( "JAE" , "JAE_FILIAL = '"+xFilial("JAE")+"' AND D_E_L_E_T_ = ' ' AND "+;
          " ( JAE_CODIGO IN ( SELECT JHJ_CODDIS FROM "+RetSqlName("JHJ")+" JHJ "+" WHERE JHJ_FILIAL = '"+xFilial("JHJ")+"' AND D_E_L_E_T_ = ' ' AND JHJ_CODDIS = JAE_CODIGO AND JHJ_CODSEG IN ("+cSegmentos+") ) "+;
          " OR NOT EXISTS   ( SELECT JHJ_CODDIS FROM "+RetSqlName("JHJ")+" JHJ "+" WHERE JHJ_FILIAL = '"+xFilial("JHJ")+"' AND D_E_L_E_T_ = ' ' AND JHJ_CODSEG IN ("+cSegmentos+") ) ) " )
//JAF - Cadastro de Cursos
AcSetFil( "JAF" , "JAF_FILIAL = '"+xFilial("JAF")+"' AND D_E_L_E_T_ = ' ' AND JAF_COD IN ("+AcFilSeg("JAF_COD")+" )" )
//JAH - Curso Vigente
AcSetFil( "JAH" , "JAH_FILIAL = '"+xFilial("JAH")+"' AND D_E_L_E_T_ = ' ' AND JAH_CODIGO IN ("+AcFilSeg("JAH_CODIGO")+" )" )
//JAK - Grupos de Documentos 
AcSetFil( "JAK" , "JAK_FILIAL = '"+xFilial("JAK")+"' AND D_E_L_E_T_ = ' ' AND "+;
          " ( JAK_CODIGO IN ( SELECT JHG_CODGRU FROM "+RetSqlName("JHG")+" JHG "+" WHERE JHG_FILIAL = '"+xFilial("JHG")+"' AND D_E_L_E_T_ = ' ' AND JHG_CODGRU = JAK_CODIGO AND JHG_CODSEG IN ("+cSegmentos+") )"+;
          " OR NOT EXISTS   ( SELECT JHG_CODGRU FROM "+RetSqlName("JHG")+" JHG "+" WHERE JHG_FILIAL = '"+xFilial("JHG")+"' AND D_E_L_E_T_ = ' ' AND JHG_CODSEG IN ("+cSegmentos+") ) )" )
//JAR - CV x Periodo Letivo
AcSetFil( "JAR" , "JAR_FILIAL = '"+xFilial("JAR")+"' AND D_E_L_E_T_ = ' ' AND JAR_CODCUR IN ("+AcFilSeg("JAH_CODIGO")+" )" )
//JAT - Conteudo Programatico Header
AcSetFil( "JAT" , "JAT_FILIAL = '"+xFilial("JAT")+"' AND D_E_L_E_T_ = ' ' AND JAT_CODCUR IN ("+AcFilSeg("JAH_CODIGO")+" )" )
//JAU -	Conteudo Programatico Itens
AcSetFil( "JAU" , "JAU_FILIAL = '"+xFilial("JAU")+"' AND D_E_L_E_T_ = ' ' AND JAU_CODCUR IN ("+AcFilSeg("JAH_CODIGO")+" )" )
//JB3 - Conteudo Programatico Previsto
AcSetFil( "JB3" , "JB3_FILIAL = '"+xFilial("JB3")+"' AND D_E_L_E_T_ = ' ' AND JB3_CURSO IN ("+AcFilSeg("JAF_COD")+" )" )
//JBC - Header do Cadastro de Horários
If lTurno
	ACSetFil( "JBC" , "JBC_FILIAL = '"+xFilial("JBC")+"' AND D_E_L_E_T_ = ' ' AND JBC_TURNO IN ( SELECT JHD_TURNO FROM "+RetSqlName("JHD")+" JHD "+" WHERE JHD_FILIAL = '"+xFilial("JHD")+"' AND D_E_L_E_T_ = ' ' AND JBC_TURNO = JHD_TURNO AND JHD_CODSEG IN ("+cSegmentos+") )" )
EndIf
//JBE - Header de Alocação de Aluno
AcSetFil( "JBE" , "JBE_FILIAL = '"+xFilial("JBE")+"' AND D_E_L_E_T_ = ' ' AND JBE_CODCUR IN ("+AcFilSeg("JAH_CODIGO")+" )" )
//JBH - Header de Solicitação de Requerimento
AcSetFil( "JBH" , "JBH_FILIAL = '"+xFilial("JBH")+"' AND D_E_L_E_T_ = ' ' AND "+;
 	   " ( JBH_TIPSOL = '1' AND JBH_CODIDE IN ( SELECT JHI_MATFUN FROM "+RetSqlName("JHI")+" JHI "+" WHERE JHI_FILIAL = '"+xFilial("JHI")+"' AND D_E_L_E_T_ = ' ' AND JHI_MATFUN = JBH_CODIDE AND JHI_CODSEG IN ("+cSegmentos+") ) ) OR "+;
       " ( JBH_TIPSOL = '2' AND JBH_CODIDE IN ( SELECT JBE_NUMRA  FROM "+RetSqlName("JBE")+" JBE "+" WHERE JBE_FILIAL = '"+xFilial("JBE")+"' AND JBE_NUMRA = JBH_CODIDE AND JBE_CODCUR IN ( SELECT DISTINCT JAH_CODIGO FROM "+RetSqlName("JAH")+" JAH "+" , "+RetSqlName("JAF")+" JAF "+" , "+RetSqlName("JHD")+" JHD "+" WHERE JAH_FILIAL = '"+xFilial("JAH")+"' AND JAH.D_E_L_E_T_ = ' ' AND JAF_FILIAL = '"+xFilial("JAF")+"' AND JAF.D_E_L_E_T_ = ' ' AND JHD_FILIAL = '"+xFilial("JHD")+"' AND JHD.D_E_L_E_T_ = ' ' AND JAH_CURSO  = JAF_COD AND JAH_VERSAO = JAF_VERSAO AND JHD_CODSEG IN ("+cSegmentos+") AND JAH_CURSO = JHD_CURSO )) OR JBH_CODIDE NOT IN ( SELECT JBE_NUMRA FROM "+RetSqlName("JBE")+" JBE "+" WHERE JBE_FILIAL = '"+xFilial("JBE")+"' AND JBE_NUMRA = JBH_CODIDE AND D_E_L_E_T_ = ' ' ) ) OR "+;
	   " ( JBH_TIPSOL = '4' AND JBH_CODIDE IN ( SELECT JHH_CODEXT FROM "+RetSqlName("JHH")+" JHH "+" WHERE JHH_FILIAL = '"+xFilial("JHH")+"' AND D_E_L_E_T_ = ' ' AND JHH_CODEXT = JBH_CODIDE AND JHH_CODSEG IN ("+cSegmentos+") ) ) OR "+;
	   " ( JBH_TIPSOL NOT IN ('1','2','4') ) " )
//JBJ - Cadastro de Departamentos
AcSetFil( "JBJ" , "JBJ_FILIAL = '"+xFilial("JBJ")+"' AND D_E_L_E_T_ = ' ' AND "+;
		  " ( JBJ_COD IN  ( SELECT JHF_CODDEP FROM "+RetSqlName("JHF")+" JHF "+" WHERE JHF_FILIAL = '"+xFilial("JHF")+"' AND D_E_L_E_T_ = ' ' AND JHF_CODDEP = JBJ_COD AND JHF_CODSEG IN ("+cSegmentos+") ) "+;
		  " OR NOT EXISTS ( SELECT JHF_CODDEP FROM "+RetSqlName("JHF")+" JHF "+" WHERE JHF_FILIAL = '"+xFilial("JHF")+"' AND D_E_L_E_T_ = ' ' AND JHF_CODSEG IN ("+cSegmentos+") ) )" )
//JBK - Header da Grade de Alunos
AcSetFil( "JBK" , "JBK_FILIAL = '"+xFilial("JBK")+"' AND D_E_L_E_T_ = ' ' AND JBK_CODCUR IN ("+AcFilSeg("JAH_CODIGO")+" )" )
//JBM - Movimentação de Reservas
AcSetFil( "JBM" , "JBM_FILIAL = '"+xFilial("JBM")+"' AND D_E_L_E_T_ = ' ' AND JBM_CODCUR IN ("+AcFilSeg("JAH_CODIGO")+" )" )
//JBN - Header Cursos x Salas
AcSetFil( "JBN" , "JBN_FILIAL = '"+xFilial("JBN")+"' AND D_E_L_E_T_ = ' ' AND JBN_CODCUR IN ("+AcFilSeg("JAH_CODIGO")+" )" )
//JBR - Header de Alunos x Notas
AcSetFil( "JBR" , "JBR_FILIAL = '"+xFilial("JBR")+"' AND D_E_L_E_T_ = ' ' AND JBR_CODCUR IN ("+AcFilSeg("JAH_CODIGO")+" )" )
//JBT - Cursos x Conceito do MEC
AcSetFil( "JBT" , "JBT_FILIAL = '"+xFilial("JBT")+"' AND D_E_L_E_T_ = ' ' AND JBT_CODCUR IN ("+AcFilSeg("JAH_CODIGO")+" )" )
//JBU - Ocorrencias
AcSetFil( "JBU" , "JBU_FILIAL = '"+xFilial("JBU")+"' AND D_E_L_E_T_ = ' ' AND JBU_CODCUR IN ("+AcFilSeg("JAH_CODIGO")+" )" )
//JBW - Header Professor x Faltas
ACSetFil( "JBW" , "JBW_FILIAL = '"+xFilial("JBW")+"' AND D_E_L_E_T_ = ' ' AND JBW_MATPRF IN ( SELECT JHI_MATFUN FROM "+RetSqlName("JHI")+" JHI "+" WHERE JHI_FILIAL = '"+xFilial("JHI")+"' AND D_E_L_E_T_ = ' ' AND JBW_MATPRF = JHI_MATFUN AND JHI_CODSEG IN ("+cSegmentos+") )" )
//JC5 - Alunos x Bolsas
AcSetFil( "JC5" , "JC5_FILIAL = '"+xFilial("JC5")+"' AND D_E_L_E_T_ = ' ' AND JC5_CURSO IN ("+AcFilSeg("JAH_CODIGO")+" )" )
//JC8 - Cadastro de Grupos de Equivalencias
AcSetFil( "JC8" , "JC8_FILIAL = '"+xFilial("JC8")+"' AND D_E_L_E_T_ = ' ' AND JC8_CURSO IN ("+AcFilSeg("JAF_COD")+" )" )
//JCG - Header do Apontamento de Faltas
AcSetFil( "JCG" , "JCG_FILIAL = '"+xFilial("JCG")+"' AND D_E_L_E_T_ = ' ' AND JCG_CODCUR IN ("+AcFilSeg("JAH_CODIGO")+" )" )
//JCJ - Apontamento de Horas por Evento
ACSetFil( "JCJ" , "JCJ_FILIAL = '"+xFilial("JCJ")+"' AND D_E_L_E_T_ = ' ' AND JCJ_MATPRF IN ( SELECT JHI_MATFUN FROM "+RetSqlName("JHI")+" JHI "+" WHERE JHI_FILIAL = '"+xFilial("JHI")+"' AND D_E_L_E_T_ = ' ' AND JCJ_MATPRF = JHI_MATFUN AND JHI_CODSEG IN ("+cSegmentos+") )" )
//JCR - Cadastro de Externos
AcSetFil( "JCR" , "JCR_FILIAL = '"+xFilial("JCR")+"' AND D_E_L_E_T_ = ' ' AND "+;
          " ( JCR_RG IN ( SELECT JHH_CODEXT FROM "+RetSqlName("JHH")+" JHH "+" WHERE JHH_FILIAL = '"+xFilial("JHH")+"' AND D_E_L_E_T_ = ' ' AND JHH_CODEXT = JCR_RG AND JHH_CODSEG IN ("+cSegmentos+") ) "+;
          " OR NOT EXISTS ( SELECT JHH_CODEXT FROM "+RetSqlName("JHH")+" JHH "+" WHERE JHH_FILIAL = '"+xFilial("JHH")+"' AND D_E_L_E_T_ = ' ' AND JHH_CODSEG IN ("+cSegmentos+") ) )" )
//JCS - Header Analise de Grade Curricular
AcSetFil( "JCS" , "JCS_FILIAL = '"+xFilial("JCS")+"' AND D_E_L_E_T_ = ' ' AND JCS_CURPAD IN ("+AcFilSeg("JAF_COD")+" )" )
//JD3 - Header com o valor da disciplina
AcSetFil( "JD3" , "JD3_FILIAL = '"+xFilial("JD3")+"' AND D_E_L_E_T_ = ' ' AND JD3_CURSO IN ("+AcFilSeg("JAF_COD")+" )" )
//JD9 - Atividades por Avaliação
AcSetFil( "JD9" , "JD9_FILIAL = '"+xFilial("JD9")+"' AND D_E_L_E_T_ = ' ' AND JD9_CODCUR IN ("+AcFilSeg("JAH_CODIGO")+" )" )
//JDB - Apontamento de Notas por Atividades
AcSetFil( "JDB" , "JDB_FILIAL = '"+xFilial("JDB")+"' AND D_E_L_E_T_ = ' ' AND JDB_CODCUR IN ("+AcFilSeg("JAH_CODIGO")+" )" )
//JHA - Cursos para Encerramento
AcSetFil( "JHA" , "JHA_FILIAL = '"+xFilial("JHA")+"' AND D_E_L_E_T_ = ' ' AND JHA_CODCUR IN ("+AcFilSeg("JAH_CODIGO")+" )" )
//JHC - Cadastro de Segmentos
AcSetFil( "JHC" , "JHC_FILIAL = '"+xFilial("JHC")+"' AND D_E_L_E_T_ = ' ' AND JHC_CODSEG IN ("+cSegmentos+")" )
//SE1 - Contas a Receber
AcSetFil( "SE1" , "E1_FILIAL = '"+xFilial("SE1")+"' AND D_E_L_E_T_ = ' ' AND E1_NUMRA IN ( SELECT JBE_NUMRA FROM "+RetSqlName("JBE")+" JBE "+" WHERE JBE_FILIAL = '"+xFilial("JBE")+"' AND JBE_NUMRA = E1_NUMRA AND JBE_CODCUR IN ( "+AcFilSeg("JAH_CODIGO")+" ) ) OR E1_NUMRA NOT IN ( SELECT JBE_NUMRA FROM "+RetSqlName("JBE")+" JBE "+" WHERE JBE_FILIAL = '"+xFilial("JBE")+"' AND JBE_NUMRA = E1_NUMRA AND D_E_L_E_T_ = ' ')" )
//SRA - Cadastro de Funcionários
AcSetFil( "SRA" , "RA_FILIAL = '"+xFilial("SRA")+"' AND D_E_L_E_T_ = ' ' AND "+;
          " ( RA_MAT IN   ( SELECT JHI_MATFUN FROM "+RetSqlName("JHI")+" JHI "+" WHERE JHI_FILIAL = '"+xFilial("JHI")+"' AND D_E_L_E_T_ = ' ' AND JHI_MATFUN = RA_MAT AND JHI_CODSEG IN ("+cSegmentos+") ) "+;
          " OR NOT EXISTS ( SELECT JHI_MATFUN FROM "+RetSqlName("JHI")+" JHI "+" WHERE JHI_FILIAL = '"+xFilial("JHI")+"' AND D_E_L_E_T_ = ' ' AND JHI_CODSEG IN ("+cSegmentos+") ) )" )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³As tabelas a seguir precisam ser filtradas devido as consultas SXB³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//JAS - Disc. x CV x Periodo Letivo
AcSetFil( "JAS" , "JAS_FILIAL = '"+xFilial("JAS")+"' AND D_E_L_E_T_ = ' ' AND JAS_CODCUR IN ("+AcFilSeg("JAH_CODIGO")+" )" )
//JBQ - Curso x Avaliacoes
AcSetFil( "JBQ" , "JBQ_FILIAL = '"+xFilial("JBQ")+"' AND D_E_L_E_T_ = ' ' AND JBQ_CODCUR IN ("+AcFilSeg("JAH_CODIGO")+" )" )
//JC7 - Itens Alocacao do Aluno
AcSetFil( "JC7" , "JC7_FILIAL = '"+xFilial("JC7")+"' AND D_E_L_E_T_ = ' ' AND JC7_CODCUR IN ("+AcFilSeg("JAH_CODIGO")+" )" )
//JBL - Itens Grade de Aulas
AcSetFil( "JBL" , "JBL_FILIAL = '"+xFilial("JBL")+"' AND D_E_L_E_T_ = ' ' AND JBL_CODCUR IN ("+AcFilSeg("JAH_CODIGO")+" )" )
//JDA - Itens de Ativid. por Avaliacao
AcSetFil( "JDA" , "JDA_FILIAL = '"+xFilial("JDA")+"' AND D_E_L_E_T_ = ' ' AND JDA_CODCUR IN ("+AcFilSeg("JAH_CODIGO")+" )" )
//JAY - Curso X Grade Curricular
AcSetFil( "JAY" , "JAY_FILIAL = '"+xFilial("JAY")+"' AND D_E_L_E_T_ = ' ' AND JAY_CURSO IN ("+AcFilSeg("JAF_COD")+" )" )
//JBO - Itens Curso X Salas
AcSetFil( "JBO" , "J_FILIAL = '"+xFilial("JBO")+"' AND D_E_L_E_T_ = ' ' AND JBO_CODCUR IN ("+AcFilSeg("JAH_CODIGO")+" )" )
//JA4 - Locais x Predios
If lUnidade
	ACSetFil( "JA4" , "JA4_FILIAL = '"+xFilial("JA4")+"' AND D_E_L_E_T_ = ' ' AND JA4_CODLOC IN ( SELECT JHD_UNIDAD FROM "+RetSqlName("JHD")+" JHD "+" WHERE JHD_FILIAL = '"+xFilial("JHD")+"' AND D_E_L_E_T_ = ' ' AND JA4_CODLOC = JHD_UNIDAD AND JHD_CODSEG IN ("+cSegmentos+") )" )
EndIf
//JA5 - Locais x Predios x Salas
If lUnidade
	ACSetFil( "JA5" , "JA5_FILIAL = '"+xFilial("JA5")+"' AND D_E_L_E_T_ = ' ' AND JA5_CODLOC IN ( SELECT JHD_UNIDAD FROM "+RetSqlName("JHD")+" JHD "+" WHERE JHD_FILIAL = '"+xFilial("JHD")+"' AND D_E_L_E_T_ = ' ' AND JA5_CODLOC = JHD_UNIDAD AND JHD_CODSEG IN ("+cSegmentos+") )" )
EndIf
//JAG - Cadastro de Areas
If lArea
	ACSetFil( "JAG" , "JAG_FILIAL = '"+xFilial("JAG")+"' AND D_E_L_E_T_ = ' ' AND JAG_CODIGO IN ( SELECT JHD_AREA FROM "+RetSqlName("JHD")+" JHD "+" WHERE JHD_FILIAL = '"+xFilial("JHD")+"' AND D_E_L_E_T_ = ' ' AND JAG_CODIGO = JHD_AREA AND JHD_CODSEG IN ("+cSegmentos+") )" )
EndIf
//JBD - Itens do Cadastro de Horarios
If lTurno
	ACSetFil( "JBD" , "JBD_FILIAL = '"+xFilial("JBD")+"' AND D_E_L_E_T_ = ' ' AND JBD_TURNO IN ( SELECT JHD_TURNO FROM "+RetSqlName("JHD")+" JHD "+" WHERE JHD_FILIAL = '"+xFilial("JHD")+"' AND D_E_L_E_T_ = ' ' AND JBD_TURNO = JHD_TURNO AND JHD_CODSEG IN ("+cSegmentos+") )" )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³PE utilizado para adicionar filtros de tabelas de usuários³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock( "ACINSVIS" )
	aFiltUsr := ExecBlock( "ACINSVIS", .F. , .F., { aFiltros, cFiltCV, cFiltCP } )
	If Type(aFiltUsr) == "A"
		For nFor := 1 To Len(aFiltUsr)
			AcSetFil( aFiltUsr[nFor,1] , aFiltUsr[nFor,2] )
		Next nFor
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Somente na interface MDI preciso salvar as variaveis estaticas com os novos comandos pois a cada entrada de   |
//|menu o sistema abria a tela de selecao de segmentos por perder tais variaveis de memoria                      |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FindFunction("SetThreadValue")
	SetThreadValue ( "aFiltros" , Array2Strx(aFiltros) )
EndIf
Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AcSetFil  ºAutora ³Solange Zanardi     º Data ³ 04/Nov/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza o array que armazena as tabelas com seus respecti- º±±
±±º          ³vos filtros.                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Controle de visibilidade                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AcSetFil( cAlias, cFiltro )
Local nPos := Ascan( aFiltros, {|x| x[1] == cAlias } )		//Posicao onde se encontra o alias da array aFiltros

If nPos == 0
	aAdd( aFiltros, {cAlias, cFiltro} )
Else
	aFiltros[nPos,2] := cFiltro
Endif

Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AcFilSeg  ºAutora ³Solange Zanardi     º Data ³ 04/Nov/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera o filtro principal a ser utilizado em quase todas as   º±±
±±º          ³tabelas de acordo com o cadastro de Segmentos               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Controle de visibilidade                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AcFilSeg( cCampo , cTipo )
Local cParVisib		:= GetNewPar( "MV_ACVISIB", "222222" )  //Parametro que controla a regra da visibilidade
Local lCurso		:= Subs( cParVisib, 2, 1 ) == "1"       //Indica se utiliza o curso padrao para controle de visibilidade
Local lUnidade		:= Subs( cParVisib, 3, 1 ) == "1"		//Indica se utiliza a unidade para controle de visibilidade
Local lTurno		:= Subs( cParVisib, 4, 1 ) == "1"		//Indica se utiliza o turno para controle de visibilidade
Local lGrupo		:= Subs( cParVisib, 5, 1 ) == "1"		//Indica se utiliza o grupo para controle de visibilidade
Local lArea			:= Subs( cParVisib, 6, 1 ) == "1"		//Indica se utiliza a área para controle de visibilidade
Local cSegmentos	:= " "									//Variavel com os segmentos a serem utilizados
Local cSubQuery		:= " "									//Variavel que armazena a SubQuery a ser somada com a query do sistema

Default cCampo		:= "JAH_CURSO"							//Curso Vigente e a informação default de utilização
Default cTipo		:= "1"									//Tipo de filtro a ser efetuado nos segmentos selecionados

If cTipo == "1" 	//Filtrar somente os segmentos selecionados pelo usuário
aEval( aSegmentos, {|x| cSegmentos += "'"+x[1]+"'," } )
cSegmentos := Left( cSegmentos, Len(cSegmentos) -1 )
ElseIf cTipo == "2"	//Filtrar todos os segmentos nos quais o usuário possui acesso de manutenção mesmo os não selecionados no login
	aEval( aSegManute, {|x| cSegmentos += "'"+x[1]+"'," } )
	cSegmentos := Left( cSegmentos, Len(cSegmentos) -1 )
ElseIf cTipo == "3"	//Filtrar todos os segmentos nos quais o usuário possui acesso de manutenção ou movimentacao mesmo os não selecionados no login
	aEval( aSegManMov, {|x| cSegmentos += "'"+x[1]+"'," } )
	cSegmentos := Left( cSegmentos, Len(cSegmentos) -1 )
EndIf

If !Empty(cSegmentos)

	cSubQuery := "SELECT DISTINCT "+cCampo
	cSubQuery += " FROM "
	cSubQuery += RetSQLName("JAH") + " JAH, "
	cSubQuery += RetSQLName("JAF") + " JAF, "
	cSubQuery += RetSQLName("JHD") + " JHD "
	cSubQuery += "WHERE JAH_FILIAL = '"+ xFilial("JAH") + "' AND JAH.D_E_L_E_T_ = ' '"
	cSubQuery += " AND JAF_FILIAL = '" + xFilial("JAF") + "' AND JAF.D_E_L_E_T_ = ' '"
	cSubQuery += " AND JHD_FILIAL = '" + xFilial("JHD") + "' AND JHD.D_E_L_E_T_ = ' '"
	cSubQuery += " AND JAH_CURSO  = JAF_COD"
	cSubQuery += " AND JAH_VERSAO = JAF_VERSAO"
	cSubQuery += " AND JHD_CODSEG IN ("+ AllTrim(cSegmentos) + ") "
	
	If lCurso
		cSubQuery += " AND JAH_CURSO = JHD_CURSO "
	EndIf
	
	If lUnidade
		cSubQuery += " AND JAH_UNIDAD = JHD_UNIDAD "
	EndIf
	
	If lTurno
		cSubQuery += " AND JAH_TURNO = JHD_TURNO "
	EndIf
	
	If lGrupo
		cSubQuery += " AND JAH_GRUPO = JHD_GRUPO "
	EndIf
	
	If lArea
		cSubQuery += " AND JAF_AREA = JHD_AREA "
	EndIf
	
EndIf

Return(cSubQuery)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AcRetSeg  ºAutora ³Solange Zanardi     º Data ³ 04/Nov/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna uma array com os segmentos do usuario               º±±
±±º          ³Veja a descricao do parametro cTipo                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Controle de visibilidade                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AcRetSeg(cTipo)
Local aSegs := {}       //Array com segmentos para retorno a outras funções

Default cTipo := "1"	//1-Retorna os segmentos marcados pelo usuario 2-Retorna os segmentos que o usuario possui acesso de manutencao 3-Retorna os segmentos que o usuario possui acesso de manutencao e movimentacao	

If cTipo == "1"			//Array com os segmentos selecionados pelo usuário
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Somente na interface MDI preciso resgatar as variaveis statics com os novos comandos pois a cada entrada de   |
	//|menu o sistema abria a tela de selecao de segmentos por perder tais variaveis de memoria                      |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If FindFunction("GetThreadValue") .And. GetThreadValue("aSegmentos") <> NIL
		aSegs := aClone(Str2Arrayx(GetThreadValue("aSegmentos")))
	Else
		aSegs := aClone(aSegmentos)
	EndIf
ElseIf cTipo == "2"		//Array com todos os segmentos onde o usuário possui acesso de manutenção mesmo os nao marcados no login
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Somente na interface MDI preciso resgatar as variaveis statics com os novos comandos pois a cada entrada de   |
	//|menu o sistema abria a tela de selecao de segmentos por perder tais variaveis de memoria                      |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If FindFunction("GetThreadValue") .And. GetThreadValue("aSegManute") <> NIL
		aSegs := aClone(Str2Arrayx(GetThreadValue("aSegManute")))
	Else
		aSegs := aClone(aSegManute)
	EndIf
ElseIf cTipo == "3"		//Array com todos os segmentos onde o usuário possui acesso de manutenção ou movimentação mesmo os nao marcados no login
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Somente na interface MDI preciso resgatar as variaveis statics com os novos comandos pois a cada entrada de   |
	//|menu o sistema abria a tela de selecao de segmentos por perder tais variaveis de memoria                      |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If FindFunction("GetThreadValue") .And. GetThreadValue("aSegManMov") <> NIL
		aSegs := aClone(Str2Arrayx(GetThreadValue("aSegManMov")))
	Else
		aSegs := aClone(aSegManMov)
	EndIf
EndIf

Return(aSegs)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AcAtuSeg  ºAutora ³Solange Zanardi     º Data ³ 04/Nov/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza a array com os dados selecionados pelo usuario na  º±±
±±º          ³tela Selecao de Segmentos                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Controle de visibilidade                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AcAtuSeg(aSegs)
Local cDescSeg	:= ""	//Descricao dos Segmentos para Aparecer na Barra Inferior da Tela

Default aSegs := {} 	//Array com os novos dados selecionados pelo usuario 	

If Len(aSegs) > 0 .And. Ascan( aSegs , {|x|  x[3] == "1" }  ) > 0
	aSegmentos := {}
	aEval( aSegs, {|x| If(x[3]=="1",Aadd(aSegmentos,x),NIL) } )
EndIf

If FindFunction("SetThreadValue")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Somente na interface MDI preciso salvar as variaveis estaticas com os novos comandos pois a cada entrada de   |
	//|menu o sistema abria a tela de selecao de segmentos por perder tais variaveis de memoria                      |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SetThreadValue ( "aSegmentos" , Array2Strx(aSegmentos) )
EndIf

aEval( aSegmentos, {|x| cDescSeg += " "+x[2]+" " } )

/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³O Titulo foi retirado temporariamente até que a tecnologia disponibilize um novo local para tal exibição³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If At(" - "+STR0110,oMainWnd:cTitle) > 0
	oMainWnd:cTitle := SubStr(oMainWnd:cTitle,1,At(" - "+STR0110,oMainWnd:cTitle))
EndIf
oMainWnd:cTitle := oMainWnd:cTitle + If(!Empty(cDescSeg)," - "+STR0110+": "+cDescSeg,"")	//Segmento(s)
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se a rotina for acionada pela seleção de segmentos atualizar os filtros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If AllTrim(FunName()) == "ACAM060"
	AcMonFil()  
EndIf	

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AcRetFil  ºAutora ³Solange Zanardi     º Data ³ 28/Nov/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao utilizada para a leitura da array aFiltros por outrasº±±
±±º          ³rotinas do sistema                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Controle de visibilidade                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AcRetFil()
Local aRet 	:= {}											//Recebe o conteudo da array aFiltros

aRet := aClone(aFiltros)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se a variável statica foi perdida na interface MDI preciso recuperá-la³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aRet) == 0 .And. FindFunction("GetThreadValue") .And. GetThreadValue("aFiltros") <> NIL
 	aRet 	 := aClone(Str2Arrayx(GetThreadValue("aFiltros")))
 	aFiltros := aClone(aRet)
EndIf 	

Return(aRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AcSXBFil  ºAutora ³Solange Zanardi     º Data ³ 30/Nov/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao utilizada p/ geracao de filtros no SXB devido ao con-º±±
±±º          ³trole de visibilidade. Dados referente a processo seletivo  º±±
±±º          ³nao necessitam ser filtrados.                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Dicionario de Dados - SXB                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AcSXBFil(cSXBAlias,cSXBCons)
Local cFilVis 	:= ""                                       //Filtro da Visibilidade
Local cFilSXB 	:= ""                                       //Novo Filtro do SXB
Local cFilArr	:= ""										//Expressao de filtro do SXB transformada em @Filtro
Local cFilPad	:= ""										//Filtro padrao do SXB sem utilizacao de @Filtro
Local cParVisib	:= GetNewPar( "MV_ACVISIB", "222222" )  	//Parametro que controla a regra da visibilidade
Local lFilPad	:= .F.										//Em alguns casos continuaremos utilizando o filtro padrao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procura por algum filtro utilizado na MBrowse no controle de visibilidade³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFilVis := AcGetFil(cSXBAlias)

If cSXBCons == "J03" 		//JAF Cursos Padrao
	cFilPad := "JAF->JAF_ATIVO == '1'"
	cFilArr := "JAF_ATIVO = '1'"
	cFilSXB := If(!Empty(cFilVis),cFilVis+" AND "+cFilArr,cFilArr)
ElseIf cSXBCons == "J05"	//JAF Cursos 
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")
ElseIf cSXBCons == "J07" 	//JA5 Local x Predio x Sala 
	cFilPad := "ACA280FIL()"

	If FunName() == "ACAA180"
		cFilArr := cSXBAlias+"_CODLOC = '"+GDFieldGet("JBL_CODLOC")+"' "
		If "ANDAR"$ReadVar()
			cFilArr += " AND "+cSXBAlias+"_CODPRE = "+GDFieldGet("JBL_CODPRE")+"' "
		EndIf
	ElseIf FunName() == "ACAA280"
		cFilArr := cSXBAlias+"_CODLOC = '"+GDFieldGet("JBO_CODLOC")+"' "
		If "ANDAR"$ReadVar()
			cFilArr += " AND "+cSXBAlias+"_CODPRE = "+GDFieldGet("JBO_CODPRE")+"' "
		EndIf
	Else
		lFilPad	:= .T.
	EndIf	
	cFilSXB := If(!Empty(cFilVis),cFilVis+" AND "+cFilArr,cFilArr)
ElseIf cSXBCons == "J09" 	//SRA Funcionarios
	cFilArr := AC560Fil()
	cFilSXB := If(!Empty(cFilVis),cFilVis+" AND "+cFilArr,cFilArr)
ElseIf cSXBCons == "J0A" 	//JA3 Locais 
	cFilPad := 'Posicione("JA9",5,xFilial("JA9")+M->JA1_PROSEL+JA3->JA3_CODLOC,"JA9_CODLOC")==JA3->JA3_CODLOC'
	cFilArr := "JA3_CODLOC = '"+Posicione("JA9",5,xFilial("JA9")+M->JA1_PROSEL+JA3->JA3_CODLOC,"JA9_CODLOC")+"'" 
	cFilSXB := If(!Empty(cFilVis),cFilVis+" AND "+cFilArr,cFilArr)
ElseIf cSXBCons == "J11" 	//JA2 Alunos
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")
ElseIf cSXBCons == "J12" 	//JAS Disciplinas
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")
ElseIf cSXBCons == "J13" 	//JAF Cursos
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")
ElseIf cSXBCons == "J14" 	//JBO Turmas 
	cFilPad := 'JBO->JBO_CODCUR==JAR->JAR_CODCUR .and. JBO->JBO_PERLET==JAR->JAR_PERLET'
	cFilArr := "JBO_CODCUR = '"+JAR->JAR_CODCUR+"' AND JBO_PERLET = '"+JAR->JAR_PERLET+"'"
	cFilSXB := If(!Empty(cFilVis),cFilVis+" AND "+cFilArr,cFilArr)
ElseIf cSXBCons == "J15" 	//JCR Externos
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")
ElseIf cSXBCons == "J16" 	//JAE Disciplinas
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")
ElseIf cSXBCons == "J1B" 	//JBE Cursos x Aluno
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")	
ElseIf cSXBCons == "J1D" 	//JBQ Curso x avaliacoes
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")	
ElseIf cSXBCons == "J1E" 	//JC7 Disciplinas x Curso
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")	
ElseIf cSXBCons == "J1F" 	//JAR Cursos
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")
ElseIf cSXBCons == "J1G" 	//JBK Turmas 
	cFilPad := 'JBK->JBK_CODCUR==M->JCS_CURSO .and. JBK->JBK_PERLET==M->JCS_SERIE '
	cFilArr := "JBK_CODCUR = '"+M->JCS_CURSO+"' AND JBK_PERLET = '"+M->JCS_SERIE+"' "
	If !ExistBlock("AC670JBK") .or. ExecBlock("AC670JBK", .F., .F., )
		cFilPad += ' .and. JBK->JBK_ATIVO == "1"'
		cFilArr += " AND JBK_ATIVO = '1'"
	EndIf	
	cFilSXB := If(!Empty(cFilVis),cFilVis+" AND "+cFilArr,cFilArr)
ElseIf cSXBCons == "J1H" 	//JBE Cursos Anteriores
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")	
ElseIf cSXBCons == "J1J" 	//JBE Cursos do Aluno 
	cFilPad := 'JBE->JBE_NUMRA== M->JA2_NUMRA .and. JBE->JBE_ATIVO $ "1/2"
	cFilArr := "JBE_NUMRA = '"+M->JA2_NUMRA+ "' AND JBE_ATIVO in ('2', '1') "
	cFilSXB := If(!Empty(cFilVis),cFilVis+" AND "+cFilArr,cFilArr)
ElseIf cSXBCons == "J1L" 	//JDA Atividades
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")	
ElseIf cSXBCons == "J1N" 	//JDA Atividades
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")	
ElseIf cSXBCons == "J1O" 	//JAS Disciplinas x Cursos
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")
ElseIf cSXBCons == "J1P" 	//JDA Atividades
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")
ElseIf cSXBCons == "J1Z" 	//JAY Curso X Grade Curricular
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")	
ElseIf cSXBCons == "J20" 	//JAF Cursos
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")
ElseIf cSXBCons == "J21" 	//JAR Curso x Periodo Let. 
	cFilPad := 'U_SEC0021B()'
	cFilArr := "JAR_CODCUR IN (SELECT JBK_CODCUR FROM "+RetSqlName("JBK")+" JBK WHERE JBK_FILIAL = '"+xFilial("JBK")+"' AND D_E_L_E_T_ = ' ' AND JBK_CODCUR = JAR_CODCUR AND JBK_PERLET = JAR_PERLET AND JBK_HABILI = JAR_HABILI AND JBK_ATIVO = '1')"
	cFilSXB := "JAR_CODCUR = '"+M->JBH_SCP12+"' AND " + If(!Empty(cFilVis),cFilVis+" AND "+cFilArr,cFilArr)
ElseIf cSXBCons == "J22" 	//JBE Cursos x Aluno 
	cFilPad := 'JBE->JBE_NUMRA==M->JBU_NUMRA'
	cFilArr := "JBE_NUMRA = '"+M->JBU_NUMRA+"'"
	cFilSXB := If(!Empty(cFilVis),cFilVis+" AND "+cFilArr,cFilArr)
ElseIf cSXBCons == "J23" 	//JBE Cursos x Aluno
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")	
ElseIf cSXBCons == "J24" 	//JBK Cursos 
	cFilPad := 'U_SEC0021A()'
	cFilArr := "JBK_ATIVO = '1' AND JBK_CODCUR <> '"+M->JBH_SCP01+"' " 
	cFilArr += " AND JBK_CODCUR NOT IN (SELECT JBE_CODCUR FROM "+RetSQLName("JBE")+" JBE WHERE JBE_FILIAL = '"+xFilial("JBE")+"' AND D_E_L_E_T_ = ' ' AND JBE_NUMRA  = '"+M->JBH_CODIDE+"' AND JBE_CODCUR = JBK_CODCUR AND JBE_ATIVO = '1')"
	cFilArr += " AND JBK_CODCUR     IN (SELECT JAH_CODIGO FROM "+RetSQLName("JAH")+" JAH WHERE JAH_FILIAL = '"+xFilial("JAH")+"' AND D_E_L_E_T_ = ' ' AND JAH_UNIDAD = '"+M->JBH_SCP10+ "' AND JAH_CODIGO = JBK_CODCUR )"
	cFilSXB := If(!Empty(cFilVis),cFilVis+" AND "+cFilArr,cFilArr)
ElseIf cSXBCons == "J25" 	//JA3 Locais 
	cFilPad := 'U_SEC0018A()'
	cFilArr := "JA3_CODLOC <> '"+Posicione( "JAH", 1, xFilial("JAH") + M->JBH_SCP01, "JAH_UNIDAD" )+"'"
	cFilSXB := If(!Empty(cFilVis),cFilVis+" AND "+cFilArr,cFilArr)
ElseIf cSXBCons == "J26" 	//JAH Cursos 
	cFilPad := 'Posicione("JBK",1,xFilial("JBK")+JAH->JAH_CODIGO+M->JBH_SCP03+M->JBH_SCP04,"JBK_ATIVO") == "1" .And. JAH->JAH_UNIDAD == M->JBH_SCP11 .And. JAH->JAH_CURSO == M->JBH_SCP10'
	cFilArr := "JAH_UNIDAD = '"+M->JBH_SCP11+"' AND JAH_CURSO = '"+M->JBH_SCP10+"' AND "+;
			   "JAH_CODIGO IN (SELECT JBK_CODCUR FROM "+RetSqlName("JBK")+" JBK WHERE JBK_FILIAL = '"+xFilial("JBK")+"' AND D_E_L_E_T_ = ' ' AND JBK_CODCUR = JAH_CODIGO AND JBK_PERLET = '"+M->JBH_SCP03+"' AND JBK_HABILI = '"+M->JBH_SCP04+"' AND JBK_ATIVO = '1')"
	cFilSXB := If(!Empty(cFilVis),cFilVis+" AND "+cFilArr,cFilArr)
ElseIf cSXBCons == "J27" 	//JBK Cursos 
	cFilPad := 'JBK->( JBK_CODCUR == M->JBH_SCP01 .and. JBK_PERLET == M->JBH_SCP03 .and. JBK_HABILI == M->JBH_SCP04 .And. JBK_ATIVO == "1" ) .and. JBK->JBK_TURMA # M->JBH_SCP06'
	cFilArr := " JBK_CODCUR = '"+M->JBH_SCP01+"' AND JBK_PERLET = '"+M->JBH_SCP03+"' AND JBK_HABILI = '"+M->JBH_SCP04+"' AND JBK_ATIVO = '1' AND  JBK_TURMA <> '"+M->JBH_SCP06+"'"
	cFilSXB := If(!Empty(cFilVis),cFilVis+" AND "+cFilArr,cFilArr)
ElseIf cSXBCons == "J28" 	//JAH Cursos 
	cFilPad := 'JAH->JAH_STATUS == "1" .And. JAH->JAH_CODIGO # M->JBH_SCP01 .And. JAH->(JAH_CURSO+JAH_UNIDAD+JAH_TURNO) == M->(padr(JBH_SCP10, TAMSX3("JAH_CURSO")[1])+JBH_SCP11+JBH_SCP12) .And. Posicione("JBK",1,xFilial("JBK")+JAH->JAH_CODIGO+M->JBH_SCP03+M->JBH_SCP04,"JBK_ATIVO")=="1"'
	cFilPad += ' .And. Posicione("JAR",1,xFilial("JAR")+JAH->JAH_CODIGO+M->JBH_SCP03+M->JBH_SCP04,"JAR_ANOLET") == M->JBH_SCP07 '
	cFilPad += ' .And. Posicione("JAR",1,xFilial("JAR")+JAH->JAH_CODIGO+M->JBH_SCP03+M->JBH_SCP04,"JAR_PERIOD") == M->JBH_SCP08 '	
	cFilArr := " JAH_STATUS = '1' AND JAH_CODIGO <> '"+M->JBH_SCP01+"' AND JAH_CURSO = '"+padr(M->JBH_SCP10,TAMSX3("JAH_CURSO")[1])+"' AND JAH_UNIDAD = '"+M->JBH_SCP11+"' AND JAH_TURNO = '"+M->JBH_SCP12+"' AND "+;
			   " JAH_CODIGO IN (SELECT JBK_CODCUR FROM "+RetSqlName("JBK")+" JBK WHERE JBK_FILIAL = '"+xFilial("JBK")+"' AND D_E_L_E_T_ = ' ' AND JBK_CODCUR = JAH_CODIGO AND JBK_PERLET = '"+M->JBH_SCP03+"' AND JBK_HABILI = '"+M->JBH_SCP04+"' AND JBK_ATIVO = '1')" +;
			   " AND JAH_CODIGO IN ( SELECT JAR_CODCUR FROM "+RetSqlName("JAR")+ " JAR WHERE JAR_FILIAL = '"+xFilial("JAR")+"' AND D_E_L_E_T_ = ' ' AND JAR_CODCUR = JAH_CODIGO AND JAR_PERLET = '"+M->JBH_SCP03+"' AND JAR_HABILI = '"+M->JBH_SCP04 + "' "+;
			   " AND JAR_ANOLET = '" + M->JBH_SCP07 + "' AND JAR_PERIOD ='" + M->JBH_SCP08 +"' )"
	cFilSXB := If(!Empty(cFilVis),cFilVis+" AND "+cFilArr,cFilArr)
ElseIf cSXBCons == "J2C" 	//JBO Turmas
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")	
ElseIf cSXBCons == "J30" 	//JAS Curso Vig. x Discip. 
	cFilPad := 'JAS->JAS_CODCUR == M->JCG_CODCUR .And. JAS->JAS_PERLET == M->JCG_PERLET'
	cFilArr := "JAS_CODCUR = '"+M->JCG_CODCUR+"' AND JAS_PERLET = '"+M->JCG_PERLET+"'"
	cFilSXB := If(!Empty(cFilVis),cFilVis+" AND "+cFilArr,cFilArr)
ElseIf cSXBCons == "J32" 	//JAE Disciplinas
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")
ElseIf cSXBCons == "J33" 	//JAS Discip. x Per.Letivo
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")							
ElseIf cSXBCons == "J34" 	//JBE Cursos x Aluno
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")	
ElseIf cSXBCons == "J35" 	//JBE Cursos x Aluno	
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")	
ElseIf cSXBCons == "J36" 	//JBE Alunos 
	cFilPad := 'U_SEC0020b()'
	cFilArr := "JBE_NUMRA <> '"+M->JBH_CODIDE+"' AND JBE_ATIVO = '1' AMD JBE_CODCUR = '"+M->JBH_SCP01+"' AND JBE_PERLET = '"+M->JBH_SCP03+"' AND JBE_HABILI = '"+M->JBH_SCP04+"' AND JBE_TURMA <> '"+M->JBH_SCP06+"'"
	cFilSXB := If(!Empty(cFilVis),cFilVis+" AND "+cFilArr,cFilArr)
ElseIf cSXBCons == "J37" 	//JAF Cursos 
	cFilPad := 'U_SEC0011h()'
	cFilArr := "JAF_COD IN ("
	cFilArr += " SELECT JAH_CURSO FROM  "+RetSqlName("JAH")+" JAH WHERE JAH_FILIAL = '"+xFilial("JAH")+"' AND JAH_STATUS = '1' AND JAH_CURSO = JAF_COD AND JAH_VERSAO = JAF_VERSAO  AND JAH_CODIGO IN (" 
	cFilArr += " SELECT JBK_CODCUR FROM "+RetSqlName("JBK")+" JBK WHERE JBK_FILIAL = '"+xFilial("JBK")+"' AND JBK_CODCUR = JAH_CODIGO AND JBK_ATIVO = '1' AND D_E_L_E_T_ <> '*') AND D_E_L_E_T_ <> '*' ) AND D_E_L_E_T_ <> '*' "
	cFilArr += " ORDER BY JAF_COD"
	cFilSXB := If(!Empty(cFilVis),cFilVis+" AND "+cFilArr,cFilArr)
ElseIf cSXBCons == "J38" 	//JAH Locais 
	cFilPad := 'JAH->( JAH_CURSO == @#M->JBH_SCP01 .and. JAH_VERSAO == @#M->JBH_SCP03 .and. JAH_STATUS == "1")'
	cFilArr := "JAH_CURSO = '"+M->JBH_SCP01+"' AND JAH_VERSAO = '"+M->JBH_SCP03+"' AND JAH_STATUS = '1'"
	cFilSXB := If(!Empty(cFilVis),cFilVis+" AND "+cFilArr,cFilArr)
ElseIf cSXBCons == "J39" 	//JAH Turnos 
	cFilPad := 'JAH->( JAH_CURSO == @#M->JBH_SCP01 .and. JAH_VERSAO == @#M->JBH_SCP03 .and. JAH_STATUS == "1" .and. JAH_UNIDAD == @#M->JBH_SCP07 )'
	cFilArr := "JAH_CURSO = '"+M->JBH_SCP01+"' AND JAH_VERSAO = '"+M->JBH_SCP03+"' AND JAH_STATUS = '1' AND JAH_UNIDAD = '"+M->JBH_SCP07+"'"
	cFilSXB := If(!Empty(cFilVis),cFilVis+" AND "+cFilArr,cFilArr)
ElseIf cSXBCons == "J40" 	//JBE Alunos 
	cFilPad := 'U_SEC0017d()'
	cFilArr := "JBE_NUMRA <> '"+M->JBH_CODIDE+"' AND JBE_ATIVO = '1' AMD JBE_CODCUR = '"+M->JBH_SCP14+"' AND JBE_PERLET = '"+M->JBH_SCP16+"' AND JBE_HABILI = '"+M->JBH_SCP17+"' AND JBE_TURMA = '"+M->JBH_SCP19+"'"
	cFilSXB := If(!Empty(cFilVis),cFilVis+" AND "+cFilArr,cFilArr)
ElseIf cSXBCons == "J41" 	//JBQ Curso x avaliacoes
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")	
ElseIf cSXBCons == "J42" 	//JAH Curso Vigente 
	cFilPad := 'Aca670Filtro()'                                                                                                                                                                                                                                            
	cFilArr := "JAH_CURSO = '"+JCS->JCS_CURPAD+"' AND JAH_VERSAO = '"+JCS->JCS_VERSAO+"' AND JAH_CODIGO IN ( SELECT JBK_CODCUR FROM "+RetSqlName("JBK")+" JBK WHERE JBK_FILIAL = '"+xFilial("JBK")+"' AND D_E_L_E_T_ = ' ' AND JBK_CODCUR = JAH_CODIGO AND JBK_ATIVO = '1' ) )"
	cFilSXB := If(!Empty(cFilVis),cFilVis+" AND "+cFilArr,cFilArr)
ElseIf cSXBCons == "J43" 	//JBJ Departamentos
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")
ElseIf cSXBCons == "J44" 	//JA3 Locais
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")
ElseIf cSXBCons == "J45" 	//JA3 Locais 
	cFilPad := 'JA3->JA3_TIPO == "1"'
	cFilArr := "JA3_TIPO = '1'"
	cFilSXB := If(!Empty(cFilVis),cFilVis+" AND "+cFilArr,cFilArr)
ElseIf cSXBCons == "J46" 	//JA4 Predios
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")
ElseIf cSXBCons == "J47" 	//JA5 Andar x Salas
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")
ElseIf cSXBCons == "J48" 	//JA5 Local x Predio xSala
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")
ElseIf cSXBCons == "J49" 	//JBE Cursos x Aluno
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")	
ElseIf cSXBCons == "J7B" 	//JAY Curso X Grade Curricular
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")	
ElseIf cSXBCons == "JA2" 	//JA2 Alunos
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")
ElseIf cSXBCons == "JA3" 	//JA3 Locais 
	cFilPad := 'JA3->JA3_TIPO == "1"'
	cFilArr := "JA3_TIPO = '1'"
	cFilSXB := If(!Empty(cFilVis),cFilVis+" AND "+cFilArr,cFilArr)
ElseIf cSXBCons == "JA4" 	//JA4 Predios
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")
ElseIf cSXBCons == "JA5" 	//JA5 Loc. x Pred. x Salas
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")
ElseIf cSXBCons == "JAC" 	//JAE Disciplinas
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")
ElseIf cSXBCons == "JAE" 	//JAE Disciplinas
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")
ElseIf cSXBCons == "JAF" 	//JAF Cursos
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")
ElseIf cSXBCons == "JAG" 	//JAG Area de Conhecimento
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")
ElseIf cSXBCons == "JAH" 	//JAH Curso Vigente
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")
ElseIf cSXBCons == "JAK" 	//JAK Grupo de Documentos
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")
ElseIf cSXBCons == "JAN" 	//JA2 Alunos
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")
ElseIf cSXBCons == "JAR" 	//JA2 Alunos
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")
ElseIf cSXBCons == "JAS" 	//JA5 Salas
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")
ElseIf cSXBCons == "JBD" 	//JBD Cadastro de Horarios 
	cFilPad := 'JBD->JBD_TURNO == M->JBK_TURNO'
	cFilArr := "JBD_TURNO = '"+M->JBK_TURNO+"'"
	cFilSXB := If(!Empty(cFilVis),cFilVis+" AND "+cFilArr,cFilArr)
ElseIf cSXBCons == "JBH" 	//JBH Requerimentos
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")
ElseIf cSXBCons == "JBJ" 	//JBJ Departamentos
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")
ElseIf cSXBCons == "JBK" 	//JBK Grade de Aulas
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")
ElseIf cSXBCons == "JBL" 	//JBL Itens Grade de Aulas
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")	
ElseIf cSXBCons == "JBO" 	//JBO Cursos x Salas
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")	
ElseIf cSXBCons == "JBQ" 	//JBQ Curso x avaliacoes
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")
ElseIf cSXBCons == "JBW" 	//SRA Professores
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")
ElseIf cSXBCons == "JC8" 	//JC8 Grp. de Equivalencia
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")
ElseIf cSXBCons == "JCS" 	//JBO Cursos x Salas
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")	
ElseIf cSXBCons == "JGD" 	//JAS Discip. x Per.Letivo  
	cFilPad := 'JAS->JAS_CODCUR+JAS->JAS_PERLET+JAS->JAS_HABILI == M->JAT_CODCUR+M->JAT_PERLET+M->JAT_HABILI'
	cFilArr := "JAS_CODCUR ='"+M->JAT_CODCUR+"' AND JAS_PERLET = '"+M->JAT_PERLET+"' JAS_HABILI = '"+M->JAT_HABILI+"'"
	cFilSXB := If(!Empty(cFilVis),cFilVis+" AND "+cFilArr,cFilArr)
ElseIf cSXBCons == "JLB" 	//JBL Itens Grade de Aulas
	cFilSXB := If(!Empty(cFilVis),cFilVis,"")
ElseIf cSXBCons == "JLC" 	//JBE Alocacao Curso 
	cFilPad := 'JBE->JBE_NUMRA == M->JA2_NUMRA .And. JBE->JBE_ATIVO == "1"'
	cFilArr := "JBE_NUMRA = '"+M->JA2_NUMRA+"' AND JBE_ATIVO = '1'"
	cFilSXB := If(!Empty(cFilVis),cFilVis+" AND "+cFilArr,cFilArr)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o parametro de visibilidade estiver acionado chamar o @Filtro³
//³Caso contrario chamar o filtro convencional                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SubStr(cParVisib,1,1) == "1" .And. !lFilPad .And. FunName() <> "ACAM050"
	cFilSXB := If(!Empty(cFilSXB),"@"+cFilSXB,"")
Else
	cFilSXB	:= cFilPad
EndIf	

Return(cFilSXB)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AcGetSeg  ºAutora ³Solange Zanardi     º Data ³ 30/Nov/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o filtro utilizado pela visibilidade                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³AcaxFun                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AcGetFil( cAlias )
Local nPos 		:= Ascan( aFiltros, {|x| x[1] == cAlias } )		//Posicao onde se encontra o alias da array aFiltros
Local cFiltro   := ""

If nPos > 0
	cFiltro := aFiltros[nPos,2]
Endif

Return(cFiltro)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACParseIn ºAutor  ³Rafael e Solange    º Data ³  12/02/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Converte uma string usada em uma expressao contido ($) em   º±±
±±º          ³uma lista de clausula Select IN de SQL.                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACParseIn( cParse, nTick )
Local i
Local cRet	:= ""

Default nTick := 1

for i := 1 to len( cParse )
	cRet += "'"+Subs( cParse, i*nTick, nTick )+"',"
next i

cRet := Left(cRet,Len(cRet)-1)
Return cRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACTranManu  ³ Autor ³ Denis D. Almeida   ³ Data ³ 09/11/05   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Chama da funcao que processa a transferencia Manualmente     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gestao Educacional                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACTranManu( cNumRA, cCurOri, cPerOri, cHabOri, cTurOri, cCurDes, cPerDes, cHabDes, cTurDes, lTemGrade, cTpTrans, lPermuta, cNumReq, lOnlyLoc, cOutCur, cOutPer, cOutHab, cOutTur, cAnalise, cTipoOper,lMoviment1 )
Local lRet
Processa( { ||	lRet := ACTranGer( cNumRA, cCurOri, cPerOri, cHabOri, cTurOri, cCurDes, cPerDes, cHabDes, cTurDes, lTemGrade, cTpTrans, lPermuta, cNumReq, lOnlyLoc, cOutCur, cOutPer, cOutHab, cOutTur, cAnalise, cTipoOper,lMoviment1 ) } )
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACTranManu  ³ Autor ³ Denis D. Almeida   ³ Data ³ 09/11/05   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Chama da funcao que processa a transferencia Manualmente     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gestao Educacional                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACTranGer( cNumRA, cCurOri, cPerOri, cHabOri, cTurOri, cCurDes, cPerDes, cHabDes, cTurDes, lTemGrade, cTpTrans, lPermuta, cNumReq, lOnlyLoc, cOutCur, cOutPer, cOutHab, cOutTur, cAnalise, cTipoOper,lMoviment1 )
Local nA
Local cBoleto						// Meses que foram gerados boletos
Local cDia			 				// 1o. dia de pagamento do boleto (maximo de desconto)
Local cGerado          			    // Posicao do JBE_BOLETO para o mes atual
Local cTipo	  						// Tipo de curso do aluno, 1=Regular;2=Somente Dependencia;3=Regular-Acao Judicial
Local nDiscip
Local nInd
Local nPerUlt
Local aDiscip
Local aArea		:= GetArea()
Local aDados	:= {}
Local lRet		:= .T.
Local lAchouJCO	:= .T.
Local cPer2, cTur2, cTur3
Local cSituacao := ""
Local cKitMat   := ""
Local dDtENC    := ctod("")
Local dDColac   := ctod("")
Local nRecno    := 0
Local nRecJC7
Local cCurPadr  := ""
Local cVersao   := ""
Local cCurAloc	:= ""
Local cPerAloc	:= ""
Local cHabAloc	:= ""
Local cTurAloc	:= ""
Local i
Local cOutCurAnt:= Space(TamSx3("JC7_OUTCUR")[1])
Local cOutPerAnt:= Space(TamSx3("JC7_OUTPER")[1])
Local cOutHabAnt:= Space(TamSx3("JC7_OUTHAB")[1])
Local cOutTurAnt:= Space(TamSx3("JC7_OUTTUR")[1])
Local lAceitAn  := .T.
Local cVersaoD  := ""
Local cPadr     := ""    
Local cQuery	:= ""
Local nQtdBol   := 0

Default lTemGrade	:= .T.
Default cTpTrans    := ""
Default lPermuta	:= .F.
Default cNumReq	    := ""
Default lOnlyLoc	:= .F.
Default cCurDes		:= ""
Default cPerDes		:= ""
Default cHabDes		:= ""
Default cTurDes		:= ""
Default cOutCur		:= ""
Default cOutPer		:= ""
Default cOutHab		:= ""
Default cOutTur		:= ""
Default cAnalise    := ""
Default cTipoOper   := "" 
Default lMoviment1  := .F.
//Nos casos onde a Habilitação de Destino encontra-se em branco 
//valida realmente a Habilitação do Período Letivo
if Empty(Alltrim(cHabDes))                   
	//Pega o Curso Padrão do Curso Destino
	cPadr := Posicione("JAH",1,xFilial("JAH")+cCurDes,"JAH_CURSO")
	
	JAF->( dbSetOrder(6) )
	JAF->( dbSeek(xFilial("JAF")+"1"+cPadr ) ) //Pegando Versão Ativa do Curso Padrão 	
	cVersaoD := JAF->JAF_VERSAO 
			
	cHabDes  := Posicione("JAW",1,xFilial("JAW")+JAF->JAF_COD+cVersaoD+cPerDes,"JAW_HABILI")
endif

If lJAHOutCur .And. Empty(cOutCur) .and. lJBOOutCur
 	If !Empty(Posicione("JBO",1,xFilial("JBO")+cCurDes+cPerDes+cHabDes+cTurDes,"JBO_OUTCUR"))
		cOutCur	:= JBO->JBO_OUTCUR
		cOutPer	:= JBO->JBO_OUTPER
		cOutHab	:= JBO->JBO_OUTHAB
		cOutTur	:= JBO->JBO_OUTTUR
	endif
EndIf
//Verifica valores disponíveis na tabela JCS
if JCS->( FieldPos("JCS_CODIGO") ) > 0 .and. !Empty(cAnalise)
	JCS->( dbSetOrder(5) )		// JCS_FILIAL+JCS_CODIGO
	JCS->( dbSeek(xFilial("JCS") + cAnalise ) )
endif
//
// Define onde sera a alocacao do aluno a partir do outcur e curdes informados
//
if JCS->( FieldPos("JCS_CODIGO") ) > 0 .and. !Empty(cAnalise)
	if JCS->( Found() )
		cCurAloc	:= JCS->JCS_CURSO
		cPerAloc	:= JCS->JCS_SERIE
		cHabAloc	:= JCS->JCS_HABILI
		cTurAloc	:= JCS->JCS_TURMA 
		
		cCurDes	:= JCS->JCS_CURSO
		cPerDes	:= JCS->JCS_SERIE
		cHabDes	:= JCS->JCS_HABILI
		cTurDes	:= JCS->JCS_TURMA
			
		if Empty(cCurAloc)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Rotina para seleção de Curso Vigente que não foi informado pelo Coordenador durante a inclusão da Análise de Grade³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lRetAna := ACSelcAnFn( cAnalise )
			if !lRetAna
				//Nos casos onde não existem Cursos Vigentes disponíveis para posterior Transferências do Aluno
				Return
			endif
		endif
	else
		cCurAloc	:= if( cCurDes+cPerDes+cHabDes+cTurDes == cOutCur+cOutPer+cOutHab+cOutTur, cCurDes, cOutCur )
		cPerAloc	:= if( cCurDes+cPerDes+cHabDes+cTurDes == cOutCur+cOutPer+cOutHab+cOutTur, cPerDes, cOutPer )
		cHabAloc	:= if( cCurDes+cPerDes+cHabDes+cTurDes == cOutCur+cOutPer+cOutHab+cOutTur, cHabDes, cOutHab )
		cTurAloc	:= if( cCurDes+cPerDes+cHabDes+cTurDes == cOutCur+cOutPer+cOutHab+cOutTur, cTurDes, cOutTur )
	endif
else
	cCurAloc	:= if( cCurDes+cPerDes+cHabDes+cTurDes == cOutCur+cOutPer+cOutHab+cOutTur, cCurDes, cOutCur )
	cPerAloc	:= if( cCurDes+cPerDes+cHabDes+cTurDes == cOutCur+cOutPer+cOutHab+cOutTur, cPerDes, cOutPer )
	cHabAloc	:= if( cCurDes+cPerDes+cHabDes+cTurDes == cOutCur+cOutPer+cOutHab+cOutTur, cHabDes, cOutHab )
	cTurAloc	:= if( cCurDes+cPerDes+cHabDes+cTurDes == cOutCur+cOutPer+cOutHab+cOutTur, cTurDes, cOutTur )
endif

if JCS->( FieldPos("JCS_ACEIAN") ) > 0 .and. !Empty(cAnalise)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existe o aceite da Análise de Grade para posterior Manutenção dos Dados³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lAceitAn := (JCS->JCS_ACEIAN == "1")
endif

ProcRegua( 7 )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe a Análise de Grade para posterior manutenção dos Dados, mesmo que a mesma não exista efetua o processamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lAceitAn
	
	If Posicione( "JBK", 1, xFilial( "JBK" ) + cCurDes + cPerDes + cHabDes + cTurDes, "JBK_ATIVO" ) == "1"
		
		If lTemGrade
			cCurPadr := Posicione( "JAH" , 1 , xFilial("JAH") + cCurDes, "JAH_CURSO" )
			cVersao  := Posicione( "JAF" , 1 , xFilial("JAF") + cCurPadr, "JAF_VERSAO" )
			
			if Empty(cNumReq) .and. !Empty(cAnalise) 
				if JCS->( FieldPos("JCS_CODIGO") ) > 0
					JCS->( dbSetOrder(5) )		// JCS_FILIAL+JCS_CODIGO
					JCS->( dbSeek(xFilial("JCS") + cAnalise ) )
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Tranaferencia de Turma³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					if cTipoOper == "301"
						if JCS->JCS_SERIE < cPerOri
							MsgAlert(STR0157) //"O Semestre Adicionado na Análise de Grade é inferior ao Semestre atual do aluno, a Transferência não será efetuada !"
							lRet := .F.
						elseif JCS->JCS_SERIE > cPerOri
							MsgAlert(STR0158) //"O Semestre indicado na Análise é superior ao Semestre de Origem do Aluno !"
							lRet := .F.
						endif
						
						if JCS->JCS_CURSO <> cCurOri
							MsgAlert(STR0159) //"O Curso de Destino (curso incluso na Análise de Grade), é diferente do Curso Vigente atual do aluno ! A gravação não será efetuada !"
							lRet := .F.
						endif
					elseif cTipoOper $ "302/303" //Transferencia de Turno e Undiade
						if JCS->JCS_CURPAD # cCurPadr
							MsgAlert(STR0160) //"O Curso Padrão existente no cadastro da Simulação da Análise de Grade difere do Curso Padrão relativo ao Curso de Origem do Aluno !"
							lRet := .F.
						endif
					endif
				endif
			elseif !Empty(cNumReq)
				JCS->( dbSetOrder(1) )		// JCS_FILIAL+JCS_NUMREQ
				JCS->( dbSeek(xFilial("JCS") + cNumReq ) )
			endif						
			cCurDes	:= JCS->JCS_CURSO
			cPerDes	:= JCS->JCS_SERIE
			cHabDes	:= JCS->JCS_HABILI
			cTurDes	:= JCS->JCS_TURMA
			
		EndIf
		
		if Empty( cCurAloc )
			cCurAloc	:= cCurDes
			cPerAloc	:= cPerDes
			cHabAloc	:= cHabDes
			cTurAloc	:= cTurDes
		endif
		
		lRet := lPermuta .or. ACTemVaga( cCurAloc, cPerAloc, cHabAloc, @cTurAloc, cNumReq )
		
		//Finalização da Análise de Grade - Manutenções efetuadas pela tela do Painel do Aluno
		if JCS->( FieldPos("JCS_STATUS") ) > 0 .and. !Empty(cAnalise)
			JCS->( RecLock("JCS",.F.) )
			JCS->JCS_STATUS := "2" // Análise Finalizada
			JCS->(MsUnlock())
		endif
		
		IncProc()
		
		If lRet
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se for transferencia de curso, desaloca aluno do curso e    ³
			//³ periodo atual.                                              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lTransfCurso := ( cCurOri # cCurDes )
			
			if cTipoOper $ "301/302/303"       //Transferencias de Turma / Turno / Unidade
				lRet := ( cPerOri # cPerDes )
				if lRet
					MsgAlert(STR0168) 
					return
				endif
				//Transferencia de Unidade
				if cTipoOper $ "302/301"
					lUnidad := Posicione("JAH",1,xFilial("JAH")+cCurOri,"JAH_UNIDAD") # Posicione("JAH",1,xFilial("JAH")+cCurDes,"JAH_UNIDAD")
					if lUnidad
						if !MsgYesNo(STR0169+Posicione("JA3",1,xFilial("JA3")+Posicione("JAH",1,xFilial("JAH")+cCurDes,"JAH_UNIDAD"), "JA3_DESLOC")+STR0170) //"A Unidade em questão "###" difere da Unidade de Origem no Curso selecionado! Deseja prosseguir com a Transferência ?"
					   		return
						endif
					endif
				endif
			endif 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se a transferencia ira gerar conflitos na grade do aluno³
			//³caso afirmativo, permite nao concluir a operacao.                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lRet := ACTrfConfl( cNumRA, cCurOri, cPerOri, cHabOri, cTurOri, cCurAloc, cPerAloc, cHabAloc,cTurAloc )
			
			if lRet
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Posiciona o aluno na grade curricular que estah cursando ³
				//³ (JBE_ATIVO="1")                                          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				JBE->( dbSetOrder( 3 ) )		// JBE_FILIAL + JBE_ATIVO + JBE_NUMRA + JBE_CODCUR + JBE_PERLET + JBE_HABILI +JBE_TURMA
				JBE->( dbSeek( xFilial( "JBE" ) + "1" + cNumRA + cCurOri + cPerOri + cHabOri +cTurOri ) )
				
				// Atualiza numero de Requerimento
				cBoleto := JBE->JBE_BOLETO
				cTipo   := JBE->JBE_TIPO
				cKitMat := JBE->JBE_KITMAT
				dDtENC  := JBE->JBE_DTENC
				dDColac := JBE->JBE_DCOLAC
			
				Begin Transaction
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza a situacao do curso em que o aluno estah matriculado (curso de origem) para transferido ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				JBE->( dbSetOrder( 1 ) )	// JBE_FILIAL + JBE_NUMRA + JBE_CODCUR + JBE_PERLET + JBE_HABILI +JBE_TURMA
				JBE->( dbSeek( xFilial( "JBE" ) + cNumRA + cCurOri ) )
				
				While xFilial( "JBE" ) + cNumRA + cCurOri == JBE->JBE_FILIAL + JBE->JBE_NUMRA + JBE->JBE_CODCUR .and. ! JBE->(Eof())
					
					If JBE->JBE_ATIVO $ "125" .and. ( lTransfCurso .or. JBE->JBE_PERLET == cPerDes )
						
						//
						// Se for transferencia so de alocacao, transfere somente o ultimo periodo letivo
						//
						if !lOnlyLoc .or. JBE->JBE_PERLET+JBE->JBE_HABILI == cPerOri+cHabOri
							cOutCurAnt	:= if( Empty(JBE->JBE_OUTCUR), JBE->JBE_CODCUR, JBE->JBE_OUTCUR )
							cOutPerAnt	:= if( Empty(JBE->JBE_OUTCUR), JBE->JBE_PERLET, JBE->JBE_OUTPER )
							cOutHabAnt	:= if( Empty(JBE->JBE_OUTCUR), JBE->JBE_HABILI, JBE->JBE_OUTHAB )
							cOutTurAnt	:= if( Empty(JBE->JBE_OUTCUR), JBE->JBE_TURMA , JBE->JBE_OUTTUR )
							
							If ExistBlock("ACAtAlu1")
								U_ACAtAlu1("JBE")
							EndIf
							
							RecLock( "JBE", .F. )
							JBE->JBE_NUMREQ := Space(Tamsx3("JBE_NUMREQ")[1])
							JBE->JBE_ATIVO  := "3"			//	Transferido
						 	JBE->JBE_DTSITU := dDataBase   //	Data da Transferência
							If ! Empty(cTpTrans)
								JBE->JBE_TPTRAN := cTpTrans	// Tipo de Transferencia
							EndIf
							JBE->( MsUnlock() )
							
							If TCCanOpen(RetSqlName("JJ2"))
								JJ2->( dbSetOrder( 1 ) )
					   			If JJ2->( dbSeek( xFilial( "JJ2" ) + JBE->JBE_NUMRA + JBE->JBE_CODCUR ) )
					   				While xFilial( "JJ2" )+ JBE->JBE_NUMRA + JBE->JBE_CODCUR  == AllTrim( JJ2->JJ2_FILIAL + JJ2->JJ2_NUMRA + JJ2->JJ2_CURSO ) .and. !JJ2->(Eof())
										RecLock( "JJ2", .F. )	
										JJ2->JJ2_ATIVO  := "2"	
						   				JJ2->( MsUnlock() )
						   			   
						   				JJ2->(dbSkip())
						   			End
					   				
					   				cQuery1 := " UPDATE "
							   		cQuery1 += " " + RetSQLName("SE1") + " "
							   		cQuery1 += " SET E1_NUMPRO = '' "
									cQuery1 += " where E1_FILIAL = '"+xFilial("SE1")+"' "
									cQuery1 += " and E1_NUMRA = '"+ JBE->JBE_NUMRA +"' "
								   	cQuery1 += "  and Substring(E1_NRDOC,1,"+Str(Tamsx3("JAH_CODIGO")[1])+") = '"+ JBE->JBE_CODCUR +"' " 
								  	cQuery1 += " and D_E_L_E_T_ = ' '         "  
								   	
									TcSqlExec( cQuery1 )
							
							    Endif
							Endif
   							ACDifer(JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, .T., .F.)
							
							
							If ExistBlock("ACAtAlu2")
								U_ACAtAlu2("JBE")
							EndIf
						EndIf
					EndIf
					
					JBE->(dbSkip())
					
				End
				
				// Deixa o JBE posicionado no ultimo registro do curso de origem
				JBE->(dbSkip(-1))
				
				
				If lTransfCurso .and. !lPermuta
					AcaVerJAR( cCurOri, cPerOri, cHabOri, 5 )
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Desaloca o aluno do curso, periodo e turma                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				if !lPermuta
					AcaVerJBO( cCurOri, cPerOri, cHabOri, cTurOri, 5 )
				endif
				
				IncProc()
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Desaloca o aluno das disciplinas do curso, periodo e turma  ³
				//| atuais.													    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aDiscip := {}
				
				JC7->( dbSetOrder( 1 ) )
				JC7->( dbSeek( xFilial( "JC7" ) + cNumRA + cCurOri + cPerOri + cHabOri + cTurOri ) )
				
				While JC7->( !eof() .and. JC7_NUMRA + JC7_CODCUR + JC7_PERLET + JC7_HABILI + JC7_TURMA == cNumRA + cCurOri + cPerOri + cHabOri +cTurOri )
					
					if ( !lOnlyLoc .and. !Empty( JC7->JC7_OUTCUR ) ) .or. ( lOnlyLoc .and. JC7->( JC7_OUTCUR+JC7_OUTPER+JC7_OUTHAB+JC7_OUTTUR ) <> JBE->( JBE_OUTCUR+JBE_OUTPER+JBE_OUTHAB+JBE_OUTTUR ) )
						JC7->( dbSkip() )
						nRecJC7 := JC7->( Recno() )
						JC7->( dbSkip(-1) )
						
						RecLock("JC7", .F.)
						JC7->JC7_CODCUR := cCurDes
						JC7->JC7_PERLET := cPerDes
						JC7->JC7_HABILI := cHabDes
						JC7->JC7_TURMA  := cTurDes
						JC7->( MsUnLock() )
						
						cChaveAnt := xFilial("JC7")+JC7->( JC7_CURORI+JC7_PERORI+JC7_HABORI+JC7_TURORI+JC7_DISORI )
						if JC7->( dbSeek( cChaveAnt ) )
							while JC7->( JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA ) == cChaveAnt
								RecLock("JC7", .F.)
								JC7->JC7_CURDP := cCurDes
								JC7->JC7_PERDP := cPerDes
								JC7->JC7_HABDP := cHabDes
								JC7->JC7_TURDP := cTurDes
								JC7->( MsUnLock() )
								JC7->( dbSkip() )
							end
						endif
						
						JC7->( dbGoTo( nRecJC7 ) )
						loop
					endif
					
					// Se nao encontrar, entao a vaga da disciplina ainda nao foi liberada
					If Posicione("JAS",2,xFilial("JAS")+JC7->( JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_DISCIP ),"JAS_ESCDIA") == "1"
						nDiscip := aScan( aDiscip, { |x| x[1]+x[2]+x[3]+x[4]+x[5]+x[6]+x[7]+x[8] == JC7->( JC7_DISCIP+JC7_CODLOC+JC7_CODPRE+JC7_ANDAR+JC7_CODSAL+JC7_DIASEM+JC7_HORA1+JC7_HORA2 ) })
					Else
						nDiscip := aScan( aDiscip, { |x| x[1]+x[2]+x[3]+x[4]+x[5] == JC7->( JC7_DISCIP+JC7_CODLOC+JC7_CODPRE+JC7_ANDAR+JC7_CODSAL ) })
					EndIf
					
					// Libera a vaga na disciplina do curso/turma que estah saindo
					If Empty( nDiscip )
						
						AAdd( aDiscip, { JC7->JC7_DISCIP, JC7->JC7_CODLOC, JC7->JC7_CODPRE, JC7->JC7_ANDAR, JC7->JC7_CODSAL, JC7->JC7_DIASEM, JC7->JC7_HORA1, JC7->JC7_HORA2 })
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Desfaz a reserva da disciplina na sala de aula para disciplina que  ³
						//³ exija controle de vagas. JAE_CONVAG == "1".							³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						JC7->( AcaVerJCE( JC7_CODCUR, JC7_PERLET, JC7_HABILI, JC7_TURMA, JC7_DISCIP, JC7_CODLOC, JC7_CODPRE, JC7_ANDAR, JC7_CODSAL, JC7_DIASEM, JC7_HORA1, JC7_HORA2, 5 ))
					EndIf
					
					if lTemGrade  
						RecLock( "JC7", .F. )
						JC7->JC7_SITDIS := "008"	// Transferido
						JC7->JC7_SITUAC := "9"		// Cancelado
						JC7->( MsUnlock() )
					endif
					
					JC7->( dbSkip() )
				End
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gera cabecalho da grade de disciplinas do aluno para os semestres anteriores ³
				//³ ao informado na analise da grade                                             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lTransfCurso .and. !lOnlyLoc
					
					nPerUlt := Val( cPerDes ) - 1
					
					//
					// Se for transferencia somente de alocacao, nao altera o passado
					//
					For nInd := 1 to nPerUlt
						
						JBE->( dbSetOrder(1) )
						if JBE->( !dbSeek( xFilial("JBE")+cNumRA+cCurDes+StrZero( nInd, 2 )+AcTrazHab(cCurDes, JBE->JBE_PERLET, cHabDes)+cTurDes))
							RecLock( "JBE", .T. )
							
							JBE->JBE_FILIAL := xFilial( "JBE" )
							JBE->JBE_NUMRA  := cNumRA
							JBE->JBE_CODCUR := cCurDes
							JBE->JBE_PERLET := StrZero( nInd, 2 )
							JBE->JBE_HABILI := AcTrazHab(cCurDes, JBE->JBE_PERLET, cHabDes)
							JBE->JBE_TURMA  := cTurDes
							JBE->JBE_TIPO   := "1" // 1=Série Normal
							JBE->JBE_ATIVO  := "2"
							JBE->JBE_SITUAC := "2"
							JBE->JBE_DTMATR := dDataBase
							JBE->JBE_ANOLET := Posicione( "JAR", 1, xFilial( "JAR" ) + cCurDes + StrZero( nInd, 2 ) + JBE->JBE_HABILI, "JAR_ANOLET" )
							JBE->JBE_PERIOD := Posicione( "JAR", 1, xFilial( "JAR" ) + cCurDes + StrZero( nInd, 2 ) + JBE->JBE_HABILI, "JAR_PERIOD" )
							JBE->JBE_DTSITU := dDataBase
							JBE->JBE_BOLETO := Replicate( "X", TamSX3( "JBE_BOLETO" )[1] )
							JBE->JBE_KITMAT := cKitMat
							JBE->JBE_DTENC	:= dDtENC
							JBE->JBE_DCOLAC := dDColac
							
							if JBE->(FieldPos("JBE_SEQ")) > 0
								JBE->JBE_SEQ    := ACSequence(cNumRA, cCurDes, StrZero( nInd, 2 ), cTurDes, AcTrazHab(cCurDes, JBE->JBE_PERLET, cHabDes))
							endif
							
							JBE->( MsUnlock() )
							
							If TCCanOpen(RetSqlName("JJ2"))
								JJ2->( dbSetOrder( 1 ) )
					   			If JJ2->( dbSeek( xFilial( "JJ2" ) + JBE->JBE_NUMRA + JBE->JBE_CODCUR ) )
					   				While xFilial( "JJ2" )+ JBE->JBE_NUMRA + JBE->JBE_CODCUR  == AllTrim( JJ2->JJ2_FILIAL + JJ2->JJ2_NUMRA + JJ2->JJ2_CURSO ) .and. !JJ2->(Eof())
										RecLock( "JJ2", .F. )	
										JJ2->JJ2_ATIVO  := "2"	
						   				JJ2->( MsUnlock() )
						   			   
						   				JJ2->(dbSkip())
						   			End 
						   			
						   			cQuery1 := " UPDATE "
							   		cQuery1 += " " + RetSQLName("SE1") + " "
							   		cQuery1 += " SET E1_NUMPRO = '' "
									cQuery1 += " where E1_FILIAL = '"+xFilial("SE1")+"' "
									cQuery1 += " and E1_NUMRA = '"+ JBE->JBE_NUMRA +"' "
								   	cQuery1 += "  and Substring(E1_NRDOC,1,"+Str(Tamsx3("JAH_CODIGO")[1])+") = '"+ JBE->JBE_CODCUR +"' " 
								  	cQuery1 += " and D_E_L_E_T_ = ' '         "  
								   	
									TcSqlExec( cQuery1 )
									
							    Endif
							Endif
							ACDifer(JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, .T., .F.)
							
						EndIf
					Next nInd
				EndIf
				
				IncProc()
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gera nova grade do aluno para o curso e turma solicitado ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				RecLock( "JBE", .T. )
				
				JBE->JBE_FILIAL := xFilial( "JBE" )
				JBE->JBE_NUMRA  := cNumRA
				JBE->JBE_CODCUR := cCurDes
				JBE->JBE_PERLET := cPerDes
				JBE->JBE_HABILI := cHabDes
				JBE->JBE_TURMA  := cTurDes
				JBE->JBE_TIPO   := iif( cTipo $ "346", cTipo, iif( cTipo == "5", "4", "1" ) )		// 3=Regular-Acao Judicial
				JBE->JBE_ATIVO  := "1"
				JBE->JBE_SITUAC := "2"
				JBE->JBE_DTMATR := dDataBase
				JBE->JBE_ANOLET := Posicione( "JAR", 1, xFilial( "JAR" ) + cCurDes + cPerDes + cHabDes, "JAR_ANOLET" )
				JBE->JBE_PERIOD := Posicione( "JAR", 1, xFilial( "JAR" ) + cCurDes + cPerDes + cHabDes, "JAR_PERIOD" )
				JBE->JBE_DTSITU := dDataBase
				JBE->JBE_KITMAT := cKitMat
				JBE->JBE_DTENC  := dDtENC
				JBE->JBE_DCOLAC := dDColac
				if JBE->( FieldPos("JBE_SEQ") ) > 0
					JBE->JBE_SEQ    := ACSequence(cNumRA, cCurDes, cPerDes, cTurDes, cHabDes)
				endif
				
				if lJAHOutCur
					JBE->JBE_OUTCUR := cOutCur
					JBE->JBE_OUTPER := cOutPer
					JBE->JBE_OUTHAB := cOutHab
					JBE->JBE_OUTTUR := cOutTur
				endif
				
				// Gera os novos vencimentos do Boleto de pagamento
				If ! Empty( cBoleto )
					if cCurDes+cPerDes == cCurOri+cPerOri
						JBE->JBE_BOLETO := cBoleto
						cGerado := ""
					else
				    //Query para verificar quantas parcelas foram geradas ate a database
						cQuery := "SELECT COUNT (DISTINCT JCC_DATA) QUANT " 
						cQuery += " FROM " +RetSQLName("JCC")+" JCC, "
						cQuery += RetSQLName("JB5")+" JB5 " 
						cQuery += " WHERE JCC_FILIAL = '"+xFilial("JCC")+"' and JCC.D_E_L_E_T_ = ' ' "
						cQuery += "   AND JB5_FILIAL = '"+xFilial("JB5")+"' and JB5.D_E_L_E_T_ = ' ' "
						cQuery += "   AND JCC_CODFIN = JB5_CODFIN " 
						cQuery += "   AND JB5_CODCUR = '" + cCurOri + "' "
						cQuery += "   AND JB5_PERLET = '" + cPerori + "' "
			            cQuery += "   AND JCC_DATA < '" + dtos(dDataBase) + "' "     
			            
			            cQuery := ChangeQuery( cQuery )
						dbUseArea( .t., "TopConn", TCGenQry(,,cQuery),"QRYTRB", .F., .F. )
						
						nQtdBol := QRYTRB->QUANT
						QRYTRB->( dbCloseArea() )
						
						If Len( AllTrim( cBoleto ) ) == (TamSX3( "JBE_BOLETO" )[1])
							JBE->JBE_BOLETO := substr(cBoleto,1,nQtdBol-1)
							cGerado := substr(cBoleto,nQtdBol,1)
						Else
							JBE->JBE_BOLETO := substr(cBoleto,1,nQtdBol)
							cGerado := substr(cBoleto,nQtdBol,1)
						EndIf                                               
						
						cDia    := Posicione( "JB5", 1, xFilial( "JB5" ) + cCurOri + cPerOri + cHabOri + StrZero(nQtdBol,2), "JB5_PAGTO1" )
			
						If Empty(cDia)
							cDia    := Posicione( "JB5", 1, xFilial( "JB5" ) + cCurOri + cPerOri + cHabOri + "01", "JB5_PAGTO1" )
						EndIf

						If Empty(cDia)
							cDia    := Str(Day(Posicione( "JCC", 5, xFilial( "JCC" ) + JB5->JB5_CODFIN +StrZero(nQtdBol,2), "JCC_DATA" )))
						EndIf						
			

						If ! Empty(cGerado) .and. Day(dDatabase) > val(cDia)

							JBE->JBE_BOLETO := Alltrim(JBE->JBE_BOLETO)+cGerado
						EndIf
					EndIf
				EndIf
				
				JBE->( MsUnlock() )
				
				If ExistBlock("ACAtAlu2")
					U_ACAtAlu2("JBE")
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se for transferencia de curso, aloca o aluno no novo curso  ³
				//³ e turma.                                                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lTransfCurso .and. !lPermuta
					AcaVerJAR( cCurAloc, cPerAloc, cHabAloc, 6 )
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Efetiva o aluno no curso, periodo e turma                   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				if !lPermuta
					AcaVerJBO( cCurAloc, cPerAloc, cHabAloc, cTurAloc, 6 )
				endif
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Busca grade de disciplinas padrao do novo curso escolhido     ³
				//³ e gera a grade do aluno se nao for transferencia de veteranos |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aDiscip := {}
				
				If ! lTemGrade
					
					JBL->( dbSetOrder( 1 ) )
					JBL->( dbSeek( xFilial("JBL") + cCurAloc + cPerAloc + cHabAloc + cTurAloc ) )
					
					While JBL->( !eof() ) .and. JBL->( JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA == xFilial("JBL") + cCurAloc + cPerAloc + cHabAloc + cTurAloc )
						
						JC7->( dbSetOrder( 1 ) )
						If JC7->( dbSeek( xFilial("JC7")+cNumRA+cCurOri+cPerOri+cHabOri+cTurOri+JBL->JBL_CODDIS ) )
							
							aDados := {}
							
							While JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP == xFilial("JC7")+cNumRA+cCurOri+cPerOri+cHabOri+cTurOri+JBL->JBL_CODDIS )
								
								If JC7->JC7_SITDIS $ "001/002/003/006/010/011"	// Adaptacao / DP / Dispensado / Tutoria / Matriculado / Dispensado por Competencia Adquirida
									
									for i := 1 to JC7->( FCount() )
										if JC7->( FieldName(i) ) == "JC7_OUTCUR"
											JC7->( aAdd( aDados, { FieldName(i), cOutCur } ) )
										elseif JC7->( FieldName(i) ) == "JC7_OUTPER"
											JC7->( aAdd( aDados, { FieldName(i), cOutPer } ) )
										elseif JC7->( FieldName(i) ) == "JC7_OUTHAB"
											JC7->( aAdd( aDados, { FieldName(i), cOutHab } ) )
										elseif JC7->( FieldName(i) ) == "JC7_OUTTUR"
											JC7->( aAdd( aDados, { FieldName(i), cOutTur } ) )
										elseif JC7->( FieldName(i) ) == "JC7_DIASEM"
											JC7->( aAdd( aDados, { FieldName(i), JBL->JBL_DIASEM } ) )
										elseif JC7->( FieldName(i) ) == "JC7_HORA1"
											JC7->( aAdd( aDados, { FieldName(i), JBL->JBL_HORA1  } ) )
										elseif JC7->( FieldName(i) ) == "JC7_HORA2"
											JC7->( aAdd( aDados, { FieldName(i), JBL->JBL_HORA2  } ) )
										elseif JC7->( FieldName(i) ) == "JC7_CODPRF"
											JC7->( aAdd( aDados, { FieldName(i), JBL->JBL_MATPRF } ) )
										elseif JC7->( FieldName(i) ) == "JC7_CODPR2"
											JC7->( aAdd( aDados, { FieldName(i), JBL->JBL_MATPR2 } ) )
										elseif JC7->( FieldName(i) ) == "JC7_CODPR3"
											JC7->( aAdd( aDados, { FieldName(i), JBL->JBL_MATPR3 } ) )
										elseif JC7->( FieldName(i) ) == "JC7_CODPR4"
											JC7->( aAdd( aDados, { FieldName(i), JBL->JBL_MATPR4 } ) )
										elseif JC7->( FieldName(i) ) == "JC7_CODPR5"
											JC7->( aAdd( aDados, { FieldName(i), JBL->JBL_MATPR5 } ) )
										elseif JC7->( FieldName(i) ) == "JC7_CODPR6"
											JC7->( aAdd( aDados, { FieldName(i), JBL->JBL_MATPR6 } ) )
										elseif JC7->( FieldName(i) ) == "JC7_CODPR7"
											JC7->( aAdd( aDados, { FieldName(i), JBL->JBL_MATPR7 } ) )
										elseif JC7->( FieldName(i) ) == "JC7_CODPR8"
											JC7->( aAdd( aDados, { FieldName(i), JBL->JBL_MATPR8 } ) )
										elseif JC7->( FieldName(i) ) == "JC7_CODLOC"
											JC7->( aAdd( aDados, { FieldName(i), JBL->JBL_CODLOC } ) )
										elseif JC7->( FieldName(i) ) == "JC7_CODPRE"
											JC7->( aAdd( aDados, { FieldName(i), JBL->JBL_CODPRE } ) )
										elseif JC7->( FieldName(i) ) == "JC7_ANDAR"
											JC7->( aAdd( aDados, { FieldName(i), JBL->JBL_ANDAR } ) )
										elseif JC7->( FieldName(i) ) == "JC7_CODSAL"
											JC7->( aAdd( aDados, { FieldName(i), JBL->JBL_CODSAL } ) )
										else
											JC7->( aAdd( aDados, { FieldName(i), FieldGet(i) } ) )
										endif
									next i									
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³ Gera tabela JC7 matriculando o aluno na disciplina ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									ACTransfJC7( cCurDes, cPerDes, cHabDes, cTurDes, JBL->JBL_CODDIS, JC7->JC7_SITDIS, JC7->JC7_SITUAC, @aDiscip, cNumRA, aDados )
									
									Exit
									
								EndIf
								
								JC7->( dbSkip() )
								
							End
							
						Else							
							//
							// Gera apenas os dados de alocacao da JBL
							//
							aDados := {}
							aAdd( aDados, { "JC7_OUTCUR", cOutCur } )
							aAdd( aDados, { "JC7_OUTPER", cOutPer } )
							aAdd( aDados, { "JC7_OUTHAB", cOutHab } )
							aAdd( aDados, { "JC7_OUTTUR", cOutTur } )
							aAdd( aDados, { "JC7_DIASEM", JBL->JBL_DIASEM } )
							aAdd( aDados, { "JC7_HORA1" , JBL->JBL_HORA1 } )
							aAdd( aDados, { "JC7_HORA2" , JBL->JBL_HORA2 } )
							aAdd( aDados, { "JC7_CODPRF", JBL->JBL_MATPRF } )
							aAdd( aDados, { "JC7_CODPR2", JBL->JBL_MATPR2 } )
							aAdd( aDados, { "JC7_CODPR3", JBL->JBL_MATPR3 } )
							aAdd( aDados, { "JC7_CODPR4", JBL->JBL_MATPR4 } )
							aAdd( aDados, { "JC7_CODPR5", JBL->JBL_MATPR5 } )
							aAdd( aDados, { "JC7_CODPR6", JBL->JBL_MATPR6 } )
							aAdd( aDados, { "JC7_CODPR7", JBL->JBL_MATPR7 } )
							aAdd( aDados, { "JC7_CODPR8", JBL->JBL_MATPR8 } )
							aAdd( aDados, { "JC7_CODLOC", JBL->JBL_CODLOC } )
							aAdd( aDados, { "JC7_CODPRE", JBL->JBL_CODPRE } )
							aAdd( aDados, { "JC7_ANDAR" , JBL->JBL_ANDAR } )
							aAdd( aDados, { "JC7_CODSAL", JBL->JBL_CODSAL } )
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Gera tabela JC7 matriculando o aluno na nova disciplina ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							JAS->( dbSetOrder( 2 ) )
							JAS->( dbSeek( xFilial( "JAS" ) + cCurDes + cPerDes + cHabDes + JBL->JBL_CODDIS ) )
							
							If JAS->JAS_TIPO == "1"		// Disciplina obrigatoria
								ACTransfJC7( cCurDes, cPerDes, cHabDes, cTurDes, JBL->JBL_CODDIS, "010", "1", @aDiscip, cNumRA, aDados )
							EndIf
							
						EndIf
						
						JBL->( dbSkip() )
						
					End
					
					// Atualiza semestres anteriores
					If lTransfCurso .and. !lOnlyLoc
						
						nPerUlt := Val( cPerDes ) - 1
						
						For nInd := 1 to nPerUlt
							
							cPer2 := StrZero(nInd,2)
							
							JBL->( dbSetOrder( 1 ) )
							If JBL->( ! dbSeek( xFilial( "JBL" ) + cCurDes + cPer2 + cHabDes + cTurDes ) )
								JBL->( dbSeek( xFilial( "JBL" ) + cCurDes + cPer2 + cHabDes ) )
							EndIf
							cTur2 := JBL->JBL_TURMA
							
							While JBL->( !EoF() ) .and. JBL->( JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA ) == xFilial( "JBL" ) + cCurDes + cPer2 + cHabDes + cTur2
								
								JC7->( dbSetOrder( 4 ) ) // JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_DISCIP+JC7_PERLET+JC7_TURMA
								
								If JC7->( dbSeek( xFilial( "JC7" ) + cNumRA + cCurOri + JBL->JBL_CODDIS + cPer2 + cHabDes ) )
									cTur3 := JC7->JC7_TURMA
									
									aDados := {}
									
									While JC7->( ! EoF() .And. JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_DISCIP+JC7_PERLET+JC7_HABILI+JC7_TURMA == xFilial( "JC7" ) + cNumRA + cCurOri + JBL->JBL_CODDIS + cPer2 + cHabDes + cTur3 )
										
										If JC7->JC7_SITDIS $ "001/002/003/006/010/011" // Adaptacao / DP / Dispensado / Tutoria / Matriculado / Dispensado por Competencia Adquirida
											
											SX3->( dbSetOrder( 1 ) )
											SX3->( dbSeek( "JC7" ) )
											While SX3->( ! Eof() .And. ( X3_ARQUIVO == "JC7" ) )
												If SX3->X3_CONTEXT # "V"
													AAdd( aDados, { SX3->X3_CAMPO, JC7->( FieldGet( FieldPos( SX3->X3_CAMPO ) ) ) } )
												Endif
												SX3->( dbSkip() )
											Enddo
											
											//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
											//³ Gera tabela JC7 matriculando o aluno na disciplina ³
											//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
											ACTransfJC7( cCurDes, cPer2, cHabDes, cTurDes, JBL->JBL_CODDIS, JC7->JC7_SITDIS, JC7->JC7_SITUAC, @aDiscip, cNumRA, aDados,, cNumReq )
											
											Exit
											
										EndIf
										
										JC7->( dbSkip() )
										
									EndDo
									
								Else
									
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³ Gera tabela JC7 matriculando o aluno na nova disciplina ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									JAS->( dbSetOrder( 2 ) )
									JAS->( dbSeek( xFilial( "JAS" ) + cCurDes + cPerDes + cHabDes + JBL->JBL_CODDIS ) )
									
									If JAS->JAS_TIPO == "1"		// Disciplina obrigatoria
										ACTransfJC7( cCurDes, cPer2, cHabDes, cTurDes, JBL->JBL_CODDIS, "010", "A", @aDiscip, cNumRA,,, cNumReq )
									EndIf
									
								EndIf
								
								JBL->( dbSkip() )
								
							EndDo
							
						Next nInd
					endif
					
					IncProc()									
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Atualiza situação do aluno e das disciplinas do curso de origem em que o aluno estava matriculado ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					JC7->( dbSetOrder( 1 ) )
					JC7->( dbSeek( xFilial( "JC7" ) + cNumRA + cCurOri + cPerOri + cHabOri + cTurOri ) )
				
					While JC7->( ! EoF() .And. xFilial( "JC7" ) + JC7_NUMRA + JC7_CODCUR + JC7_PERLET + JC7_HABILI + JC7_TURMA == xFilial( "JC7" ) + cNumRA + cCurOri + cPerOri + cHabOri + cTurOri )
						if JC7->( JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_OUTCUR+JC7_OUTPER+JC7_OUTHAB+JC7_OUTTUR <> cCurDes+cPerDes+cHabDes+cTurDes+cOutCur+cOutPer+cOutHab+cOutTur )
						RecLock( "JC7", .F. )
						JC7->JC7_SITDIS := "008"	// Transferido
						JC7->JC7_SITUAC := "9"		// Cancelado
						JC7->( MsUnlock() )
						endif
					
						JC7->( dbSkip() )
					End
					
				Else
					
					IncProc()
					
					JCT->( dbSetOrder(4) )		// Pega pelo código da análise
					JCT->( dbSeek(xFilial("JCT")+cAnalise ) )
					
					While JCT->( ! EoF() .and. JCT_FILIAL+JCT_CODIGO == xFilial("JCT")+cAnalise )
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Caso esteja em um periodo letivo maior que o especificado na analise, ³
						//³ nao gera grade de disciplinas para o aluno                            ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If Val( JCT->JCT_PERLET ) > Val( cPerDes )
							if MsgNoYes(STR0161) //"Periodo Letivo especificado na Análise é menor do que o Período Letivo atual do Aluno ! A Grade de Disciplinas não sera criada ! Deseja Prosseguir ?"
								Exit
							else
								Exit
							endif
						EndIf
						
						cSituacao := If( JCT->JCT_SITUAC == "003", "8", iif( JCT->JCT_SITUAC == "001", "A", "1" ) )
						nRecno := 0
						
						If JCT->JCT_SITUAC <> "003" .and. Val( JCT->JCT_PERLET ) < Val( cPerDes )
							
							JC7->( dbSetOrder( 3 ) )
							JC7->( dbSeek( xFilial( "JC7" ) + cNumRA + JCT->JCT_DISCIP ) )
							
							While JC7->( ! EoF() .and. JC7_NUMRA + JC7_DISCIP == cNumRA + JCT->JCT_DISCIP )
								
								If JC7->( JC7_SITDIS $ "001;010;002;006" .and. JC7_SITUAC $ "23458" )
									nRecno := JC7->(Recno())
									cSituacao := JC7->JC7_SITUAC
								EndIf
								
								JC7->( dbSkip() )
								
							End
							
						EndIF
						
						If nRecno > 0
							JC7->(dbGoto(nRecno))
							JCT->(RecLock("JCT",.F.))
							JCT->JCT_MEDFIM := JC7->JC7_MEDFIM
							JCT->JCT_MEDCON := JC7->JC7_MEDCON
							JCT->(MsUnlock())
						EndIF						
						
						JBL->( dbSetOrder( 1 ) ) // JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_TURMA+JBL_CODDIS
						JBL->( dbSeek( xFilial( "JBL" ) + cCurDes + JCT->JCT_PERLET + JCT->JCT_HABILI + cTurDes + JCT->JCT_DISCIP ) )
						
						While JBL->( ! EoF() .And. JBL_FILIAL + JBL_CODCUR + JBL_PERLET + JBL_HABILI + JBL_TURMA + JBL_CODDIS == xFilial( "JBL" ) + cCurDes + JCT->JCT_PERLET + JCT->JCT_HABILI + cTurDes + JCT->JCT_DISCIP )
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Gera tabela JC7 matriculando o aluno na disciplina ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If JCT->( FieldPos("JCT_MATRIC") ) == 0 .or. JCT->JCT_MATRIC <> "2"
								ACTransfJC7( cCurDes, JCT->JCT_PERLET, cHabDes, cTurDes, JCT->JCT_DISCIP, JCT->JCT_SITUAC,cSituacao, @aDiscip, cNumRA, , .T. )
							Endif
							
							JBL->( dbSkip() )
						End
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Gera disciplinas dispensadas do aluno       ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						JCO->( dbSetOrder(1) )		// JCO_FILIAL+JCO_NUMRA+JCO_CODCUR+JCO_PERLET+JCO_DISCIP
						lAchouJCO := JCO->( dbSeek( xFilial( "JCO" ) + cNumRA + cCurDes + JCT->JCT_PERLET + JCT->JCT_HABILI + JCT->JCT_DISCIP ) )
						
						If JCT->JCT_SITUAC == "003" .and. ! lAchouJCO
							
							RecLock( "JCO", ! lAchouJCO )
							
							JCO->JCO_FILIAL := xFilial("JCO")
							JCO->JCO_NUMRA  := cNumRA
							JCO->JCO_CODCUR := cCurDes
							JCO->JCO_PERLET := JCT->JCT_PERLET
							JCO->JCO_HABILI := JCT->JCT_HABILI
							JCO->JCO_DISCIP := JCT->JCT_DISCIP
							JCO->JCO_MEDFIM := JCT->JCT_MEDFIM
							JCO->JCO_MEDCON := JCT->JCT_MEDCON
							JCO->JCO_CODINS := JCT->JCT_CODINS
							JCO->JCO_ANOINS := JCT->JCT_ANOINS
							if JCO->( FieldPos( "JCO_TIPCUR" ) ) > 0 .and. JCT->( FieldPos( "JCT_TIPCUR" ) ) > 0
								JCO->JCO_TIPCUR := JCT->JCT_TIPCUR
							endif
							JCO->( MsUnLock() )
							
						ElseIf JCT->JCT_SITUAC == "010" .and. lAchouJCO
							
							RecLock( "JCO", ! lAchouJCO )
							
							JCO->( dbDelete() )
							
							JCO->( MsUnLock() )
							
						EndIf
						
						JCT->( dbSkip() )
						
					End  										
					
				EndIf
				
				IncProc()
				
				if !lOnlyLoc
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Verifica se existem titulos em aberto para o aluno, caso exista exclui os titulos em aberto ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					ACVerBol( cNumRA, cCurOri, cPerOri, cCurDes, cPerDes,, .F., lTemGrade )
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Gera os titulos de mensalidade para o aluno no novo curso ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					ACVerBol( cNumRA,,, cCurDes, cPerDes, cTurDes, .T. )
				endif
				
				IncProc()
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Transfere as notas e faltas do aluno para o novo curso ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				if lJAHOutCur .And. !Empty(cOutCurAnt)
		    		For nA := 1 To Val(cOutPerAnt)
						 cOutPerAnt := StrZero(nA,TamSX3("JBE_PERLET")[1])
		     			ACTransfNotFal( cNumRA, cOutCurAnt, cOutPerAnt, cOutTurAnt, cCurAloc, cOutPerAnt, cTurAloc, cOutHabAnt, cHabAloc, lTemGrade, cNumReq )
		   			Next(nA)	  

				else
		    		For nA := 1 To Val(cPerOri)
						 cPerOri := StrZero(nA,TamSX3("JBE_PERLET")[1])
		   				ACTransfNotFal( cNumRA, cCurOri, cPerOri, cTurOri, cCurDes, cPerOri, cTurDes, cHabOri, cHabDes, lTemGrade, cNumReq )
		   			Next(nA)	  
    			endif
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ So atualiza documentos se houve trans. de curso        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				if cCurOri <> cCurDes
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Grava os documentos do novo curso, aproveitando os ja entregues no curso de origem.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					AcGeraDoc(cNumRA, cCurDes, cCurOri)
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Exclui os documentos do curso antigo.                          ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					JC6->(dbSetOrder(2))  // Curso Vigente + RA + Documento
					JC6->(dbSeek(xFilial("JC6") + cCurOri + cNumRA))
					
					While JC6->( !eof() .and. JC6_FILIAL+JC6_CODCUR+JC6_NUMRA == xFilial("JC6")+cCurOri+cNumRA )
						RecLock("JC6", .F.)
						JC6->( dbDelete() )
						JC6->( msUnLock() )
						
						JC6->( dbSkip() )
					End
				endif
				
				IncProc()
				
				//
				// Verifica se existem pre-requisitos pendentes no curso de destino e atualiza a situação das disciplinas
				//
				JC7->( dbSetOrder(1) )	// NUMRA+CODCUR+PERLET+HABILI+TURMA+DISCIP
				JC7->( dbSeek( xFilial("JC7")+cNumRA+cCurDes ) )
				while JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_CODCUR == xFilial("JC7")+cNumRA+cCurDes )
					// Ignora situacoes não ativas
					if !( JC7->JC7_SITUAC $ "123456" )
						JC7->( dbSkip() )
						loop
					endif
					cChave := JC7->( JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP )
					if !Empty( A350PreReq( JC7->JC7_NUMRA, JC7->JC7_CODCUR, JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_HABILI, JC7->JC7_DISCIP )	)
						while JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP == xFilial("JC7")+cNumRA+cCurDes+cChave )
							RecLock( "JC7", .F. )
							JC7->JC7_SITUAC := "A"
							JC7->( msUnlock() )
							JC7->( dbSkip() )
						end
					else
						while JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP == xFilial("JC7")+cNumRA+cCurDes+cChave )
							JC7->( dbSkip() )
						end
					endif
				end
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³No final da transferencia, executar a funcao acbloqalu() para verificar se     ³
				//³muda a situacao do aluno ( JBE_TIPO ) com a nova transferencia. Caso o sistema ³
				//³opte pelo desbloqueio, o procedimento irá analisar as disciplinas com situacao ³
				//³de A CURSAR e irá colocar como CURSANDO.                                       ³
				//³                                                                               ³
				//³cNumRA  (RA)                                                                   ³
				//³cCurDes                                                                         ³
				//³cPerDes                                                                        ³
				//³cTurDes                                                                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nMax := Posicione("JAR",1,xFilial("JAR")+cCurDes+cPerDes,"JAR_DPMAX")
				AcBloqAlu(cNumRA, cCurDes, cPerDes , cHabDes, cTurDes, nMax, StrZero(Val(cPerDes)-1,2) )
				
				End Transaction
			Endif
		EndIf 
	else
		MsgAlert(STR0171) //"A Grade de Aulas para o Curso / Periodo / Turma não encontra-se com o status Ativo !Não será possível prosseguir com a operação !"
		lRet := .F.
	EndIf
else
	Aviso(STR0036,STR0162,{"OK"}) //"Aviso"###"A Análise de Grade em questão não foi confirmada (Aceite) pelo Aluno, favor entre em Manutenção da Análise no Painel do Aluno - Movimentações para dar continuidade ao processo !"
	lRet := .F.
endif  

RestArea( aArea )

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AGerTitResºAutor  ³Denis D. Almedia    º Data ³  20/11/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera tírulos contra respónsáveis Financeiros				  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AGerTitRes( cNumReq, cCodIde, aRespons, nValor, dData, lWeb, cOrigem, lExterno )

Local i 	   := 0 // Contador For / Next
Local nPercen  := 0 // Percentual para calculo na geracao dos titulos
Local nValTemp := 0
Local cCodBco  := ""
Local cAgencia := ""
Local cConta   := ""
Local cTitulo  := ""
Local nValTit  := 0
Local nValReal := nValor
Local aReturn  := {}

cCodBco  := Padr(GetMv("MV_ACRBCO"),TamSx3("A6_COD")[1])
cAgencia := Padr(GetMv("MV_ACRAGEN"),TamSx3("A6_AGENCIA")[1])
cConta   := Padr(GetMv("MV_ACRCON"),TamSx3("A6_NUMCON")[1])
cTitulo  := GetSxeNum("SE1", "E1_NUM") // Obtem o numero do Titulo.

dbSelectArea("SA6")
dbSetOrder(1)
dbSeek(xFilial("SA6")+cCodBco+cAgencia+cConta)

// Varre Array listando os responsaveis Financeiros e conforme valores cadastrados gerando títulos conrta os mesmos
for i := 1 To Len(aRespons)
	if aRespons[i, 13] > 0
		nValor    := nValReal
		nPercen   := aRespons[i, 13] / 100  // Pega percentual
		nValTemp  := nValor * nPercen       // Encontra valor para geração do titulo
		nValor    := nValTemp
	endif
	
	if nValor > 0
		
		begin transaction
		
		SE1->( dbSetOrder(1) )
		While SE1->( dbSeek(xFilial("SE1")+aRespons[i,19,6]+cTitulo+aRespons[i,17]) )
			cTitulo := GetSxeNum("SE1", "E1_NUM") // Obtem o numero do Titulo.
		EndDo
		
		ConfirmSX8()
		
		Reclock("SE1",.T.)
		
		JBH->(dbSetOrder(1))
		JBH->(dbSeek( xFilial( "JBH" ) + cNumReq ))
		
		SE1->E1_FILIAL   := xFilial("SE1")
		SE1->E1_PREFIXO  := aRespons[i,19,6]
		SE1->E1_NUM      := cTitulo
		SE1->E1_PARCELA  := aRespons[i,17]
		SE1->E1_TIPO     := "BOL"
		SE1->E1_CLIENTE  := aRespons[i, 15]
		SE1->E1_NOMCLI   := aRespons[i, 2]
		SE1->E1_LOJA     := aRespons[i, 16]
		SE1->E1_EMISSAO  := dData
		SE1->E1_VENCTO   := dData+aRespons[i, 18]
		SE1->E1_VENCREA  := DataValida(dData+aRespons[i, 18], .T.)
		SE1->E1_VALOR    := nValor
		SE1->E1_NATUREZ  := GetNewPar( "MV_ACNTREQ", STR0195 ) //"REQUERIMEN"
		SE1->E1_HIST     := Posicione("JBF",1,xFilial("JBF")+JBH->(JBH_TIPO+JBH_VERSAO),"JBF_DESC")
		SE1->E1_EMIS1    := dData
		SE1->E1_SALDO    := nValor
		SE1->E1_VENCORI  := dData+aRespons[i, 18]
		SE1->E1_MOEDA    := 1
		SE1->E1_VLCRUZ   := xMoeda(nValor,1,1,dData)
		SE1->E1_STATUS   := "A"
		SE1->E1_ORIGEM   := cOrigem
		SE1->E1_FLUXO    := "S"
		SE1->E1_FILORIG  := xFilial("SE1")
		SE1->E1_NRDOC    := cNumReq
		SE1->E1_PORTADO  := cCodBco
		SE1->E1_AGEDEP   := cAgencia
		SE1->E1_CONTA    := cConta
		if !lExterno
			SE1->E1_NUMRA := cCodIde
		endif
		if !Empty( E1_PORTADO )
			SE1->E1_SITUACA  := "1"
		else
			SE1->E1_SITUACA  := "0"
		endif
		
		SE1->( MsUnlock() )
		// Se gerada inclusão pela web		
		If lWeb			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Monta o array para a inclusao do titulo da Pre-Matricula.                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			aAdd(aReturn, {	cNumReq,;
							nValor,;
							aRespons[i,19,6],;
							cTitulo,;
							aRespons[i,17],;
							"BOL",;
							aRespons[i, 15],;
							aRespons[i, 2],;
							aRespons[i, 16],;
							dData,;
							dData+2,;
							DataValida(dData+2, .T.),;
							Posicione("SA1",1,xFilial("SA1")+aRespons[i, 15]+Alltrim(aRespons[i, 16]),"A1_NATUREZ"),;
							"REQUISICAO",;
							dData,;
							nValor,;
							dData+2,;
							1,;
							xMoeda(nValor,1,1,dData),;
							"A",;
							"WEB410",;
							"S",;
							xFilial("SE1"),;
							ACAWCrip( SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO)})
		EndIf
		
		// Ponto de entrada para calculo do nosso numero, codigo de barras e linha de digitacao
		if ExistBlock("ger_se1")
			dbSelectArea("SE1")
			aArea2 := GetArea()
			U_ger_se1(aRespons[i,19,6], cTitulo,aRespons[i,17],"BOL")
			RestArea(aArea2)
		endif		
		AtuSalDup("+",SE1->E1_VALOR,SE1->E1_MOEDA,SE1->E1_TIPO,,SE1->E1_EMISSAO)
				
		end transaction
		
	endif
	nValTit += nValor	// Valor gerado para os responsaveis financeiros para posteriormente
						// Abater do valor total
next i
// Retorna para funcao passando valor se existente para geração de titulos contra o aluno - cliente
nValTit := nValReal - nValTit      

Return nValTit


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACSelcAnFnºAutor  ³Denis D. Almeida    º Data ³  01/03/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para seleção de Curso Vigente Turma e Periodo caso   º±±
±±º          ³O Coordenador não tenha informado a mesma durante a geração º±±
±±º          ³da Análise												  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACSelcAnFn(cAnalise)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Declaração de Variáveis Locais³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lRet      := .T.
Local oDlgVig,oSCursoVig,oGrpVigencia,oCVigenc,oSPerTurma,oGetPerlet,oGetTurma
Local aVigencia := {} 
Local cPerlAn   := Space(TamSX3("JBE_PERLET")[1])
Local cTurlAn   := Space(TamSX3("JBE_TURMA")[1])
Local cVigencia := Space(TamSX3("JBE_CODCUR")[1])  
Local nOpca     := 0
Local nMinVal   := 0
Local nInd      := 0

Private cSemestre := ""
Private cCombVig  := ""
Private lVigent   := .T.
Private cUnidad   := "" 
Private oListDet  
Private aListDet  := {}  
Private aListGer  := {}
Private cListDet  := ""      
//Procura por Vigencias disponíveis para a versão e Curso Padrão indicados
JCS->( dbSetOrder(5) )
JAH->( dbSetOrder(4) )
JCS->( dbSeek(xFilial("JCS")+cAnalise ) )

cPerlAn := JCS->JCS_SERIE
cTurlAn := JCS->JCS_TURMA
       
JAH->( dbSeek(xFilial("JAH")+JCS->JCS_CURPAD+JCS->JCS_VERSAO ) )
while JAH->( !eof() .and. JAH_FILIAL+JAH_CURSO+JAH_VERSAO == xFilial("JAH")+JCS->JCS_CURPAD+JCS->JCS_VERSAO )
	cAtivo := Posicione("JBK",1,xFilial("JBK")+JAH->JAH_CODIGO+cPerlAn,"JBK_ATIVO")
	if cAtivo == "1"
		aAdd( aVigencia, JAH->JAH_CODIGO+" - "+JAH->JAH_DESC )
	endif
	JAH->( dbSkip() )
end        

if !Len(aVigencia) > 0  
	Aviso("Aviso","O Curso Padrão / Versão indicadas na Análise de Grade não possui Vigências com Grade Ativa para Alocação dos Alunos ! A Análise de Grade não será efetivada !" ,{"OK"})
	lRet := .F.
endif

if lRet
	oDlgVig := MSDIALOG():Create()
	oDlgVig:cName := "oDlgVig"
	oDlgVig:cCaption := STR0163 //"Seleção de Vigência"
	oDlgVig:nLeft := 0
	oDlgVig:nTop := 0
	oDlgVig:nWidth := 595
	oDlgVig:nHeight := 190
	oDlgVig:lShowHint := .F.
	oDlgVig:lCentered := .T.
	
	oSCursoVig := TSAY():Create(oDlgVig)
	oSCursoVig:cName := "oSCursoVig"
	oSCursoVig:cCaption := STR0164 //"Curso Vigente"
	oSCursoVig:nLeft := 10
	oSCursoVig:nTop := 47
	oSCursoVig:nWidth := 71
	oSCursoVig:nHeight := 17
	oSCursoVig:lShowHint := .F.
	oSCursoVig:lReadOnly := .F.
	oSCursoVig:Align := 0
	oSCursoVig:lVisibleControl := .T.
	oSCursoVig:lWordWrap := .F.
	oSCursoVig:lTransparent := .F.
	
	oGrpVigencia := TGROUP():Create(oDlgVig)
	oGrpVigencia:cName := "oGrpVigencia"
	oGrpVigencia:cCaption := STR0165 //"Vigência X Período X Turma"
	oGrpVigencia:nLeft := 2
	oGrpVigencia:nTop := 29
	oGrpVigencia:nWidth := 564
	oGrpVigencia:nHeight := 133
	oGrpVigencia:lShowHint := .F.
	oGrpVigencia:lReadOnly := .F.
	oGrpVigencia:Align := 0
	oGrpVigencia:lVisibleControl := .T.
	
	oCVigenc := TCOMBOBOX():Create(oDlgVig)
	oCVigenc:cName := "oCVigenc"
	oCVigenc:nLeft := 10
	oCVigenc:nTop := 62
	oCVigenc:nWidth := 340
	oCVigenc:nHeight := 21
	oCVigenc:lShowHint := .F.
	oCVigenc:lReadOnly := .F.
	oCVigenc:Align := 0
	oCVigenc:cVariable := "cVigencia"
	oCVigenc:bSetGet := {|u| If(PCount()>0, cVigencia:=u, cVigencia) }
	oCVigenc:aItems := aVigencia
	oCVigenc:lVisibleControl := .T.
	oCVigenc:nAt := 0
	oCVigenc:bChange := {|| ACAltInfo( Substr(cVigencia,1,Tamsx3("JBE_CODCUR")[1]),cPerlAn ) }
	
	if Len(aVigencia) > 1
		oCVigenc:bWhen := {|| .T. }
	endif
	
	oGetPerlet := TGET():Create(oDlgVig)
	oGetPerlet:cName := "oGetPerlet"
	oGetPerlet:nLeft := 358
	oGetPerlet:nTop := 60
	oGetPerlet:nWidth := 39
	oGetPerlet:nHeight := 21
	oGetPerlet:lShowHint := .F.
	oGetPerlet:lReadOnly := .F.
	oGetPerlet:Align := 0
	oGetPerlet:lVisibleControl := .T.
	oGetPerlet:bSetGet := {|u| If(PCount()>0,cPerlAn:=u,cPerlAn) }
	oGetPerlet:cVariable := "cPerlAn"
	oGetPerlet:Picture := PesqPict("JBE","JBE_PERLET")
	oGetPerlet:bWhen := {|| .T. }
	oGetPerlet:lPassword := .F.
	oGetPerlet:lHasButton := .F.
	oGetPerlet:bChange := {|| ACValidPT( cVigencia, cPerlAn, cTurlAn ) }
	
	//Variáveis que serão utilizadas durante filtros relativos a Turma
	cSemestre := cPerlAn
	cCombVig  := cVigencia
	lVigent   := .T.
	cUnidad   := Posicione("JAH",1,xFilial("JAH")+cCombVig,"JAH_UNIDAD")
	cCombVig  := Substr(cCombVig,1,Tamsx3("JBE_CODCUR")[1])
	
	oSPerTurma := TSAY():Create(oDlgVig)
	oSPerTurma:cName := "oSPerTurma"
	oSPerTurma:cCaption := STR0166 //"Período / Turma"
	oSPerTurma:nLeft := 357
	oSPerTurma:nTop := 43
	oSPerTurma:nWidth := 82
	oSPerTurma:nHeight := 17
	oSPerTurma:lShowHint := .F.
	oSPerTurma:lReadOnly := .F.
	oSPerTurma:Align := 0
	oSPerTurma:lVisibleControl := .T.
	oSPerTurma:lWordWrap := .F.
	oSPerTurma:lTransparent := .F.
	//Turma
	@ 030,203 MsGet oGetTurma Var cTurlAn Size 003,005 COLOR CLR_BLACK PIXEL F3 "J69" OF oDlgVig
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Montagem de ListBox que demonstra detalhes relativos ao Curso Vigente³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 043,005 ListBox oListDet Var cListDet Fields HEADER ACVerSX3C("JAR_DATA1"),ACVerSX3C("JAR_DATA2"),ACVerSX3C("JAR_ANOLET"),ACVerSX3C("JAR_PERIOD"),ACVerSX3C("JAR_CARGA");
	Size 270,032 Of oDlgVig Pixel
	
	//Verifica Analises de Grade disponíveis para o Aluno
	JAR->( dbSetOrder(1) )
	JAR->( dbSeek(xFilial("JAR")+cCombVig ) )
	
	while JAR->( !eof() .and. JAR_FILIAL+JAR_CODCUR == xFilial("JCS")+cCombVig )
		//Listagem das informações relativas ao período de ínico da Vigência
		Aadd( aListDet, { 	JAR->JAR_DATA1,;
		JAR->JAR_DATA2,;
		JAR->JAR_ANOLET,;
		JAR->JAR_PERIOD,;
		JAR->JAR_CARGA } )
		JAR->( dbSkip() )
	end
	
	if Len(aListDet) > 0
		For nInd := 1 To Min( Len(aListDet), 1)
			aAdd( aListGer, {aListDet[nInd,1],;
			aListDet[nInd,2],;
			aListDet[nInd,3],;
			aListDet[nInd,4],;
			aListDet[nInd,5] })
		next nInd
	endif
	// Montagem do ListBox com alimentacao inicial do array em branco //ON CHANGE ACListSem( iif(!Empty(aListDes[oListDes:nAT,01]),aListDes[oListDes:nAT,01],"") )
	if Len(aListGer) == 0
		oListDet:SetArray(aListGer)
		Aadd(aListGer,{ "",;
		"",;
		"",;
		"",;
		"" })
		oListDet:bLine := {|| {aListGer[oListDet:nAT,01],;
		aListGer[oListDet:nAT,02],;
		aListGer[oListDet:nAT,03],;
		aListGer[oListDet:nAT,04],;
		aListGer[oListDet:nAT,05]}}
	else
		//Preenche informações relativas a Análise de Grade Curricular
		oListDet:SetArray(aListGer)
		oListDet:bLine := {|| {aListGer[oListDet:nAT,01],;
		aListGer[oListDet:nAT,02],;
		aListGer[oListDet:nAT,03],;
		aListGer[oListDet:nAT,04],;
		aListGer[oListDet:nAT,05]}}
	endif
	oListDet:Refresh()
	
	oDlgVig:bInit := {|| EnchoiceBar(oDlgVig, { || nOpca:=1, oDlgVig:End() }, { || oDlgVig:End() }) }
	oDlgVig:Activate()
	
	if nOpca == 1
		//Grava alterações relativas a Análise de Grade Curricular
		ACGrvAnT( cTurlAn,cPerlAn,cVigencia,JCS->JCS_NUMRA,cAnalise,@oDlgVig )
	endif
	
endif

Return lRet  



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACValidPT ºAutor  ³Denis D. Almeida    º Data ³  02/03/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validação de Período letivo e Turma para o Curso em questão º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACValidPT( cVigencia, cPerlAn, cTurlAn )
//Declaração de vari´vaies Locais
Local lRet   	:= .T.
Local cCursoVig := Substr(cVigencia,1,TamSx3("JBE_CODCUR")[1])
Local lValidPT  := .F.

if !Empty(cPerlAn) .and. !Empty(cTurlAn)
	JBO->( dbSetOrder(1) )
	JBO->( dbSeek(xFilial("JBO")+cCursoVig ) )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existem ocorrências de Período Letivo e Turma para o Curso Vigente em questão³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	while JBO->( !eof() .and. JBO_FILIAL+JBO_CODCUR == xFilial("JBO")+cCursoVig )
		if Alltrim(JBO->JBO_CODCUR+JBO->JBO_PERLET+JBO->JBO_TURMA) == Alltrim(cCursoVig+cPerlAn+cTurlAn)
			lValidPT := .T.
		endif
		JBO->( dbSkip() )
	end
	                                                                                                                                  
	if !lValidPT                                                                                                                      
		Aviso(STR0036,STR0167,{"OK"}) //"Aviso"###"Para prosseguir indique corretamente o Período Letivo e Turma para inicio do processamento da Trasferência"
	    lRet := .F.
	endif
else
	Aviso(STR0036,STR0167,{"OK"}) //"Aviso"###"Para prosseguir indique corretamente o Período Letivo e Turma para inicio do processamento da Trasferência"
	lRet := .F.
endif

Return lRet 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACGrvAnT  ºAutor  ³Denis D. Almeida    º Data ³  02/03/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua manutenções relativas ao cadastro de Análise de Gradeº±±
±±º          ³por funcionário dos Departametnos afins                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACGrvAnT( cTurlAn,cPerlAn,cVigencia,cNumraV,cAnalise,oDlgVig)
//Declaração de Vari´vaeis Locais
Local cCursoVig := Substr(cVigencia,1,TamSx3("JBE_CODCUR")[1])
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Processamento de Gravação de informações relativas a Análise de Grade em questão³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Begin Transaction
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua gravação de informações relativas ao cadastro de Curso Vigente³
//³Período Letivo e Turma efetuado por funcionário da Secretaria ou     ³
//³Departamentos afins.                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JCS->( dbSetOrder(5) )
JCS->( dbSeek(xFilial("JCS")+cAnalise ) )

RecLock("JCS",.F.)
JCS->JCS_CURSO := cCursoVig
JCS->JCS_SERIE := cPerlAn
JCS->JCS_TURMA := cTurlAn
JCS->( MsUnlock() )

End Transaction  

Return Nil 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACVerSX3C ºAutor  ³Denis D. Almeida    º Data ³  28/11/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Pega Descrição do Campo Existente no SX3                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educaional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACVerSX3C( cCampo )

Local cDescri := ""

dbSelectArea( "SX3" )
dbSetOrder( 2 )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pega Valor existente na variavel cCampo para posterior Montagem de Tela³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if SX3->( dbSeek( cCampo ) )
	cDescri := Alltrim(SX3->X3_TITULO)
endif

Return cDescri  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAltInfo ºAutor  ³Denis D. Almeida    º Data ³  07/03/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Filtra detalhmaneto referente ao Curso                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAltInfo( cCVig,cSemestre )
                                //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variveis Locais³
                                //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lRet := .T.
Local nInd := 0     

//Verifica Analises de Grade disponíveis para o Aluno
JAR->( dbSetOrder(1) )
JAR->( dbSeek(xFilial("JAR")+cCVig ) )

aListDet := {}
aListGer := {}
while JAR->( !eof() .and. JAR_FILIAL+JAR_CODCUR == xFilial("JCS")+cCVig )
	//Listagem das informações relativas ao período de ínico da Vigência
	Aadd( aListDet, { 	JAR->JAR_DATA1,;
						JAR->JAR_DATA2,;
						JAR->JAR_ANOLET,;
						JAR->JAR_PERIOD,;
						JAR->JAR_CARGA } )
	JAR->( dbSkip() )
end

if Len(aListDet) > 0
   For nInd := 1 To Min( Len(aListDet), 1)
       aAdd( aListGer, {aListDet[nInd,1],;
       					aListDet[nInd,2],;
       					aListDet[nInd,3],;
       					aListDet[nInd,4],;
       					aListDet[nInd,5] })
   next nInd
endif        
// Montagem do ListBox com alimentacao inicial do array em branco //ON CHANGE ACListSem( iif(!Empty(aListDes[oListDes:nAT,01]),aListDes[oListDes:nAT,01],"") ) 
if Len(aListGer) == 0
	oListDet:SetArray(aListGer)
	Aadd(aListGer,{ "",;
	"",;
	"",;
	"",;
	"" })
	oListDet:bLine := {|| {aListGer[oListDet:nAT,01],;
	aListGer[oListDet:nAT,02],;
	aListGer[oListDet:nAT,03],;
	aListGer[oListDet:nAT,04],;
	aListGer[oListDet:nAT,05]}}
else
    //Preenche informações relativas a Análise de Grade Curricular
    oListDet:SetArray(aListGer) 
    oListDet:bLine := {|| {aListGer[oListDet:nAT,01],;
	aListGer[oListDet:nAT,02],;
	aListGer[oListDet:nAT,03],;
	aListGer[oListDet:nAT,04],;
	aListGer[oListDet:nAT,05]}}
endif  
oListDet:Refresh()
//Zera valores
cCombVig  := ""
lVigent   := .T.
cUnidad   := ""
cCombVig  := ""
//Variáveis que serão utilizadas durante filtros relativos a Turma
cCombVig  := cCVig 
cSemestre := cSemestre
lVigent   := .T.
cUnidad   := Posicione("JAH",1,xFilial("JAH")+cCVig,"JAH_UNIDAD") 
cCombVig  := Substr(cCVig,1,Tamsx3("JBE_CODCUR")[1])

Return lRet 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o     ³ ACXBJ2BJH3 ³ Autor ³ Luis Ricardo Cinalli ³ Data ³ 18/08/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o  ³ Pesquisa SXB customizada para exibir Tab. SRA-Cad. Funcio-  ³±±
±±³           ³ narios ou Tab. JH3 - Cad. Professores. Eh necessario fazer  ³±±
±±³           ³ a validacao do retorno da consulta no valid do campo chama- ³±±
±±³           ³ dor conforme regras individuais.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ ACXBJ2BJH3( )                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso        ³ Gestao Educacional                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACXBJ2BJH3( )
Local xRet

// Executa a Consulta Padrao do parametro conforme a existencia da tabela JH3 no banco
xRet := ConPad1( ,,, IIf( TCCanOpen(RetSqlName('JH3')), "JH3", "J2B" ),,, .F. ) 

Return( xRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o     ³ ACAulasMes ³ Autor ³ Alberto Deviciente   ³ Data ³ 25/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o  ³ Define o maximo de faltas que podem ser apontadas para os   ³±±
±±³           ³ alunos quando o tipo de apontamento for do tipo Mensal      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ACAulasMes(cCodCur, cPerLet, cTurma, cHabili, cDiscip, dData)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso        ³ Gestao Educacional                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß 
/*/
Function ACAulasMes( cCodCur, cPerLet, cTurma, cHabili, cDiscip, dData, cSubTur )
Local aAulas		:= {}
Local nAulasMes		:= 0 
Local aDayOff		:= {}
Local nLastDay  	:= 0
Local i				:= 0
Local nPrimDiaMes
Local nUltDiaMes
Local j 		  	:= 0
Local cDiaSemAnt  	:=""
Local nAulaDiaSem 	:= 0 
Local cQuery	  	:= ""
Local lNaoLetivo  	:= .F.
Local aHoras		:= {}
Local cTipGrd		:= ""
Local dDataFim		:= LastDay(dData)

default cSubTur	:= space(4)
JAH->(DbSetOrder(1))
JAH->(DbSeek(xFilial("JAH") + cCodCur))
cTipGrd 			:= Iif(JAF->( FieldPos( "JAF_TIPGRD" ) ) > 0, Posicione("JAF",1,xFilial("JAF") + JAH->(JAH_CURSO + JAH_VERSAO), "JAF_TIPGRD"), "1")

if Empty(dData)
	M->JCG_DATA := dDatabase	
	Return
endif

JAR->( dbSetOrder(1) )
JAR->( dbSeek( xFilial("JAR")+cCodCur+cPerLet+cHabili ) )

JBV->( dbSetOrder(1) )
JBV->( dbSeek(xFilial("JBV")+JAR->JAR_CALACA) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta array aDayOut com os feriados do calendario academico em uso.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
while JBV->( !eof() ) .and. JBV->( JBV_FILIAL+JBV_COD ) == xFilial("JBV")+JAR->JAR_CALACA
	aAdd( aDayOff, { JBV->JBV_DTINI, JBV->JBV_DTFIM } )
	JBV->( dbSkip() )
end

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Query para retornar a grade de aulas do curso selecionado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTipGrd == "1"
	cQuery := "select JBL_CODDIS, JBL_CODCUR, JBL_PERLET, JBL_HABILI, JBL_TURMA, JBL_DIASEM, JBL_HORA1, JBL_HORA2 "
	If lSubTurma
		cQuery += ", JBL_SUBTUR "
	Endif
	cQuery += " from " + RetSqlName("JBL")  
	cQuery += " where JBL_FILIAL = '"+xFilial("JC7")+"' and D_E_L_E_T_ = ' ' "
	cQuery += "   and JBL_CODCUR = '"+cCodCur+"' "
	cQuery += "   and JBL_PERLET = '"+cPerLet+"' "
	cQuery += "   and JBL_HABILI = '"+cHabili+"' "
	cQuery += "   and JBL_TURMA  = '"+cTurma+"'  "
	cQuery += "   and JBL_CODDIS = '"+cDiscip+"' "
	If lSubTurma
		cQuery += "   and JBL_SUBTUR = '"+cSubTur+"' "
	Endif
	cQuery += " order by JBL_CODDIS, JBL_CODCUR, JBL_PERLET, JBL_HABILI, JBL_TURMA, JBL_DIASEM"
	If lSubTurma
		cQuery += ", JBL_SUBTUR "
	Endif
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "QRYAULAS", .F., .F. )
	
	while QRYAULAS->( !eof() )
		
		if cDiaSemAnt <> QRYAULAS->JBL_DIASEM
		    nAulaDiaSem := 2 
			aAdd( aAulas, {Val(QRYAULAS->JBL_DIASEM), nAulaDiaSem } )
		else 
			aAulas[Len(aAulas),2] += nAulaDiaSem
		endif
			
		cDiaSemAnt := QRYAULAS->JBL_DIASEM
		aAdd( aHoras, ACHoras( QRYAULAS->JBL_CODCUR, QRYAULAS->JBL_HORA1, QRYAULAS->JBL_HORA2,,cPerlet,cHabili ) )
			
		QRYAULAS->( DbSkip() )
	end
	
	QRYAULAS->( dbCloseArea() )
	
	//Pega a ultima data do mes
	nLastDay := LastDay(dData)
	
	//Pega o ultimo dia do mes e que seja valido no periodo letivo
	if month(JAR->JAR_DATA2) == month(dData)
		nUltDiaMes := DAY(JAR->JAR_DATA2)
	else
	nUltDiaMes := DAY(nLastDay)
	endif
	
	//Pega a primeira data do mes
	dData := FirstDay(dData)
	
	//Pega o primeiro dia do mes e que seja valido no periodo letivo
	if month(JAR->JAR_DATA1) == month(dData)
		nPrimDiaMes := DAY(JAR->JAR_DATA1)
	else
		nPrimDiaMes := DAY(dData)
	endif
	
	for i := nPrimDiaMes To nUltDiaMes
		if aScan( aDayOff, {|x| dData >= x[1] .and. dData <= x[2]} ) > 0 //Verifica se possui dia nao letivo
			lNaoLetivo := .T.
		else
			lNaoLetivo := .F.
		endif
		for j := 1 to Len(aAulas)
			if aAulas[j][1] == Dow(dData)
				if lNaoLetivo
					lNaoLetivo := .F.			
					Exit
				endif         
				
				nAulasMes += if( aAulas[j][2] > len(aHoras), aAulas[j][2], 2 )
			endif
		next j
		dData := dData + 1
	Next i
Else
	cQuery := "select JD2_CODDIS, JD2_CODCUR, JD2_PERLET, JD2_HABILI, JD2_TURMA, JD2_DATA, JD2_HORA1, JD2_HORA2 "
	If lSubTurma
		cQuery += ", JD2_SUBTUR "
	Endif
	cQuery += " from " + RetSqlName("JD2")  
	cQuery += " where JD2_FILIAL = '"+xFilial("JC7")+"' and D_E_L_E_T_ = ' ' "
	cQuery += "   and JD2_CODCUR = '"+cCodCur+"' "
	cQuery += "   and JD2_PERLET = '"+cPerLet+"' "
	cQuery += "   and JD2_HABILI = '"+cHabili+"' "
	cQuery += "   and JD2_TURMA  = '"+cTurma+"'  "
	cQuery += "   and JD2_CODDIS = '"+cDiscip+"' "
	If lSubTurma
		cQuery += "   and JD2_SUBTUR = '"+cSubTur+"' "
	Endif
	cQuery += "   and JD2_DATA BETWEEN '" + DTOS(dData) + "' AND '" + DTOS(dDataFim) + "' "
	cQuery += " order by JD2_CODDIS, JD2_CODCUR, JD2_PERLET, JD2_HABILI, JD2_TURMA "
	If lSubTurma
		cQuery += ", JD2_SUBTUR "
	Endif
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "QRYAULAS", .F., .F. )
	
	while QRYAULAS->( !eof() )
		if aScan( aDayOff, { |x| Dtos(x[1]) >= QRYAULAS->JD2_DATA .And. DtoS(x[2]) <= QRYAULAS->JD2_DATA }) == 0
			aAdd( aHoras, ACHoras( QRYAULAS->JD2_CODCUR, QRYAULAS->JD2_HORA1, QRYAULAS->JD2_HORA2,,cPerlet,cHabili ) )
		endif
		QRYAULAS->( DbSkip() )
	end
	QRYAULAS->( dbCloseArea() )	

	aEval( aHoras, {|x| nAulasMes += x } )
	
Endif

DbSelectArea("JA2")

Return Round(nAulasMes, 0)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACMensValiºAutor  ³Denis D. Almeida    º Data ³  26/05/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Montagem de Interface para Processamento de Geração de Matriº±±
±±º          ³cula Automatica e Encerramento de Notas.                    º±±
±±º          ³Nos casos de Inconsistências				                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACMensVali(cNumraD,cNumraA,cCursD,cCursoA,cPerletD,cPerletA,cTurmaD,cTurmaA,cDiscipD,cDiscipA,cAnoletD,cAnoLetA,cPeriodD,cPeriodA,lFiltro)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Declaração de Variaveis Locais³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lRet 	   		:= .T. 
Local cQuery   		:= ""
Local cArqTrbI 		:= CriaTrab(,.F.)
Local aButtons		:= {}    
Local nX			:= 0                                                                                                              
Local aCpoGDa   	:= {"JC7_DISCIP","JC7_DDISCI","JC7_SITDIS","JC7_SITUAC","JC7_OUTCUR","JC7_DCURSO","JC7_OUTPER","JC7_OUTHAB","JC7_DHABIL","JC7_OUTTUR"}                                                                                                 
Local aCpoAlu       := {"JA2_NUMRA","JA2_NOME","JBE_ATIVO","JBE_SITUAC","JBE_CODCUR","JBE_DCURSO","JBE_PERLET","JBE_HABILI","JBE_DHABIL","JBE_TURMA"}
Local _oDlg                                                                                                  
Local aHeaderA   	:= {}               
Local aColsA     	:= {} 
Local cRaNum        := ""  
Local aAux          := {}  
Local nUsado        := 0  
Local nUsadoA       := 0 
Local nPosCampo     := 0
Local nA            := 0  
Local nSuperior 	:= 085           
Local nEsquerda 	:= 004           
Local nInferior 	:= 171           
Local nDireita  	:= 336           
Local nOpc                                                                        
Local cLinhaOk  	:= "AllwaysTrue"    
Local cTudoOk   	:= "AllwaysTrue"    
Local cIniCpos 	 	:= ""                                                                                               
Local aAlter   	 	:= {""}
Local nFreeze   	:= 000              
Local nMax      	:= 000              
Local cCampoOk  	:= "AllwaysTrue"    
Local cSuperApagar 	:= ""               
Local cApagaOk     	:= "AllwaysTrue" 
Local cDisc         := "" 
Local aSize1 		:= MsAdvSize()					// Array contendo Tamanho da Tela
Local aInfo1		:= {}							// Array Auxiliar do Tamanho da Tela
Local aInfo2		:= {}							// Array Auxiliar do Tamanho da Tela
Local aPosObj1		:= {}							// Array Coordenadas da Janela
Local aObjects1		:= {} 							// Array Coordenadas dos Objetos
Local aObjects2		:= {} 							// Array Coordenadas dos Objetos      
Local cUsado        := ""
Local cReserv       := ""
Local oAluD
Local cAluD         := Space(Tamsx3("JA2_NUMRA")[1])  
Local oAluA
Local cAluA         := Space(Tamsx3("JA2_NUMRA")[1])    
Local oPerD
Local cPerD         := Space(2)  
Local oPerA
Local cPerA         := Space(2)
Local oTurD
Local cTurD         := Space(3)  
Local oTurA
Local cTurA         := Space(3) 
Local oCurD
Local cCurD         := Space(6)  
Local oCurA
Local cCurA         := Space(6)
Local oDisD
Local cDisD         := Space(Tamsx3("JC7_DISCIP")[1])  
Local oDisA
Local cDisA         := Space(Tamsx3("JC7_DISCIP")[1])     
Local oMenu
//Variaveis Private
Private INCLUI 		:= .T.
Private oGet    
Private oGetA
Private nTotAl      := 0
Private nTotDisc    := 0
Private oTotDisc   
Private oTotAl 
Private nTotGrade   := 0
Private oTotGrade
Private oListDes
Private cListDes    := ""
Private aListDes    := {}     
Private aHeader   	:= {}               
Private aCols     	:= {}  
Private cCodAlu     := Space(Tamsx3("JA2_NUMRA")[1])
Private oCodAlu                                        
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao de aRotina pois havia a necessidade para posterior Montagem de GetDados no Sistema            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aRotina  	:= {	{ STR0001, "AxPesqui" , 0, 1 },; 	// "Pesquisar"
{ STR0002, "", 0, 2 },;  			// "Visualizar"
{ STR0003, "", 0, 3 },;  			// "Incluir"
{ STR0004, "", 0, 4 },;  			// "Alterar"
{ STR0005, "", 0, 5 },;  			// "Excluir"
{ STR0009, "", 0, 6 } }  			// "Legenda"
//******************************************************************************************************************
// Adiciona Objetos para Calculo da Area com base no Resultado da MsAdvSize()
//******************************************************************************************************************
aAdd( aObjects1, { 100, 100, .T., .T. } )     		// Objeto Central
aAdd( aObjects1, { 120, 100, .F., .T. } )			// Obejto Lateral		

aSize1[2]	:= aSize1[2] - 12						// Desconsidera a ToolBar Default do Protheus
aInfo1		:= { aSize1[ 1 ], aSize1[ 2 ], aSize1[ 3 ], aSize1[ 4 ], 2, 2 }
aPosObj1	:= MsObjSize( aInfo1, aObjects1,, .T. ) 
//******************************************************************************************************************
// Adiciona Objetos para Calculo da Area com base no Resultado do Objeto Central
//******************************************************************************************************************
aInfo2		:= { aPosObj1[1,2], aPosObj1[1,1], aPosObj1[1,4], aPosObj1[1,3], 0, 0 }
aAdd( aObjects2, { 100, 060, .T., .F. } )
aAdd( aObjects2, { 100, 018, .T., .F. } )
aAdd( aObjects2, { 100, 050, .T., .T. } )
aAdd( aObjects2, { 100, 050, .T., .T. } )
aPosObj2	:= MsObjSize( aInfo2, aObjects2, .T. ) 
//Valores correspondentes 
//Variaveis Pergunte
cAluD := cNumraD
cAluA := cNumraA
cPerD := cPerletD
cPerA := cPerletA 
cTurD := cTurmaD 
cTurA := cTurmaA    
cCurD := cCursD
cCurA := cCursoA  
cDisD := cDiscipD
cDisA := cDiscipA
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chamada de Query que efetua a validação e filtros relativos  ³
//³a situação das Disciplinas e quais delas sofrerão impacto com³
//³o Encerramento de Notas / ou Promoção.                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACQueryMs(cQuery,cArqTrbI,cNumraD,cNumraA,cCursD,cCursoA,cPerletD,cPerletA,cTurmaD,cTurmaA,cDiscipD,cDiscipA)
/**********************************************************************************************/
//Montagem do aHeader Alunos
DbSelectArea("SX3")
SX3->(DbSetOrder(2)) //Campo
For nX := 1 to Len(aCpoAlu)
	If SX3->(DbSeek(aCpoAlu[nX]))
		nUsadoA++
		Aadd(aHeaderA,{ AllTrim(X3Titulo()),;
		SX3->X3_CAMPO	,;
		SX3->X3_PICTURE,;
		SX3->X3_TAMANHO,;
		SX3->X3_DECIMAL,;
		SX3->X3_VALID	,;
		SX3->X3_USADO	,;
		SX3->X3_TIPO	,;
		SX3->X3_F3 		,;
		SX3->X3_CONTEXT,;
		SX3->X3_CBOX	,;
		SX3->X3_RELACAO})
	Endif
Next nX
/**********************************************************************************************/
If SX3->( dbSeek("JC7_SITUAC") )
	cUsado	:= SX3->X3_USADO
	cReserv	:= SX3->X3_RESERV
EndIf  
//Montagem do aHeader Disciplinas
DbSelectArea("SX3")
SX3->(DbSetOrder(2)) //Campo
For nX := 1 to Len(aCpoGDa)
	if !Alltrim(aCpoGDa[nX]) $ "JC7_DCURSO/JC7_DHABIL"
		If SX3->(DbSeek(aCpoGDa[nX]))
			nUsado++
			Aadd(aHeader,{ AllTrim(X3Titulo()),;
			SX3->X3_CAMPO	,;
			SX3->X3_PICTURE,;
			SX3->X3_TAMANHO,;
			SX3->X3_DECIMAL,;
			SX3->X3_VALID	,;
			SX3->X3_USADO	,;
			SX3->X3_TIPO	,;
			SX3->X3_F3 		,;
			SX3->X3_CONTEXT,;
			SX3->X3_CBOX	,;
			SX3->X3_RELACAO})
		Endif
	elseif Alltrim(aCpoGDa[nX]) $ "JC7_DCURSO"
		//Adição de Campos relativos a outros Cursos Descricao
		AaDD( aHeader, { "Descricao","JC7_DCURSO","@!",30,0,"",cUsado,"C","","","",""} )
	elseif Alltrim(aCpoGDa[nX]) $ "JC7_DHABIL"
		AaDD( aHeader, { "Descricao","JC7_DHABIL","@!",30,0,"",cUsado,"C","","","",""} )
	endif
Next nX
/**********************************************************************************************/  
//Joga o ponteiro no incio do arquvio
(cArqTrbI)->( dbGoTop() )
While (cArqTrbI)->( !eof() )
	//Montagem de ListBox de Alunos
	if cRANum <> (cArqTrbI)->JBE_NUMRA
		//Preenche Array de Disciplinas na GetDados para Posteriores Filtros
		Aadd(aColsA, Array(nUsadoA + 1))
		For nA := 1 To Len(aHeaderA)
			If aHeaderA[nA][10] <> "V"
				if Alltrim(aHeaderA[nA][2]) == "JA2_NUMRA"
					aColsA[Len(aColsA)][nA] := (cArqTrbI)->JBE_NUMRA
				elseif Alltrim(aHeaderA[nA][2]) == "JA2_NOME"
					aColsA[Len(aColsA)][nA] := Posicione("JA2",1,xFilial("JA2")+(cArqTrbI)->JBE_NUMRA,"JA2_NOME")
				elseif Alltrim(aHeaderA[nA][2]) == "JBE_ATIVO"
					aColsA[Len(aColsA)][nA] := (cArqTrbI)->JBE_ATIVO
				elseif Alltrim(aHeaderA[nA][2]) == "JBE_SITUAC"
					aColsA[Len(aColsA)][nA] := (cArqTrbI)->JBE_SITUAC
				elseif Alltrim(aHeaderA[nA][2]) == "JBE_CODCUR"
					aColsA[Len(aColsA)][nA] := (cArqTrbI)->JBE_CODCUR
				elseif Alltrim(aHeaderA[nA][2]) == "JBE_PERLET"
					aColsA[Len(aColsA)][nA] := (cArqTrbI)->JBE_PERLET
				elseif Alltrim(aHeaderA[nA][2]) == "JBE_HABILI"
					aColsA[Len(aColsA)][nA] := (cArqTrbI)->JBE_HABILI
				elseif Alltrim(aHeaderA[nA][2]) == "JBE_TURMA"
					aColsA[Len(aColsA)][nA] := (cArqTrbI)->JBE_TURMA 			
				endif
			Elseif Alltrim(aHeaderA[nA][2]) == "JBE_DCURSO"
				aColsA[Len(aColsA)][nA] := Posicione("JAH",1,xFilial("JAH")+(cArqTrbI)->JBE_CODCUR,"JAH_DESC")
			else
				aColsA[Len(aColsA)][nA] := CriaVar(aHeaderA[nA][2])
			EndIf
		Next nA
		aColsA[Len(aColsA)][nUsadoA + 1] := .F.
		nTotAl++
		cRANum := (cArqTrbI)->JBE_NUMRA
	endif
	//Montagem do aCols de Disciplinas e situações relativas as mesmas
	if cDisc <> (cArqTrbI)->JC7_DISCIP
		//Preenche Array de Disciplinas na GetDados para Posteriores Filtros
		Aadd(aCols, Array(Len(aHeader) + 1))
		For nA := 1 To Len(aHeader)
			If aHeader[nA][10] <> "V"
				if Alltrim(aHeader[nA][2]) == "JC7_DISCIP"
					aCols[Len(aCols)][nA] := (cArqTrbI)->JC7_DISCIP
				elseif Alltrim(aHeader[nA][2]) == "JC7_SITDIS"
					aCols[Len(aCols)][nA] := Lower(Tabela("F3",(cArqTrbI)->JC7_SITDIS,.F.))
				elseif Alltrim(aHeader[nA][2]) == "JC7_SITUAC"
					aCols[Len(aCols)][nA] := (cArqTrbI)->JC7_SITUAC				
				elseif Alltrim(aHeader[nA][2]) == "JC7_OUTCUR"
					aCols[Len(aCols)][nA] := (cArqTrbI)->JC7_OUTCUR
				elseif Alltrim(aHeader[nA][2]) == "JC7_DCURSO"
					aCols[Len(aCols)][nA] := Posicione("JAH",1,xFilial("JAH")+(cArqTrbI)->JC7_OUTCUR,"JAH_DESC")
				elseif Alltrim(aHeader[nA][2]) == "JC7_OUTPER"
					aCols[Len(aCols)][nA] := (cArqTrbI)->JC7_OUTPER
				elseif Alltrim(aHeader[nA][2]) == "JC7_OUTHAB"
					aCols[Len(aCols)][nA] := (cArqTrbI)->JC7_OUTHAB 
				elseif Alltrim(aHeader[nA][2]) == "JC7_DHABIL"
					aCols[Len(aCols)][nA] := Posicione("JDK",1,xFilial("JDK")+(cArqTrbI)->JC7_OUTHAB,"JDK_DESC")
				elseif Alltrim(aHeader[nA][2]) == "JC7_OUTTUR"
					aCols[Len(aCols)][nA] := (cArqTrbI)->JC7_OUTTUR
				endif
			Elseif Alltrim(aHeader[nA][2]) == "JC7_DDISCI"
				aCols[Len(aCols)][nA] := Posicione("JAE",1,xFilial("JAE")+(cArqTrbI)->JC7_DISCIP,"JAE_DESC")
			Else
				aCols[Len(aCols)][nA] := CriaVar(aHeader[nA][2])
			EndIf
		Next nA
		aCols[Len(aCols)][Len(aHeader) + 1] := .F.	
		cDisc := (cArqTrbI)->JC7_DISCIP
	endif
	(cArqTrbI)->( dbSkip() )
end 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia o aCols, caso esteja em branco.                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(aCols)
	Aadd(aCols, Array(Len(aHeader) + 1))
	For nA := 1 To Len(aHeader)
		if !Alltrim(aHeader[nA][2]) $ "JC7_DCURSO/JC7_DHABIL"
			aCols[1][nA] := CriaVar(aHeader[nA][2])
		elseif Alltrim(aHeader[nA][2]) == "JC7_DDISCI"
			aCols[1][nA] := ""                       
		elseif Alltrim(aHeader[nA][2]) == "JC7_DCURSO"
			aCols[1][nA] := ""                       
		elseif Alltrim(aHeader[nA][2]) == "JC7_DHABIL"
			aCols[1][nA] := ""
		endif
	Next nA
	aCols[1][Len(aHeader)+1] := .F.
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Acols de Alunos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(aColsA)
	Aadd(aColsA, Array(Len(aHeaderA) + 1))
	For nA := 1 To Len(aHeaderA)
	  if Alltrim(aHeaderA[nA][2]) == "JA2_NUMRA" 
	  	aColsA[1][nA] := "" 
	  elseif Alltrim(aHeaderA[nA][2]) == "JBE_DCURSO" 
	  	aColsA[1][nA] := ""
	  else
		aColsA[1][nA] := CriaVar(aHeaderA[nA][2])
	  endif
	Next nA
	aColsA[1][Len(aHeaderA)+1] := .F.
EndIf
aColsA := aSort( aColsA,,, {|x,y| x[1]+x[2] < y[1]+y[2]} ) 
aCols  := aSort( aCols,,, {|x,y| x[2] < y[2]} )
/*********************************************************************************************************************/
// Montagem de Interface Para apresentação de Mensagens específicas em tela
/*********************************************************************************************************************/
DEFINE MSDIALOG _oDlg TITLE OemtoAnsi("Simulação de Encerramento de Notas") FROM  aSize1[7],0 TO aSize1[6],aSize1[5] PIXEL //"Atualiação de Dados"
/*********************************************************************************************************************/
//Filtros relativos ao Pergunte
//Setando valores correspondentes a selecao do Pergunte
@  aPosObj2[2,1]-48  ,aPosObj2[2,2]     TO aPosObj2[2,3]-20, aPosObj1[2,4]+0.5 LABEL STR0173 PIXEL OF _oDlg //"Filtrar"
//RA_________________________________________________________________________________________________________
@  aPosObj2[2,1]-43  ,aPosObj2[2,2]+5   Say STR0174      Size 050,007 COLOR CLR_BLACK PIXEL OF _oDlg //"RA de:"
@  aPosObj2[2,1]-43  ,aPosObj2[2,2]+25  MsGet oAluD Var cAluD Size 042, 007 PIXEL F3 "JA2" OF _oDlg
@  aPosObj2[2,1]-31  ,aPosObj2[2,2]+5   Say STR0175      Size 050,007 COLOR CLR_BLACK PIXEL OF _oDlg //"RA ate:"
@  aPosObj2[2,1]-31  ,aPosObj2[2,2]+25  MsGet oAluA Var cAluA Size 042, 007 PIXEL F3 "JA2" OF _oDlg   
//Perlet_____________________________________________________________________________________________________
@  aPosObj2[2,1]-43  ,aPosObj2[2,2]+75  Say STR0176      Size 050,007 COLOR CLR_BLACK PIXEL OF _oDlg //"PerLet de:"
@  aPosObj2[2,1]-43  ,aPosObj2[2,2]+102 MsGet oPerD Var cPerD Size 015, 007 PIXEL OF _oDlg
@  aPosObj2[2,1]-31  ,aPosObj2[2,2]+75  Say STR0177      Size 050,007 COLOR CLR_BLACK PIXEL OF _oDlg //"PerLet ate:"
@  aPosObj2[2,1]-31  ,aPosObj2[2,2]+102 MsGet oPerA Var cPerA Size 015, 007 PIXEL OF _oDlg  
//Turma______________________________________________________________________________________________________
@  aPosObj2[2,1]-43  ,aPosObj2[2,2]+125 Say STR0178       Size 050,007 COLOR CLR_BLACK PIXEL OF _oDlg //"Turma de:"
@  aPosObj2[2,1]-43  ,aPosObj2[2,2]+150 MsGet oTurD Var cTurD Size 015, 007 PIXEL OF _oDlg
@  aPosObj2[2,1]-31  ,aPosObj2[2,2]+125 Say STR0179      Size 050,007 COLOR CLR_BLACK PIXEL OF _oDlg //"Turma ate:"
@  aPosObj2[2,1]-31  ,aPosObj2[2,2]+150 MsGet oTurA Var cTurA Size 015, 007 PIXEL OF _oDlg
//Curso Padrao_______________________________________________________________________________________________
@  aPosObj2[2,1]-43  ,aPosObj2[2,2]+180 Say STR0180       Size 050,007 COLOR CLR_BLACK PIXEL OF _oDlg //"C.Pdr.de:"
@  aPosObj2[2,1]-43  ,aPosObj2[2,2]+203 MsGet oCurD Var cCurD Size 015, 007 PIXEL F3 "JAF" OF _oDlg
@  aPosObj2[2,1]-31  ,aPosObj2[2,2]+180 Say STR0181      Size 050,007 COLOR CLR_BLACK PIXEL OF _oDlg //"C.Pdr.ate:"
@  aPosObj2[2,1]-31  ,aPosObj2[2,2]+203 MsGet oCurA Var cCurA Size 015, 007 PIXEL F3 "JAF" OF _oDlg
//Disciplina_________________________________________________________________________________________________
@  aPosObj2[2,1]-43  ,aPosObj2[2,2]+243 Say STR0182     Size 050,007 COLOR CLR_BLACK PIXEL OF _oDlg //"Discip. de:"
@  aPosObj2[2,1]-43  ,aPosObj2[2,2]+271 MsGet oDisD Var cDisD Size 042, 007 PIXEL F3 "JAE" OF _oDlg
@  aPosObj2[2,1]-31  ,aPosObj2[2,2]+243 Say STR0183    Size 050,007 COLOR CLR_BLACK PIXEL OF _oDlg //"Discip. ate:"
@  aPosObj2[2,1]-31  ,aPosObj2[2,2]+271 MsGet oDisA Var cDisA Size 042, 007 PIXEL F3 "JAE" OF _oDlg 
//Atualizar__________________________________________________________________________________________________
@  aPosObj2[2,1]-18  ,aPosObj2[2,2]+250  BUTTON STR0184 SIZE 50,009 ACTION;  //"Atualizar Dados"
										MsgRun( STR0185 ,STR0054 , {|| ACFiltVali(cAluD,cAluA,; //"Processando seleção de Alunos"###"Aguarde"
										cCurD,cCurA,cPerD,cPerA,cTurD,;
										cTurA,cDisD,cDisA,cAnoletD,cAnoLetA,;
										cPeriodD,cPeriodA,aHeader,nUsado,aCols,aColsA,aHeaderA,.T.) }) OF _oDlg PIXEL 
/*********************************************************************************************************************/
// Cria as Groups do Sistema
@  aPosObj2[2,1]  ,aPosObj2[2,2]     TO aPosObj2[2,3], aPosObj2[2,4]+0.5 LABEL STR0186 PIXEL OF _oDlg //"Filtros / Alunos"
@  aPosObj1[2,1]+60,aPosObj1[2,2]    GROUP TO aPosObj1[2,3], aPosObj1[2,4] LABEL STR0187 OF _oDlg PIXEL //"Totalizadores"
@  aPosObj1[2,1]+110,aPosObj1[2,2]+2 GROUP TO aPosObj1[2,3]-2, aPosObj1[2,4]-2 LABEL STR0188 OF _oDlg PIXEL //"Não existentes na Grade Atual - Vigente"
@  aPosObj2[2,1]+6,aPosObj2[2,2]+5   Say STR0189      Size 050,007 COLOR CLR_BLACK PIXEL OF _oDlg //"Identificação:"
@  aPosObj2[2,1]+6,aPosObj2[2,2]+50  MsGet oCodAlu Var cCodAlu Size 055, 007 PIXEL F3 "JA2" OF _oDlg; 
                                     valid ACFiltrAl(cCodAlu,@aColsA,cCodAlu,cCodAlu,;
                                                   cCurD,cCurA,cPerD,cPerA,cTurD,cTurA,cDisD,cDisA,;
                                                   cAnoletD,cAnoletA,cPeriodD,cPeriodA,aHeader,nUsado,aCols,aHeaderA,oCodAlu,@cCodAlu)  
/*******************************************************************************************************************/
//Totalizadores
@  aPosObj1[2,1]+67,aPosObj2[3,4]+7     Say STR0190       Size 050,007 COLOR CLR_BLACK PIXEL OF _oDlg //"Qtd.Alunos:"
@  aPosObj1[2,1]+67,aPosObj2[3,4]+55    MsGet oTotAl Var nTotAl Size 025,007 PIXEL OF _oDlg when .F. 
@  aPosObj1[2,1]+80,aPosObj2[3,4]+7     Say STR0191   Size 050,007 COLOR CLR_BLACK PIXEL OF _oDlg //"Qtd.Dsciplinas:"
@  aPosObj1[2,1]+80,aPosObj2[3,4]+55    MsGet oTotDisc Var nTotDisc Size 025,007 PIXEL OF _oDlg when .F. 
@  aPosObj1[2,1]+93,aPosObj2[3,4]+7     Say STR0192   Size 100,007 COLOR CLR_BLACK PIXEL OF _oDlg //"Discip.Grade Ativa:"
@  aPosObj1[2,1]+93,aPosObj2[3,4]+55    MsGet oTotGrade Var nTotGrade Size 025,007 PIXEL OF _oDlg when .F. 
/*******************************************************************************************************************/  
//Montagem da GetDados com Alunos
oGetA:=MsNewGetDados():New(aPosObj2[3,1]+2,aPosObj2[3,2],aPosObj2[3,3],aPosObj2[3,4],Nil,cLinhaOk,cTudoOk,cIniCpos,;
aAlter,nFreeze,nMax,cCampoOk,cSuperApagar,cApagaOk,_oDlg,aHeaderA,aColsA) 
//A cada mudança de seleção
oGetA:oBrowse:bChange:={|| ACFiltVali(	oGetA:aCols[oGetA:nAt, aScan( oGetA:aHeader, {|x| Upper(Alltrim(x[2])) == "JA2_NUMRA" })],;
										oGetA:aCols[oGetA:nAt, aScan( oGetA:aHeader, {|x| Upper(Alltrim(x[2])) == "JA2_NUMRA" })],;
										cCurD,cCurA,cPerD,cPerA,cTurD,;
										cTurA,cDisD,cDisA,cAnoletD,cAnoLetA,;
										cPeriodD,cPeriodA,aHeader,nUsado,aCols,@aColsA,@aHeaderA,,.T.) }
/*******************************************************************************************************************/
//Montagem de Botão com DropMenu 
//Opções de Simulação                       
@  aPosObj2[2,1]-18,aPosObj2[2,2]+185 BUTTON "Opções de Simulação" SIZE 060,009 ACTION; 
									  ACMenuPopT(_oDlg,aHeader,aCols,aColsA,aHeaderA,;
									             aColsA[oGetA:nAt,1],aColsA[oGetA:nAt,1],;
									             cCurD,cCurA,cPerD,cPerA,cTurD,;
										         cTurA,cDisD,cDisA,cAluD,cAluA) OF _oDlg PIXEL 
/*******************************************************************************************************************/
//Cria ListBox com Disciplinas que não fazem parte da Grade de Origem do Aluno JAS
//cursadas em Outras Grades 
@ aPosObj1[2,1]+116,aPosObj2[3,4]+7 ListBox oListDes Var cListDes Fields HEADER STR0193,STR0152 Size 108,080 Of _oDlg Pixel //"Disc."###"Descricao"
oListDes:SetArray(aListDes)
if !len(aListDes) > 0
	Aadd(aListDes,{ "","" })
endif
oListDes:bLine := {|| { aListDes[oListDes:nAT,01],aListDes[oListDes:nAT,02] }}
/*******************************************************************************************************************/      
//Montagem da GetDados Disciplinas
oGet:=MsNewGetDados():New(aPosObj2[4,1]+2,aPosObj2[4,2],aPosObj2[4,3],aPosObj2[4,4],Nil,cLinhaOk,cTudoOk,cIniCpos,;
aAlter,nFreeze,nMax,cCampoOk,cSuperApagar,cApagaOk,_oDlg,aHeader,aCols)                                           
/*******************************************************************************************************************/ 
oGetA:oBrowse:SetFocus()
ACTIVATE MSDIALOG _oDlg CENTERED  ON INIT EnchoiceBar(_oDlg, {|| nOpc := 1,_oDlg:End()},{||nOpc := 2,_oDlg:End()},,aButtons)

Return lRet

  
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACFiltValiºAutor  ³Denis D. Almeida    º Data ³  29/05/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualização conforme filtro selecionado pelo usuario        º±±
±±º          ³GetDados de Disciplinas                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACFiltVali(cNumraD,cNumraA,cCursD,cCursoA,cPerletD,cPerletA,cTurmaD,cTurmaA,cDiscipD,cDiscipA,cAnoletD,cAnoLetA,cPeriodD,cPeriodA,aHeader,nUsado,aCols,aColsA,aHeaderA,lAtualiza,lChange)

Local cQuery   		:= ""
Local cArqTrbI 		:= CriaTrab(,.F.)
Local nA            := 0
Local lExistJAS
Local cRANum        := "" 
Local cDisc         := ""

Default lAtualiza   := .F.
Default lChange     := .F.  

Inclui := .T.
//Zera valor de variavel
nTotDisc  := 0
nTotGrade := 0
aListDes  := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chamada de Query que efetua a validação e filtros relativos  ³
//³a situação das Disciplinas e quais delas sofrerão impacto com³
//³o Encerramento de Notas / ou Promoção.                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACQueryMs(cQuery,cArqTrbI,cNumraD,cNumraA,cCursD,cCursoA,cPerletD,cPerletA,cTurmaD,cTurmaA,cDiscipD,cDiscipA)
//Zera valores do aCols
aCols := {}
//Nos casos de novos filtros
if lAtualiza
	nTotAl    := 0
	aColsA    := {}
endif

JAS->( dbSetOrder(2) )
//Joga o ponteiro no incio do arquvio
(cArqTrbI)->( dbGoTop() )
While (cArqTrbI)->( !eof() )
	if lAtualiza
		//Atualiza as informações relativas aos Alunos no GRID conforme parâmetros selecionados pelo user
		if cRANum <> (cArqTrbI)->JBE_NUMRA
			//Preenche Array de Disciplinas na GetDados para Posteriores Filtros
			Aadd(aColsA, Array(Len(aHeaderA) + 1))
			For nA := 1 To Len(aHeaderA)
				If aHeaderA[nA][10] <> "V"
					if Alltrim(aHeaderA[nA][2]) == "JA2_NUMRA"
						aColsA[Len(aColsA)][nA] := (cArqTrbI)->JBE_NUMRA
					elseif Alltrim(aHeaderA[nA][2]) == "JA2_NOME"
						aColsA[Len(aColsA)][nA] := Posicione("JA2",1,xFilial("JA2")+(cArqTrbI)->JBE_NUMRA,"JA2_NOME")
					elseif Alltrim(aHeaderA[nA][2]) == "JBE_ATIVO"
						aColsA[Len(aColsA)][nA] := (cArqTrbI)->JBE_ATIVO
					elseif Alltrim(aHeaderA[nA][2]) == "JBE_SITUAC"
						aColsA[Len(aColsA)][nA] := (cArqTrbI)->JBE_SITUAC
					elseif Alltrim(aHeaderA[nA][2]) == "JBE_CODCUR"
						aColsA[Len(aColsA)][nA] := (cArqTrbI)->JBE_CODCUR
					elseif Alltrim(aHeaderA[nA][2]) == "JBE_PERLET"
						aColsA[Len(aColsA)][nA] := (cArqTrbI)->JBE_PERLET
					elseif Alltrim(aHeaderA[nA][2]) == "JBE_HABILI"
						aColsA[Len(aColsA)][nA] := (cArqTrbI)->JBE_HABILI
					elseif Alltrim(aHeaderA[nA][2]) == "JBE_TURMA"
						aColsA[Len(aColsA)][nA] := (cArqTrbI)->JBE_TURMA					
					endif
				Elseif Alltrim(aHeaderA[nA][2]) == "JBE_DCURSO"
					aColsA[Len(aColsA)][nA] := Posicione("JAH",1,xFilial("JAH")+(cArqTrbI)->JBE_CODCUR,"JAH_DESC")
				else
					aColsA[Len(aColsA)][nA] := CriaVar(aHeaderA[nA][2])
				EndIf
			Next nA
			aColsA[Len(aColsA)][Len(aHeaderA) + 1] := .F.
			nTotAl++
			cRANum := (cArqTrbI)->JBE_NUMRA
		endif
	endif
	//Nos casos onde a rotina de atualização e executada diretmaente
	if !lAtualiza
		//Montagem do aCols de Disciplinas e situações relativas as mesmas
		if cDisc <> (cArqTrbI)->JC7_DISCIP
			//Preenche Array de Disciplinas na GetDados para Posteriores Filtros
			Aadd(aCols, Array(Len(aHeader) + 1))
			For nA := 1 To Len(aHeader)
				If aHeader[nA][10] <> "V"
					if Alltrim(aHeader[nA][2]) == "JC7_DISCIP"
						aCols[Len(aCols)][nA] := (cArqTrbI)->JC7_DISCIP
					elseif Alltrim(aHeader[nA][2]) == "JC7_SITDIS"
						aCols[Len(aCols)][nA] := Lower(Tabela("F3",(cArqTrbI)->JC7_SITDIS,.F.))
					elseif Alltrim(aHeader[nA][2]) == "JC7_SITUAC"
						aCols[Len(aCols)][nA] := (cArqTrbI)->JC7_SITUAC
					elseif Alltrim(aHeader[nA][2]) == "JC7_OUTCUR"
						aCols[Len(aCols)][nA] := (cArqTrbI)->JC7_OUTCUR
					elseif Alltrim(aHeader[nA][2]) == "JC7_DCURSO"
						aCols[Len(aCols)][nA] := Posicione("JAH",1,xFilial("JAH")+(cArqTrbI)->JC7_OUTCUR,"JAH_DESC")
					elseif Alltrim(aHeader[nA][2]) == "JC7_OUTPER"
						aCols[Len(aCols)][nA] := (cArqTrbI)->JC7_OUTPER
					elseif Alltrim(aHeader[nA][2]) == "JC7_OUTHAB"
						aCols[Len(aCols)][nA] := (cArqTrbI)->JC7_OUTHAB
					elseif Alltrim(aHeader[nA][2]) == "JC7_DHABIL"
						aCols[Len(aCols)][nA] := Posicione("JDK",1,xFilial("JDK")+(cArqTrbI)->JC7_OUTHAB,"JDK_DESC")
					elseif Alltrim(aHeader[nA][2]) == "JC7_OUTTUR"
						aCols[Len(aCols)][nA] := (cArqTrbI)->JC7_OUTTUR
					endif
				Elseif Alltrim(aHeader[nA][2]) == "JC7_DDISCI"
					aCols[Len(aCols)][nA] := Posicione("JAE",1,xFilial("JAE")+(cArqTrbI)->JC7_DISCIP,"JAE_DESC")
				Else
					aCols[Len(aCols)][nA] := CriaVar(aHeader[nA][2])
				EndIf
			Next nA
			aCols[Len(aCols)][Len(aHeader) + 1] := .F.
			cDisc := (cArqTrbI)->JC7_DISCIP
		endif
		//Procura por oCorrencias de Disciplinas que existam na Grade Atual do Aluno
		lExistJAS := JAS->( dbSeek( xFilial("JAS")+aColsA[oGetA:nAt,5]+aColsA[oGetA:nAt,7]+aColsA[oGetA:nAt,8]+(cArqTrbI)->JC7_DISCIP ) )
		while JAS->( !eof() .and. JAS_FILIAL+JAS_CODCUR+JAS_PERLET+JAS_HABILI+JAS_CODDIS == xFilial("JAS")+aColsA[oGetA:nAt,5]+aColsA[oGetA:nAt,7]+aColsA[oGetA:nAt,8]+(cArqTrbI)->JC7_DISCIP )
			nTotGrade++
			JAS->( dbSkip() )
		end
		//Caso a Disciplina não exista na Grade Atual do Curso Vigente
		if !lExistJAS
			aAdd( aListDes, { (cArqTrbI)->JC7_DISCIP,Posicione("JAE",1,xFilial("JAE")+(cArqTrbI)->JC7_DISCIP,"JAE_DESC") } )
		endif
		//Atualização de Totais por Disciplina do Aluno
		nTotDisc++
	endif
	(cArqTrbI)->( dbSkip() )
end 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se chamada de função foi efetuada após a selecao³
//³de filtros pelo botao Atualiza                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lAtualiza 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza a GetDados com item selecionado Alunos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oGetA:aHeader 		:= aClone(aHeaderA)
	oGetA:aCols 		:= aClone(aColsA)
	oGetA:oBrowse:nAt 	:= 1
	oGetA:oBrowse:SetFocus()
	oGetA:oBrowse:Refresh()
	
	(cArqTrbI)->( dbCloseArea() )	
	//Chama Query para o Aluno em foco na GetDados 
	if Len(aColsA) > 0
	ACQueryMs(cQuery,cArqTrbI,aColsA[oGetA:nAt,1],aColsA[oGetA:nAt,1],cCursD,cCursoA,cPerletD,cPerletA,cTurmaD,cTurmaA,cDiscipD,cDiscipA)
	aCols := {}
	(cArqTrbI)->( dbGoTop() )
	While (cArqTrbI)->( !eof() )
		//Montagem do aCols de Disciplinas e situações relativas as mesmas
		if cDisc <> (cArqTrbI)->JC7_DISCIP
			//Preenche Array de Disciplinas na GetDados para Posteriores Filtros
			Aadd(aCols, Array(Len(aHeader) + 1))
			For nA := 1 To Len(aHeader)
				If aHeader[nA][10] <> "V"
					if Alltrim(aHeader[nA][2]) == "JC7_DISCIP"
						aCols[Len(aCols)][nA] := (cArqTrbI)->JC7_DISCIP
					elseif Alltrim(aHeader[nA][2]) == "JC7_SITDIS"
						aCols[Len(aCols)][nA] := Lower(Tabela("F3",(cArqTrbI)->JC7_SITDIS,.F.))
					elseif Alltrim(aHeader[nA][2]) == "JC7_SITUAC"
						aCols[Len(aCols)][nA] := (cArqTrbI)->JC7_SITUAC
					elseif Alltrim(aHeader[nA][2]) == "JC7_OUTCUR"
						aCols[Len(aCols)][nA] := (cArqTrbI)->JC7_OUTCUR
					elseif Alltrim(aHeader[nA][2]) == "JC7_DCURSO"
						aCols[Len(aCols)][nA] := Posicione("JAH",1,xFilial("JAH")+(cArqTrbI)->JC7_OUTCUR,"JAH_DESC")
					elseif Alltrim(aHeader[nA][2]) == "JC7_OUTPER"
						aCols[Len(aCols)][nA] := (cArqTrbI)->JC7_OUTPER
					elseif Alltrim(aHeader[nA][2]) == "JC7_OUTHAB"
						aCols[Len(aCols)][nA] := (cArqTrbI)->JC7_OUTHAB
					elseif Alltrim(aHeader[nA][2]) == "JC7_DHABIL"
						aCols[Len(aCols)][nA] := Posicione("JDK",1,xFilial("JDK")+(cArqTrbI)->JC7_OUTHAB,"JDK_DESC")
					elseif Alltrim(aHeader[nA][2]) == "JC7_OUTTUR"
						aCols[Len(aCols)][nA] := (cArqTrbI)->JC7_OUTTUR
					endif
				Elseif Alltrim(aHeader[nA][2]) == "JC7_DDISCI"
					aCols[Len(aCols)][nA] := Posicione("JAE",1,xFilial("JAE")+(cArqTrbI)->JC7_DISCIP,"JAE_DESC")
				Else
					aCols[Len(aCols)][nA] := CriaVar(aHeader[nA][2])
				EndIf
			Next nA
			aCols[Len(aCols)][Len(aHeader) + 1] := .F.
			cDisc := (cArqTrbI)->JC7_DISCIP
		endif
		//Procura por oCorrencias de Disciplinas que existam na Grade Atual do Aluno
		lExistJAS := JAS->( dbSeek( xFilial("JAS")+aColsA[oGetA:nAt,5]+aColsA[oGetA:nAt,7]+aColsA[oGetA:nAt,8]+(cArqTrbI)->JC7_DISCIP ) )
		while JAS->( !eof() .and. JAS_FILIAL+JAS_CODCUR+JAS_PERLET+JAS_HABILI+JAS_CODDIS == xFilial("JAS")+aColsA[oGetA:nAt,5]+aColsA[oGetA:nAt,7]+aColsA[oGetA:nAt,8]+(cArqTrbI)->JC7_DISCIP )
			nTotGrade++
			JAS->( dbSkip() )
		end
		//Caso a Disciplina não exista na Grade Atual do Curso Vigente
		if !lExistJAS
			aAdd( aListDes, { (cArqTrbI)->JC7_DISCIP,Posicione("JAE",1,xFilial("JAE")+(cArqTrbI)->JC7_DISCIP,"JAE_DESC") } )
		endif
		//Atualização de Totais por Disciplina do Aluno
		nTotDisc++
		(cArqTrbI)->( dbSkip() )
	end
	else
		Aviso("Aviso","Não foram encontradas informações relativas a consulta anteriormente efetuada ! Verifique os ranges informados nos parâmetros, e tente novamente !",{"OK"})
	endif
endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³aCols de Alunos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(aColsA)
	Aadd(aColsA, Array(Len(aHeaderA) + 1))
	For nA := 1 To Len(aHeaderA)
	  if Alltrim(aHeaderA[nA][2]) == "JA2_NUMRA" 
	  	aColsA[1][nA] := "" 
	  elseif Alltrim(aHeaderA[nA][2]) == "JBE_DCURSO" 
	  	aColsA[1][nA] := ""
	  else
		aColsA[1][nA] := CriaVar(aHeaderA[nA][2])
	  endif
	Next nA
	aColsA[1][Len(aHeaderA)+1] := .F.
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia o aCols, caso esteja em branco.                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(aCols)
	Aadd(aCols, Array(Len(aHeader) + 1))
	For nA := 1 To Len(aHeader)
		if !Alltrim(aHeader[nA][2]) $ "JC7_DCURSO/JC7_DHABIL"
			aCols[1][nA] := CriaVar(aHeader[nA][2])
		elseif Alltrim(aHeader[nA][2]) == "JC7_DDISCI"
			aCols[1][nA] := "" 
		elseif Alltrim(aHeader[nA][2]) == "JC7_DCURSO"
			aCols[1][nA] := ""                       
		elseif Alltrim(aHeader[nA][2]) == "JC7_DHABIL"
			aCols[1][nA] := ""
		endif
	Next nA
	aCols[1][Len(aHeader)+1] := .F.
EndIf
aColsA := aSort( aColsA,,, {|x,y| x[1]+x[2] < y[1]+y[2]} )
aCols  := aSort( aCols,,, {|x,y| x[2] < y[2]} )
//Totalizador de Disciplinas
oTotDisc:bSetGet := {|u| If(PCount()>0,nTotDisc:=u,nTotDisc) }
oTotDisc:Picture := PesqPict("JCH","JCH_QTD")
oTotDisc:bWhen := {|| .F. }
oTotDisc:Refresh()
//Totalizador de Disciplinas que existem na Grade onde o Aluno está Ativo
oTotGrade:bSetGet := {|u| If(PCount()>0,nTotGrade:=u,nTotGrade) }
oTotGrade:Picture := PesqPict("JCH","JCH_QTD")
oTotGrade:bWhen := {|| .F. }
oTotGrade:Refresh()
/******************************************************************************************************************/
//Atualiza ListBox
oListDes:SetArray(aListDes)
if !len(aListDes) > 0
	Aadd(aListDes,{ "","" })
endif
oListDes:bLine := {|| { aListDes[oListDes:nAT,01],aListDes[oListDes:nAT,02] }}
oListDes:Refresh()        

if lChange
	//Atualiza campo Get
	cCodAlu := Space(Tamsx3("JBE_NUMRA")[1])
	oCodAlu:Refresh()
endif               
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza a GetDados com item selecionado Alunos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lAtualiza
	oGetA:aHeader 		:= aClone(aHeaderA)
	oGetA:aCols 		:= aClone(aColsA)
	oGetA:oBrowse:nAt 	:= 1
	oGetA:oBrowse:SetFocus()
	oGetA:oBrowse:Refresh()
endif
//******************************************************************************************************************
// Atualiza a GetDados com o aCols preenchido pelo retorno da Query
//******************************************************************************************************************
oGet:aHeader 	:= aClone(aHeader)
oGet:aCols 		:= aClone(aCols)
oGet:oBrowse:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACQueryMs ºAutor  ³Denis D. Almeida    º Data ³  30/05/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Query executada para posterior apresentação de Disciplinas  º±±
±±º          ³que sofrerao o Encerramento de Notas ou Promoção            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACQueryMs(cQuery,cArqTrbI,cNumraD,cNumraA,cCursD,cCursoA,cPerletD,cPerletA,cTurmaD,cTurmaA,cDiscipD,cDiscipA)   

Local lRet := .T.   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Informações relacionadas ao Curso X Aluno para avaliação de   ³
//³consistências e inconsitências no momento da geração de Encer-³
//³ramento e Matrícula.                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := " select  jbe.jbe_numra,  "
cQuery += "         jbe.jbe_codcur, "
cQuery += "         jbe.jbe_perlet, "
cQuery += "         jbe.jbe_turma,  "   
cQuery += "         jbe.jbe_habili, "
cQuery += "         jbe.jbe_tipo,   "
cQuery += "         jbe.jbe_ativo,  "
cQuery += "         jbe.jbe_situac, "
cQuery += "         jc7.jc7_discip, "
cQuery += "         jc7.jc7_sitdis, "
cQuery += "         jc7.jc7_situac, "
cQuery += "         jc7.jc7_outcur, "
cQuery += "         jc7.jc7_outper, "
cQuery += "         jc7.jc7_outhab, "
cQuery += "         jc7.jc7_outtur, "
cQuery += "         jc7.jc7_codcur, "
cQuery += "         jc7.jc7_perlet, "
cQuery += "         jc7.jc7_habili, "
cQuery += "         jc7.jc7_turma   "
cQuery += "    from "+RetSqlName("JBE")+" jbe, "
cQuery += "         "+RetSqlName("JC7")+" jc7, "
cQuery += "         "+RetSqlName("JAH")+" jah "
cQuery += "   where jbe.jbe_filial='"+xFilial("JBE")+"' "
cQuery += "    and  jbe.d_e_l_e_t_<>'*' "
cQuery += "    and  jc7.jc7_filial='"+xFilial("JC7")+"' "
cQuery += "    and  jc7.d_e_l_e_t_<>'*' "
cQuery += "    and  jah.jah_filial='"+xFilial("JAH")+"' "
cQuery += "    and  jah.d_e_l_e_t_<>'*' "
cQuery += "    and  jbe.jbe_numra  = jc7.jc7_numra  "
cQuery += "    and  jbe.jbe_codcur = jc7.jc7_codcur "
cQuery += "    and  jbe.jbe_perlet = jc7.jc7_perlet "
cQuery += "    and  jbe.jbe_turma  = jc7.jc7_turma  "
cQuery += "    and  jbe.jbe_habili = jc7.jc7_habili " 
cQuery += "    and  jbe.jbe_codcur = jah.jah_codigo "
cQuery += "    and  jbe.jbe_numra  between '"+cNumraD+"'  and '"+cNumraA+"'   "
cQuery += "    and  jah.jah_curso  between '"+cCursD+"'   and '"+cCursoA+"'   "
cQuery += "    and  jbe.jbe_perlet between '"+cPerletD+"' and '"+cPerletA+"'  "
cQuery += "    and  jbe.jbe_turma  between '"+cTurmaD+"'  and '"+cTurmaA+"'   "
cQuery += "    and  jc7.jc7_discip between '"+cDiscipD+"' and '"+cDiscipA+"'   "
cQuery += "    and  jbe.jbe_ativo  in ('1') "
cQuery += "    and  jbe.jbe_situac in ('1','2') "       
cQuery += "    and  jc7.jc7_situac in ('1','6') " 
cQuery += "    and  (jc7.jc7_numra not in "
cQuery += "   (select jbs.jbs_numra " 
cQuery += "      from "+RetSqlName("jbs")+" jbs "
cQuery += "     where jbs.jbs_filial = '"+xFilial("JBS")+"' "
cQuery += "       and jbs.jbs_numra  = jc7.jc7_numra  "
cQuery += "       and jbs.jbs_codcur = jc7.jc7_codcur "
cQuery += "       and jbs.jbs_perlet = jc7.jc7_perlet "
cQuery += "       and jbs.jbs_coddis = jc7.jc7_discip "
cQuery += "       and jbs.jbs_turma  = jc7.jc7_turma  "
cQuery += "       and jbs.jbs_habili = jc7.jc7_habili "
cQuery += "       and jbs.d_e_l_e_t_ <> '*' ) )  "
cQuery += "    and jc7.jc7_numra not in " 
cQuery += "   (select jbs.jbs_numra  "
cQuery += "      from "+RetSqlName("jbs")+" jbs "
cQuery += "     where jbs.jbs_filial = '"+xFilial("JBS")+"' "
cQuery += "       and jbs.jbs_numra  = jc7.jc7_numra  "
cQuery += "       and jbs.jbs_codcur = jc7.jc7_outcur "
cQuery += "       and jbs.jbs_perlet = jc7.jc7_outper "
cQuery += "       and jbs.jbs_coddis = jc7.jc7_discip "
cQuery += "       and jbs.jbs_turma  = jc7.jc7_outtur "
cQuery += "       and jbs.jbs_habili = jc7.jc7_outhab "
cQuery += "       and jbs.d_e_l_e_t_ <> '*' )  "
cQuery += " group by "
cQuery += "         jbe.jbe_numra,  "
cQuery += "         jbe.jbe_codcur, "
cQuery += "         jbe.jbe_perlet, "
cQuery += "         jbe.jbe_turma,  "
cQuery += "         jbe.jbe_habili, "
cQuery += "         jbe.jbe_tipo,   "
cQuery += "         jbe.jbe_ativo,  "
cQuery += "         jbe.jbe_situac, "
cQuery += "         jc7.jc7_discip, "
cQuery += "         jc7.jc7_sitdis, "
cQuery += "         jc7.jc7_situac, "
cQuery += "         jc7.jc7_outcur, "
cQuery += "         jc7.jc7_outper, "
cQuery += "         jc7.jc7_outhab, "
cQuery += "         jc7.jc7_outtur,  "
cQuery += "         jc7.jc7_codcur, "
cQuery += "         jc7.jc7_perlet, "
cQuery += "         jc7.jc7_habili, "
cQuery += "         jc7.jc7_turma   "
cQuery := ChangeQuery(cQuery)    
if Select("cArqTrbI") > 0
	(cArqTrbI)->( dbCloseArea() )
endif
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrbI, .F., .F. )

Return lRet 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACFiltrAl ºAutor  ³Denis D. Almeida    º Data ³  30/05/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza GetDados conforme seleção por parte do usuario     º±±
±±º          ³GetDados Alunos                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACFiltrAl(cCodAlu,aColsA,cNumraD,cNumraA,cCursD,cCursoA,cPerletD,cPerletA,cTurmaD,cTurmaA,cDiscipD,cDiscipA,cAnoletD,cAnoLetA,cPeriodD,cPeriodA,aHeader,nUsado,aCols,aHeaderA,oCodAlu,cCodAlu)

Local nPosAlu  := 0
Local aColsAnt := {}
Local aFiltr   := {} 
Local nInd     := 0 
Local nA       := 0 
Local nOldPos  := oGetA:oBrowse:nAt
Local lRet     := .T.
//Joga valores relativos ao List Total no Array para posteriormente efetuar a busca para Filtro automatico
aColsAnt := AClone(aColsA)
//Procura pela ocorrência de filtro do Aluno correspondente
nPosAlu := aScan( aColsA, {|x| Alltrim(x[1]) == Alltrim(cCodAlu) } )
//Joga RA e Nome do Aluno no Array relativo ao filtro
if nPosAlu > 0
	//Preenche Array de Disciplinas na GetDados para Posteriores Filtros
	Aadd(aFiltr, Array(Len(aHeaderA)+1))
	For nA := 1 To Len(aHeaderA)
		If aHeaderA[nA][10] <> "V"
			if Alltrim(aHeaderA[nA][2]) == "JA2_NUMRA"
				aFiltr[Len(aFiltr)][nA] := aColsA[nPosAlu,1]
			elseif Alltrim(aHeaderA[nA][2]) == "JA2_NOME"
				aFiltr[Len(aFiltr)][nA] := aColsA[nPosAlu,2]
			elseif Alltrim(aHeaderA[nA][2]) == "JBE_ATIVO"
				aFiltr[Len(aFiltr)][nA] := aColsA[nPosAlu,3]
			elseif Alltrim(aHeaderA[nA][2]) == "JBE_SITUAC"
				aFiltr[Len(aFiltr)][nA] := aColsA[nPosAlu,4]
			elseif Alltrim(aHeaderA[nA][2]) == "JBE_CODCUR"
				aFiltr[Len(aFiltr)][nA] := aColsA[nPosAlu,5]		
			elseif Alltrim(aHeaderA[nA][2]) == "JBE_PERLET"
				aFiltr[Len(aFiltr)][nA] := aColsA[nPosAlu,7]
			elseif Alltrim(aHeaderA[nA][2]) == "JBE_HABILI"
				aFiltr[Len(aFiltr)][nA] := aColsA[nPosAlu,8]
			elseif Alltrim(aHeaderA[nA][2]) == "JBE_TURMA"
				aFiltr[Len(aFiltr)][nA] := aColsA[nPosAlu,10]
			endif
		Elseif Alltrim(aHeaderA[nA][2]) == "JBE_DCURSO"
			aFiltr[Len(aFiltr)][nA] := aColsA[nPosAlu,6]
		Else
			aFiltr[Len(aFiltr)][nA] := CriaVar(aHeaderA[nA][2])
		EndIf
	Next nA
	aFiltr[Len(aFiltr)][Len(aHeaderA)+1] := .F.
	//Zera Array anterior para compatibilização
	aColsA := {}
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Efetua a exclusão do registro no Array anterior trazendo somente   ³
	//³os dados sem a utilização do Aluno filtrado. Este será adicionado  ³
	//³após a compatibilização dos dois Arrays Anterior aColsAnt e aFiltr.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aDel(aColsAnt, nPosAlu)
	aSize(aColsAnt,len(aColsAnt)-1)
else
	Aviso("Aviso","Aluno indicado não existente no range de consulta selecionado !",{"OK"})  
	lRet := .F.   
	cCodAlu := Space(Tamsx3("JBE_NUMRA")[1])
	oCodAlu:Refresh()                   
endif     

if lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atribui valores do GetDados original ao Array com o Aluno Filtrado³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	for nInd := 1 To Len(aColsAnt)
		aAdd( aFiltr, { aColsAnt[nInd,1],aColsAnt[nInd,2],aColsAnt[nInd,3],aColsAnt[nInd,4],;
		aColsAnt[nInd,5],aColsAnt[nInd,6],aColsAnt[nInd,7],aColsAnt[nInd,8],;
		aColsAnt[nInd,9],aColsAnt[nInd,10],.F. } )
	next nInd
	//Joga Novos valores no GetDados
	aColsA := AClone(aFiltr)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza a GetDados com item selecionado³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oGetA:aHeader 		:= aClone(aHeaderA)
	oGetA:aCols 		:= aClone(aColsA)
	oGetA:oBrowse:nAt 	:= 1
	oGetA:oBrowse:SetFocus()
	oGetA:oBrowse:Refresh()
	//Nos casos onde o filtro encontra-se em branco joga o valor que está em foco na GetDados
	if Empty(cNumraD) .or. Empty(cNumraA)
		cNumraA := aColsA[oGetA:nAt,1]
		cNumraD := aColsA[oGetA:nAt,1]
	endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza informações relativas a GetDados³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ACFiltVali(cNumraD,cNumraA,cCursD,cCursoA,cPerletD,cPerletA,cTurmaD,cTurmaA,cDiscipD,cDiscipA,cAnoletD,cAnoLetA,cPeriodD,cPeriodA,aHeader,nUsado,aCols,@aColsA,@aHeaderA)
endif

Return .T.



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACMenuPopTºAutor  ³Denis D. Almeida    º Data ³  03/06/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Montagem de Menu Drop Down com opções relativas a Simulação º±±
±±º          ³do Encerramento de Notas                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACMenuPopT(_oDlg,aHeader,aCols,aColsA,aHeaderA,cNumra,cNumra,cCurD,cCurA,cPerD,cPerA,cTurD,cTurA,cDisD,cDisA,cAluD,cAluA)

Local aMenu			:= {}
Local nFor          := 0   

Aadd( aMenu , { "Simulação de Notas"        , {|| iif(Len(aColsA) > 0 ,;
                                                  MsgRun( "Processando Avaliações X Disciplinas","Aguarde", {|| ACSimApont( aColsA[oGetA:nAt,1],;  		//Identificação
															  aColsA[oGetA:nAt,5],;  		//Curso
															  aColsA[oGetA:nAt,7],;  		//Perlet
															  aColsA[oGetA:nAt,8],;  		//Habilitacao
															  aColsA[oGetA:nAt,10],;
															  aCols,aHeader ) }),;
                                                  MsgAlert("Dados passados incorretamente !Efetue a seleção de outro Aluno !")) } } ) 	//Turma
                                                  
Aadd( aMenu , { "Encerramento de Notas"     , {|| ( CursorWait(),;
													iif(MsgYesNo("Sobrescrever parâmetros do Encerramento de Notas com novos itens propostos durante a Simulação?"),;
														ACUpdSX1(cAluD,cAluA,cCurD,cCurA,cPerD,cPerA,cTurD,cTurA,cDisD,cDisA),;
														ACAA820(.T.)),;
													CursorArrow()) } } )
MENU oMenu POPUP
For nFor := 1 To Len(aMenu)
	MenuAddItem( aMenu[nFor,1] ,;
	/*<cMsg>*/ , ;
	/*<.checked.>*/,;
	.T.,;
	/*aMenu[nFor,2]*/,;
	/*<cBmpFile>*/,;
	/*<cImage>*/,;
	oMenu,;
	aMenu[nFor,2],;
	/*<nState>*/,;
	/*<nVirtKey>*/,;
	/*<.help.>*/,;
	/*<nHelpId>*/,;
	/*[<{uWhen}>]*/,;
	/*<.break.>*/ )
Next nFor
ENDMENU
ACTIVATE POPUP oMenu AT MouseX(_oDlg), MouseY(_oDlg)

Return .T.   

Static Function MouseX(_oDlg)
Return _oDlg:oCtlFocus:nLeft+2

Static Function MouseY(_oDlg)
Return _oDlg:nTop+_oDlg:oCtlFocus:nTop+_oDlg:oCtlFocus:nHeight+120


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACSimApontºAutor  ³Denis D. Almeida    º Data ³  03/06/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera apartir do Aluno selecionado informações relativas a   º±±
±±º          ³Geração de tabelas de Apontamentos de Notas ao efetuar      º±±
±±º          ³o Encerramento das mesmas      							  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACSimApont(cNumra,cCurso,cPerlet,cHabilit,cTurma,aCols,aHeader)

Local aAvalia  	 	:= {}
Local nInd     	 	:= 0
Local nX       		:= 0
Local aExistAva  	:= {}
Local aNaoAva    	:= {}
Local aColsAva      := {}
Local aColsAnt   	:= {}
Local aHeadAnt   	:= {}
Local oDlgAl
Local aSize1 	 	:= MsAdvSize()					// Array contendo Tamanho da Tela
Local nHRes			:=	GetScreenRes()[1]	//Resolucao horizontal do monitor
Local aInfo1	 	:= {}							// Array Auxiliar do Tamanho da Tela
Local aInfo2	 	:= {}							// Array Auxiliar do Tamanho da Tela
Local aPosObj1	 	:= {}							// Array Coordenadas da Janela
Local aObjects1	 	:= {} 							// Array Coordenadas dos Objetos
Local aObjects2	 	:= {} 							// Array Coordenadas dos Objetos
Local aHeaderJBR 	:= {}
Local nA         	:= 0
Local nPosAva    	:= 0
Local oGetAva
Local oGetAlun
Local nOpc     	 
Local cLinhaOk  	:= "AllwaysTrue"
Local cTudoOk   	:= "AllwaysTrue"
Local cIniCpos 	 	:= ""
Local aAlter   	 	:= {""}
Local nFreeze   	:= 000
Local nMax      	:= 000
Local cCampoOk  	:= "AllwaysTrue"
Local cSuperApagar 	:= ""
Local cApagaOk     	:= "AllwaysTrue"
Local nOpcA         := 0
Local aCpoGDa       := {"JBR_CODDIS","JBR_DDISCI","JBR_CODAVA","JBR_DAVALI","JBR_CODCUR","JBR_DCURSO","JBR_PERLET","JBR_HABILI","JBR_DHABIL","JBR_TURMA","JBR_DTURNO"}
Local cUsado        := ""
Local cOutcur       := ""
Local cOutPer       := ""
Local cOutHab       := ""
Local cOutTur       := ""
Local cCurso1       := ""
Local cPerlet1      := ""
Local cHabili1      := ""
Local nPosVer       := 0
Local nPosDiscip    := 0
Local aButtons      := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Salva valores anteriores para posterior restauração de Dados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aColsAnt := AClone(aCols)
aHeadAnt := AClone(aHeader)
//******************************************************************************************************************
// Adiciona Objetos para Calculo da Area com base no Resultado da MsAdvSize()
//******************************************************************************************************************
aAdd( aObjects1, { 100, 100, .T., .T. } )     		// Objeto Central
aAdd( aObjects1, { 120, 100, .F., .T. } )			// Obejto Lateral

aSize1[2]	:= aSize1[2] - 12						// Desconsidera a ToolBar Default do Protheus
aInfo1		:= { aSize1[ 1 ], aSize1[ 2 ], aSize1[ 3 ], aSize1[ 4 ], 2, 2 }
aPosObj1	:= MsObjSize( aInfo1, aObjects1,, .T. )
//******************************************************************************************************************
// Adiciona Objetos para Calculo da Area com base no Resultado do Objeto Central
//******************************************************************************************************************
aInfo2		:= { aPosObj1[1,2], aPosObj1[1,1], aPosObj1[1,4], aPosObj1[1,3], 0, 0 }
aAdd( aObjects2, { 100, 060, .T., .F. } )
aAdd( aObjects2, { 100, 018, .T., .F. } )
aAdd( aObjects2, { 100, 050, .T., .T. } )
aAdd( aObjects2, { 100, 050, .T., .T. } )
aPosObj2	:= MsObjSize( aInfo2, aObjects2, .T. ) 
//Botao que Mostra Avaliacoes ja lancadas para o Curso Vigente em questão
aAdd( aButtons, {"ALT_CAD",{|| ACAvaLanc(cNumra,;
										 aColsAva[oGetAva:nAt,5],;
										 aColsAva[oGetAva:nAt,7],;
										 aColsAva[oGetAva:nAt,8],;
										 aColsAva[oGetAva:nAt,10],;
										 aColsAnt,;
										 cCurso,;
										 cPerlet,;
										 cHabilit,;
										 cTurma)},"Avaliações Lançadas", "Ava.Lanç." } )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa Query que traz a Qtd de Avaliações existentes para ³
//³o Curso passado nos parâmetros.                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nInd := 1 To Len(aCols)
	cCurso1  := iif(Empty(aCols[nInd,5]),cCurso  ,aCols[nInd,5])
	cPerlet1 := iif(Empty(aCols[nInd,7]),cPerlet ,aCols[nInd,7])
	cHabili1 := iif(Empty(aCols[nInd,8]),cHabilit,aCols[nInd,8])
	//Chama query para seleção de qtd de avaliações por Curso
	nPosVer  := aScan( aAvalia, { |x| x[1]+x[2]+x[3]+x[10] == cCurso1+cPerlet1+cHabili1+aCols[nInd,1] } )
	if !nPosVer > 0
		ACQueryAva(cCurso1,cPerlet1,cHabili1,@aAvalia,aCols[nInd,1])
	endif
Next nInd
//Zerando valores anteriores
aHeader := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua a montagem do aHeader³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("JBS")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera o aHeader para os campos da GetDados - Alunos	   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !Eof() .And. (X3_ARQUIVO == "JBS")
	If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL
		If AllTrim(X3_CAMPO) <> "JBS_CHAMAD" .or. GetNewPar( "MV_ACNCHAM", .T. )
			Aadd(aHeader,{ If(AllTrim(SX3->X3_CAMPO) == "JBS_FLGSIT", " " , alltrim( X3Titulo() ) )	,;
			AllTrim(X3_CAMPO)	,;
			X3_PICTURE	,;
			X3_TAMANHO	,;
			X3_DECIMAL	,;
			X3_VALID	,;
			X3_USADO	,;
			X3_TIPO	,;
			X3_ARQUIVO	,;
			X3_CONTEXT } )
		Endif
	EndIf
	SX3 -> ( dbSkip() )
End
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera o aHeader para os campos da GetDados - Avaliações ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SX3->( dbSeek("JC7_SITUAC") )
	cUsado	:= SX3->X3_USADO
EndIf

dbSelectArea("SX3")
dbSetOrder(2)
For nX := 1 to Len(aCpoGDa)
	if Alltrim(aCpoGDa[nX]) $ "JBR_CODDIS/JBR_DDISCI/JBR_CODAVA/JBR_DAVALI/JBR_CODCUR/JBR_DCURSO/JBR_PERLET/JBR_HABILI/JBR_DHABIL/JBR_TURMA/JBR_DTURNO"
		If SX3->(DbSeek(aCpoGDa[nX]))
			Aadd(aHeaderJBR,{ AllTrim(X3Titulo()),;
			SX3->X3_CAMPO	,;
			SX3->X3_PICTURE,;
			iif(Alltrim(aCpoGDa[nX])$"JBR_DDISCI",SX3->X3_TAMANHO-30,SX3->X3_TAMANHO),;
			SX3->X3_DECIMAL,;
			SX3->X3_VALID	,;
			SX3->X3_USADO	,;
			SX3->X3_TIPO	,;
			SX3->X3_F3 		,;
			SX3->X3_CONTEXT,;
			SX3->X3_CBOX	,;
			SX3->X3_RELACAO})
		Endif
	endif
Next nX
//Lista Avaliações existentes
JBR->( dbSetOrder(1) )

for nInd := 1 To len(aAvalia)
	for nX := 1 To Len(aCols)
		if aCols[nX,1] == aAvalia[nInd,10]
			JBR->( dbSeek( xFilial("JBR")+aAvalia[nInd,1]+aAvalia[nInd,2]+aAvalia[nInd,3]+cTurma+aCols[nX,1]+aAvalia[nInd,4] ) )
			if JBR->( Found() )
				//Avaliações que já encontram-se lançadas para o Curso em questão
				aAdd( aExistAva, { aAvalia[nInd,1],aAvalia[nInd,2],aAvalia[nInd,3],cTurma,aCols[nX,1],aAvalia[nInd,4],aAvalia[nInd,5] } )
				loop
			else
				//Avaliações não lançadas para o Curso que sofrerão o Encerramento de Notas
				aAdd( aNaoAva  , { aAvalia[nInd,1],aAvalia[nInd,2],aAvalia[nInd,3],cTurma,aCols[nX,1],aAvalia[nInd,4],aAvalia[nInd,5] } )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Montagem do Acols das Avaliações³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				//Preenche Array de Disciplinas na GetDados para Posteriores Filtros
				cOutcur := iif(!Empty(Posicione("JC7",1,xFilial("JC7")+cNumra+cCurso+cPerlet+cHabilit+cTurma+aCols[nX,1],"JC7_OUTCUR")),;
				Posicione("JC7",1,xFilial("JC7")+cNumra+cCurso+cPerlet+cHabilit+cTurma+aCols[nX,1],"JC7_OUTCUR"),;
				cCurso)
				//Preenche Array de Disciplinas na GetDados para Posteriores Filtros
				cOutPer := iif(!Empty(Posicione("JC7",1,xFilial("JC7")+cNumra+cCurso+cPerlet+cHabilit+cTurma+aCols[nX,1],"JC7_OUTPER")),;
				Posicione("JC7",1,xFilial("JC7")+cNumra+cCurso+cPerlet+cHabilit+cTurma+aCols[nX,1],"JC7_OUTPER"),;
				cPerlet)
				//Preenche Array de Disciplinas na GetDados para Posteriores Filtros
				cOutHab := iif(!Empty(Posicione("JC7",1,xFilial("JC7")+cNumra+cCurso+cPerlet+cHabilit+cTurma+aCols[nX,1],"JC7_OUTHAB")),;
				Posicione("JC7",1,xFilial("JC7")+cNumra+cCurso+cPerlet+cHabilit+cTurma+aCols[nX,1],"JC7_OUTHAB"),;
				cHabilit)
				//Preenche Array de Disciplinas na GetDados para Posteriores Filtros
				cOutTur := iif(!Empty(Posicione("JC7",1,xFilial("JC7")+cNumra+cCurso+cPerlet+cHabilit+cTurma+aCols[nX,1],"JC7_OUTTUR")),;
				Posicione("JC7",1,xFilial("JC7")+cNumra+cCurso+cPerlet+cHabilit+cTurma+aCols[nX,1],"JC7_OUTTUR"),;
				cTurma)
				//Verifica se Disciplina Existe no Array de Avaliações
				nPosDiscip := AScan( aAvalia, {|x| x[10]+x[11]+x[12]+x[13] == aCols[nX,1]+cOutcur+cOutPer+cOutHab } )
				
				Aadd(aColsAva, Array(Len(aHeaderJBR)+1))
				For nA := 1 To Len(aHeaderJBR)
					If aHeaderJBR[nA][10] <> "V"
						if Alltrim(aHeaderJBR[nA][2]) == "JBR_CODAVA"
							aColsAva[Len(aColsAva)][nA] := iif(nPosDiscip > 0,aAvalia[nInd,4],"")
						elseif Alltrim(aHeaderJBR[nA][2]) == "JBR_CODDIS"
							aColsAva[Len(aColsAva)][nA] := aCols[nX,1]
						elseif Alltrim(aHeaderJBR[nA][2]) == "JBR_CODCUR"
							aColsAva[Len(aColsAva)][nA] := cOutcur
						elseif Alltrim(aHeaderJBR[nA][2]) == "JBR_PERLET"
							aColsAva[Len(aColsAva)][nA] := cOutPer
						elseif Alltrim(aHeaderJBR[nA][2]) == "JBR_TURMA"
							aColsAva[Len(aColsAva)][nA] := cOutTur
						elseif Alltrim(aHeaderJBR[nA][2]) == "JBR_HABILI"
							aColsAva[Len(aColsAva)][nA] := cOutHab
						endif
					Else
						if Alltrim(aHeaderJBR[nA][2]) == "JBR_DCURSO"
							aColsAva[Len(aColsAva)][nA] := Posicione("JAH",1,xFilial("JAH")+cOutcur,"JAH_DESC")
						elseif Alltrim(aHeaderJBR[nA][2]) == "JBR_DHABIL"
							aColsAva[Len(aColsAva)][nA] := Posicione("JDK",1,xFilial("JDK")+aAvalia[nInd,3],"JDK_DESC")
						elseif Alltrim(aHeaderJBR[nA][2]) == "JBR_DAVALI"
							aColsAva[Len(aColsAva)][nA] := iif(nPosDiscip > 0,aAvalia[nInd,5],"")
						elseif Alltrim(aHeaderJBR[nA][2]) == "JBR_DTURNO"
							aColsAva[Len(aColsAva)][nA] := Tabela("F5",Posicione("JAH",1,xFilial("JAH")+cOutcur,"JAH_TURNO"),.F.)
						elseif Alltrim(aHeaderJBR[nA][2]) == "JBR_DDISCI"
							aColsAva[Len(aColsAva)][nA] := Alltrim(Posicione("JAE",1,xFilial("JAE")+aCols[nX,1],"JAE_DESC"))
						else
							aColsAva[Len(aColsAva)][nA] := CriaVar(aHeaderJBR[nA][2])
						endif
					Endif
				Next nA
				aColsAva[Len(aColsAva)][Len(aHeaderJBR)+1] := .F.
			endif
		endif
	next nX
next nInd
//Ordena a GetDados de Avaliações X Disciplinas
aColsAva := Asort( aColsAva,,, {|x,y| x[5]+x[2]+x[4] < y[5]+y[2]+y[4] } )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia o aCols, caso esteja em branco.                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(aColsAva)
	Aadd(aColsAva, Array(Len(aHeaderJBR) + 1))
	For nA := 1 To Len(aHeaderJBR)
		if Alltrim(aHeaderJBR[nA][2]) $ "JBR_CODDIS/JBR_DDISCI/JBR_CODAVA/JBR_DAVALI/JBR_CODCUR/JBR_DCURSO/JBR_PERLET/JBR_HABILI/JBR_DHABIL/JBR_TURMA/JBR_DTURNO"
			aColsAva[1][nA] := CriaVar(aHeaderJBR[nA][2])
		endif
	Next nA
	aColsAva[1][Len(aHeaderJBR)+1] := .F.
EndIf
//Verifica se a Avaliação já existe excluindo a mesma
//durante a apresentação do aCols
For nInd := 1 to Len(aExistAva)
	nPosAva := AScan( aColsAva, {|x| x[1]+x[2]+x[3] == aExistAva[nInd,1]+aExistAva[nInd,2]+aExistAva[nInd,6] } )
	if nPosAva > 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Só traz no Array as Avalições que ainda não encontram-se³
		//³cadastradas na tabela JBR e JBS - Apontamento de Notas  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aDel(aColsAva, nPosAva)
		aSize(aColsAva,len(aColsAva)-1)
	endif
Next nInd

aCols := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valores relacionados a start de variáveis de Memória para chamada³
//³de rotina relacionada a Listagem de Alunos no Curso e Avaliação  ³
//³determinadas.                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if Len(aColsAva) > 0
	if !Empty(aColsAva[1,1])
		if !Empty(cCurso) .and. !Empty(cPerlet) .and. !Empty(cTurma)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Cria variaveis de memoria do Header de Horarios (JBR)   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			/*********************************************************************************************************************/
			// Montagem de Interface Para apresentação de Mensagens específicas em tela
			/*********************************************************************************************************************/
			DEFINE MSDIALOG oDlgAl TITLE OemtoAnsi("Simulação de Encerramento de Notas") FROM aSize1[7],0 TO aSize1[6],aSize1[5] PIXEL
			/*******************************************************************************************************************/
			//Montagem de Filtros
			@ aPosObj2[2,1]-48,aPosObj2[2,2] TO aPosObj2[2,3]+30, aPosObj1[2,4]-48 LABEL "Avaliações X Disciplinas - (Disciplinas que serão geradas durante o processamento do Encerramento de Notas)" PIXEL OF oDlgAl
			@ aPosObj2[2,1]+52,aPosObj2[2,2] TO aPosObj2[2,3]+150, aPosObj1[2,4]-48 LABEL "Alunos - (Apontamentos que serão gerados durante o processamento do Encerramento de Notas)" PIXEL OF oDlgAl
			/*******************************************************************************************************************/
			//Montagem da GetDados Avaliações					
			oGetAva:=MsNewGetDados():New(iif(nHRes==800,aPosObj2[4,1]-120,aPosObj2[4,1]-160),aPosObj2[4,2]+2,iif(nHRes==800,aPosObj2[4,3]-98,aPosObj2[4,3]-175),aPosObj2[4,4]+70,Nil,cLinhaOk,cTudoOk,cIniCpos,;
			aAlter,nFreeze,nMax,cCampoOk,cSuperApagar,cApagaOk,oDlgAl,aHeaderJBR,aColsAva)	
			oGetAva:oBrowse:bChange:={|| ( CursorWait(),ACFilAlun(	oGetAva:aCols[oGetAva:nAt, aScan( oGetAva:aHeader, {|x| Upper(Alltrim(x[2])) == "JBR_CODDIS" })],;
																	oGetAva:aCols[oGetAva:nAt, aScan( oGetAva:aHeader, {|x| Upper(Alltrim(x[2])) == "JBR_CODAVA" })],;
																	oGetAva:aCols[oGetAva:nAt, aScan( oGetAva:aHeader, {|x| Upper(Alltrim(x[2])) == "JBR_CODCUR" })],;
																	oGetAva:aCols[oGetAva:nAt, aScan( oGetAva:aHeader, {|x| Upper(Alltrim(x[2])) == "JBR_PERLET" })],;
																	oGetAva:aCols[oGetAva:nAt, aScan( oGetAva:aHeader, {|x| Upper(Alltrim(x[2])) == "JBR_HABILI" })],;
																	oGetAva:aCols[oGetAva:nAt, aScan( oGetAva:aHeader, {|x| Upper(Alltrim(x[2])) == "JBR_TURMA"  })],;
																	@oGetAlun),CursorArrow()) }//Turma					
			/*******************************************************************************************************************/
			//Montagem da GetDados relativa aos Alunos existenets na Avaliação			
			oGetAlun:=MsNewGetDados():New(iif(nHRes==800,aPosObj2[4,1]-20,aPosObj2[4,1]-60),aPosObj2[4,2]+2,iif(nHRes==800,aPosObj2[4,3]+5,aPosObj2[4,3]-55),aPosObj2[4,4]+70,Nil,cLinhaOk,cTudoOk,cIniCpos,;
			aAlter,nFreeze,nMax,cCampoOk,cSuperApagar,cApagaOk,oDlgAl,aHeader,aCols)
			/*******************************************************************************************************************/
			ACTIVATE MSDIALOG oDlgAl CENTERED  ON INIT EnchoiceBar(oDlgAl, {|| nOpcA := 1, oDlgAl:End()},{||nOpcA := 2,oDlgAl:End()},,aButtons)			
		endif
	else
		Aviso("Aviso","Não foram encontradas avaliações pendentes de lançamento para o Curso Vigente X Aluno em questão !",{"OK"})
	endif
endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restaura valores inciais dos aCols e aHeader³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCols   := AClone(aColsAnt)
aHeader := AClone(aHeadAnt)
		
Return 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACQueryAvaºAutor  ³Denis D. Almeida    º Data ³  06/06/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorno de avaliações cadastradas para o Curso Vigente      º±±
±±º          ³ou Outras Grades em questão                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACQueryAva(cCodCur,cPerlet,cHabilitacao,aAvalia,cDiscip)                     

Local cQuery   	 	:= ""
Local cArqTrbA 	 	:= CriaTrab(,.F.)
Local nPosVer       := 0

cQuery := " select "	
cQuery += " 	jbq.jbq_codcur, "
cQuery += " 	jbq.jbq_perlet,	 "
cQuery += " 	jbq.jbq_habili, "
cQuery += " 	jbq.jbq_codava, "
cQuery += " 	jbq.jbq_desc, "
cQuery += " 	jda.jda_turma, "
cQuery += " 	jda.jda_coddis, "
cQuery += " 	jda.jda_ativid, "
cQuery += " 	jda.jda_desc "
cQuery += "    from  "
cQuery += " 	"+RetSqlName("JBQ")+" jbq left join "+RetSqlName("JD9")+" jd9 "
cQuery += "  	on  jbq.jbq_codava = jd9.jd9_codava "
cQuery += " 	left join "+RetSqlName("JDA")+" jda "
cQuery += " 	on  jda.jda_codcur = jd9.jd9_codcur "
cQuery += " 	and jbq.jbq_perlet = jd9.jd9_perlet "
cQuery += "     and jbq.jbq_habili = jd9.jd9_habili "
cQuery += " 	and jda.jda_perlet = jd9.jd9_perlet "
cQuery += " 	and jda.jda_turma  = jd9.jd9_turma "
cQuery += " 	and jda.jda_coddis = jd9.jd9_coddis "
cQuery += " 	and jda.jda_codava = jd9.jd9_codava "
cQuery += " 	and jbq.jbq_filial = '"+xFilial("JBQ")+"' "
cQuery += "     and jbq.d_e_l_e_t_<>'*' "
cQuery += " 	and jd9.jd9_filial = '"+xFilial("JD9")+"' "
cQuery += "     and jd9.d_e_l_e_t_<>'*' "
cQuery += " 	and jda.jda_filial = '"+xFilial("JDA")+"' "
cQuery += "     and jda.d_e_l_e_t_<>'*' "
cQuery += "   where jbq.jbq_codcur='"+cCodCur+"' "
cQuery += "     and jbq.jbq_perlet='"+cPerlet+"' "
cQuery += "     and jbq.jbq_habili='"+cHabilitacao+"' "
cQuery += " group by "
cQuery += " 	jbq.jbq_codcur, "
cQuery += " 	jbq.jbq_perlet,	 "
cQuery += " 	jbq.jbq_habili, "
cQuery += " 	jbq.jbq_codava, "
cQuery += " 	jbq.jbq_desc, "
cQuery += " 	jda.jda_turma, "
cQuery += " 	jda.jda_coddis, "
cQuery += " 	jda.jda_ativid, "
cQuery += " 	jda.jda_desc "
cQuery := ChangeQuery(cQuery)    
if Select("cArqTrbA") > 0
	(cArqTrbA)->( dbCloseArea() )
endif
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrbA, .F., .F. )                                   
//Verifica Qtd de Avaliações cadastradas para o Curso Vigente em questão
(cArqTrbA)->( dbGoTop() )
while (cArqTrbA)->( !eof() )
	nPosVer  := aScan( aAvalia, { |x| x[1]+x[2]+x[3]+x[4]+x[10] == cCodCur+cPerlet+cHabilitacao+(cArqTrbA)->JBQ_CODAVA+cDiscip } )
	//Lista todas as Avaliações disponiveis para o Curso Vigente
	if !nPosVer > 0
		aAdd( aAvalia, {(cArqTrbA)->JBQ_CODCUR,;
		(cArqTrbA)->JBQ_PERLET,;
		(cArqTrbA)->JBQ_HABILI,;
		(cArqTrbA)->JBQ_CODAVA,;
		(cArqTrbA)->JBQ_DESC,;
		(cArqTrbA)->JDA_TURMA,;
		(cArqTrbA)->JDA_CODDIS,;
		(cArqTrbA)->JDA_ATIVID,;
		(cArqTrbA)->JDA_DESC,;
		cDiscip,;
		cCodCur,;
		cPerlet,;
		cHabilitacao } )
	endif
	(cArqTrbA)->( dbSkip() )
end
//Ordena o Array
aAvalia := aSort( aAvalia,,, {|x,y| x[1] < y[1]} )

Return .T.                  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACFilAlun ºAutor  ³Denis D. Almeida    º Data ³  06/06/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua a chamada da rotina de lançamento de Notas Padrão    º±±
±±º          ³trazendo os Alunos coerentemente                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACFilAlun(cDiscip,cAva,cCurso,cPerlet,cHabili,cTurma,oGetAlun) 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Função que efetua filtros na rotina de Alunos existente no Apontamento³
//³de Notas Padrão, trazendo os Alunos correspondentes a Turma           ³
//³Curso Habilitação Período  Letivo selecionados.                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nA 		 := 0
Local nPosSit    := Ascan( aHeader, { | x | AllTrim(x[2]) == "JBS_SITUAC" } )
Local nPosComp   := Ascan( aHeader, { | x | AllTrim(x[2]) == "JBS_COMPAR" } )
Local nPosOutT   := Ascan( aHeader, { | x | AllTrim(x[2]) == "JBS_OUTRAT" } )
Local aSx3Box    := RetSx3Box( Posicione("SX3", 2, "JC7_SITUAC", "X3CBox()" ),,, 1 )
Local aSx3Box1   := RetSx3Box( Posicione("SX3", 2, "JBS_COMPAR", "X3CBox()" ),,, 1 )
Local aSx3Box2   := RetSx3Box( Posicione("SX3", 2, "JBS_OUTRAT", "X3CBox()" ),,, 1 )
Local cSituacao  := ""  
Local cComparec  := ""
Local cOuTraTur  := ""

aCols := {}
Inclui := .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Joga valores selecionados na GetDados para seleção de Alunos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
M->JBR_CODCUR := cCurso
M->JBR_PERLET := cPerlet
M->JBR_HABILI := cHabili
M->JBR_CODAVA := cAva 
M->JBR_CODDIS := cDiscip
M->JBR_TURMA  := cTurma
//Rotina de Inclusão de Alunos no aCols da nova interface
ACA290Alu(.F.)  
//Lista o aCols para acertar dados referentes a situação 
//durante geração de Grid com Alunos
for nA := 1 to len(aCols)
	cSituacao := AllTrim( aSx3Box[ Ascan( aSx3Box , { |aBox| aBox[2] = aCols[nA][nPosSit] } )][3] )	// descricao da situacao.
	cComparec := AllTrim( aSx3Box1[Ascan( aSx3Box1, { |aBox| aBox[2] = aCols[nA][nPosComp] } )][3] )	// Compareceu
	cOuTraTur := AllTrim( aSx3Box2[Ascan( aSx3Box2, { |aBox| aBox[2] = aCols[nA][nPosOutT] } )][3] )	// Outra Turma
	aCols[nA][nPosSit]  := cSituacao
	aCols[nA][nPosComp] := cComparec
	aCols[nA][nPosOutT] := Lower(Alltrim(cOuTraTur))
next nA
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza a GetDados com item selecionado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
oGetAlun:aHeader 		:= aClone(aHeader)
oGetAlun:aCols 	   		:= aClone(aCols) 
oGetAlun:oBrowse:SetFocus()
oGetAlun:oBrowse:Refresh()  
                        
Return .T. 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAvaLanc ºAutor  ³Denis D. Almeida    º Data ³  07/06/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna Avaliações que ja foram lacadas e não sofrerao      º±±
±±º          ³modificacoes ao executar-se a rotina de Encerramento        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAvaLanc(cNumra,cCurso,cPerlet,cHabili,cTurma,aColsAnt,cCursoOri,cPerletOri,cHabiliOri,cTurmaOri)                                                     
//Declaração de Variaveis Locais 
Local cQuery   		:= ""
Local cArqTrbN 		:= CriaTrab(,.F.) 
Local lRet     		:= .T.
Local nX       		:= 0
Local cCurso1  		:= ""
Local cPerlet1 		:= ""
Local cHabili1 		:= ""
Local cTurma1  		:= ""                                         
Local aRegAva  		:= {}
Local nPosRegA 		:= 0            
Local cConcCur 		:= ""
Local cConcPer 		:= "" 
Local cConcHab 		:= ""
Local cConcTur 		:= ""    
Local aHeaderJBR    := {}
Local aColsJBR      := {}
Local aCpoGDa       := {"JBR_CODDIS","JBR_DDISCI","JBR_CODAVA","JBR_DAVALI","JBR_CODCUR","JBR_DCURSO","JBR_PERLET","JBR_HABILI","JBR_DHABIL","JBR_TURMA","JBR_DTURNO","JBR_MATPRF","JBR_NOME"}
Local nA            := 0                                                       
Local oDlgNot
Local aSize1 	 	:= MsAdvSize()					// Array contendo Tamanho da Tela  
Local nHRes			:=	GetScreenRes()[1]	//Resolucao horizontal do monitor
Local aInfo1	 	:= {}							// Array Auxiliar do Tamanho da Tela
Local aInfo2	 	:= {}							// Array Auxiliar do Tamanho da Tela
Local aPosObj1	 	:= {}							// Array Coordenadas da Janela
Local aObjects1	 	:= {} 							// Array Coordenadas dos Objetos
Local aObjects2	 	:= {} 							// Array Coordenadas dos Objetos
Local nOpc     	 
Local cLinhaOk  	:= "AllwaysTrue"
Local cTudoOk   	:= "AllwaysTrue"
Local cIniCpos 	 	:= ""
Local aAlter   	 	:= {""}
Local nFreeze   	:= 000
Local nMax      	:= 000
Local cCampoOk  	:= "AllwaysTrue"
Local cSuperApagar 	:= ""
Local cApagaOk     	:= "AllwaysTrue"
Local nOpcA         := 0
Local oGetNot                        
Local aColsGrade    := {}
Local cDiscipJC7    := ""
//******************************************************************************************************************
// Adiciona Objetos para Calculo da Area com base no Resultado da MsAdvSize()
//******************************************************************************************************************
aAdd( aObjects1, { 100, 100, .T., .T. } )     		// Objeto Central
aAdd( aObjects1, { 120, 100, .F., .T. } )			// Obejto Lateral

aSize1[2]	:= aSize1[2] - 12						// Desconsidera a ToolBar Default do Protheus
aInfo1		:= { aSize1[ 1 ], aSize1[ 2 ], aSize1[ 3 ], aSize1[ 4 ], 2, 2 }
aPosObj1	:= MsObjSize( aInfo1, aObjects1,, .T. )
//******************************************************************************************************************
// Adiciona Objetos para Calculo da Area com base no Resultado do Objeto Central
//******************************************************************************************************************
aInfo2		:= { aPosObj1[1,2], aPosObj1[1,1], aPosObj1[1,4], aPosObj1[1,3], 0, 0 }
aAdd( aObjects2, { 100, 060, .T., .F. } )
aAdd( aObjects2, { 100, 018, .T., .F. } )
aAdd( aObjects2, { 100, 050, .T., .T. } )
aAdd( aObjects2, { 100, 050, .T., .T. } )
aPosObj2	:= MsObjSize( aInfo2, aObjects2, .T. ) 
//Disciplinas pertencentes a Grade de Aulas do Curso Vigente Ativo
JC7->( dbSetOrder(1) )
JC7->( dbSeek( xFilial("JC7")+cNumra+cCursoOri+cPerletOri+cHabiliOri+cTurmaOri ) )

while JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA == xFilial("JC7")+cNumra+cCursoOri+cPerletOri+cHabiliOri+cTurmaOri )
	if cDiscipJC7 <> JC7->JC7_DISCIP
		Aadd( aColsGrade, { JC7->JC7_CODCUR,;    //Curso
		JC7->JC7_PERLET,;    //Perlet
		JC7->JC7_HABILI,;    //Habilitacao
		JC7->JC7_DISCIP } )  //Disciplina
		cDiscipJC7 := JC7->JC7_DISCIP
	endif
	JC7->( dbSkip() )
end
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Lista o aCols de Disciplinas Verificando se existem Outras Grades³
//³e adicionando os valores relativos as mesmas para validação      ³
//³de Avaliações na Interface - Query.                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 To Len(aColsAnt)
	cCurso1  := iif(Empty(aColsAnt[nX,5]) ,cCursoOri  ,aColsAnt[nX,5])
	cPerlet1 := iif(Empty(aColsAnt[nX,7]) ,cPerletOri ,aColsAnt[nX,7])
	cHabili1 := iif(Empty(aColsAnt[nX,8]) ,cHabiliOri ,aColsAnt[nX,8])
	cTurma1	 := iif(Empty(aColsAnt[nX,10]),cTurmaOri  ,aColsAnt[nX,10])
	//Verifica se registro é existente no Array 
	nPosRegA := AScan( aRegAva, {|x| x[1]+x[2]+x[3]+x[4] == cCurso1+cPerlet1+cHabili1+cTurma1 } )
	aAdd( aRegAva, { cCurso1,cPerlet1,cHabili1,cTurma1 } )	
	if !nPosRegA > 0
		cConcCur += "'"+cCurso1+"',"
		//Verifica se já existe Perlet nao adicionando novamente   
		nPosp := At(cPerlet1,cConcPer)
		if !nPosp > 0
			cConcPer += "'"+cPerlet1+"',"
		endif
		//Verifica se já existe Habilitacao nao adicionando novamente
		nPosh := At(cHabili1,cConcHab)
		if !nPosh > 0
			cConcHab += "'"+cHabili1+"',"
		endif                    
		//Verifica se já existe Turma nao adicionando novamente
		nPost := At(cTurma1,cConcTur)
		if !nPost > 0
			cConcTur += "'"+cTurma1+"',"	
		endif
	endif
Next nX
//Elimina virgulas existentes no fim da String
cConcCur := Left( cConcCur, Len(cConcCur)-1 )
cConcPer := Left( cConcPer, Len(cConcPer)-1 )
cConcHab := Left( cConcHab, Len(cConcHab)-1 )
cConcTur := Left( cConcTur, Len(cConcTur)-1 )  
//Inicio do Processamento de informações
cQuery := " select " 
cQuery += "         jbr.jbr_codcur, "
cQuery += "         jbr.jbr_perlet, "
cQuery += "         jbr.jbr_turma, "
cQuery += "         jbr.jbr_codava, "
cQuery += "         jbr.jbr_coddis, "
cQuery += "         jbr.jbr_matprf, "
cQuery += "         jbr.jbr_habili, "
cQuery += "         jbs.jbs_numra, "
cQuery += "         jbs.jbs_concei, "
cQuery += "         jbs.jbs_nota "
cQuery += "    from "+RetSqlName("JBR")+" jbr Left Join "+RetSqlName("JBS")+" jbs "
cQuery += "         on  jbr.jbr_codcur = jbs.jbs_codcur "
cQuery += "         and jbr.jbr_perlet = jbs.jbs_perlet "
cQuery += "         and jbr.jbr_turma  = jbs.jbs_turma "
cQuery += "         and jbr.jbr_coddis = jbs.jbs_coddis "
cQuery += "         and jbs.jbs_numra  = '"+cNumra+"' "
cQuery += "         and jbs.jbs_filial = '"+xFilial("JBS")+"' "
cQuery += "         and jbs.d_e_l_e_t_<>'*' "
cQuery += "   where jbr.jbr_filial='"+xFilial("JBR")+"' "
cQuery += "    and  jbr.d_e_l_e_t_<>'*' "
cQuery += "    and  jbr.jbr_codcur in ("+cConcCur+") "
cQuery += "    and  jbr.jbr_perlet in ("+cConcPer+") "
cQuery += "    and  jbr.jbr_habili in ("+cConcHab+") "
cQuery += "    and  jbr.jbr_turma  in ("+cConcTur+") "
cQuery += "    and  jbs.jbs_numra  = '"+cNumra+"' "
cQuery += " group by "
cQuery += "         jbr.jbr_codcur, "
cQuery += "         jbr.jbr_perlet, "
cQuery += "         jbr.jbr_turma, "
cQuery += "         jbr.jbr_codava, "
cQuery += "         jbr.jbr_coddis, "
cQuery += "         jbr.jbr_matprf, "
cQuery += "         jbr.jbr_habili, "
cQuery += "         jbs.jbs_numra, "
cQuery += "         jbs.jbs_concei, "
cQuery += "         jbs.jbs_nota " 
cQuery := ChangeQuery(cQuery)
if Select("cArqTrbN") > 0
	(cArqTrbN)->( dbCloseArea() )
endif
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrbN, .F., .F. )   
//Monta aHeader de Avaliações
dbSelectArea("SX3")
dbSetOrder(2)
For nX := 1 to Len(aCpoGDa)
	if Alltrim(aCpoGDa[nX]) $ "JBR_CODDIS/JBR_DDISCI/JBR_CODAVA/JBR_DAVALI/JBR_CODCUR/JBR_DCURSO/JBR_PERLET/JBR_HABILI/JBR_DHABIL/JBR_TURMA/JBR_DTURNO/JBR_MATPRF/JBR_NOME"
		If SX3->(DbSeek(aCpoGDa[nX]))
			Aadd(aHeaderJBR,{ AllTrim(X3Titulo()),;
			SX3->X3_CAMPO	,;
			SX3->X3_PICTURE,;
			iif(Alltrim(aCpoGDa[nX])$"JBR_DDISCI",SX3->X3_TAMANHO-30,SX3->X3_TAMANHO),;
			SX3->X3_DECIMAL,;
			SX3->X3_VALID	,;
			SX3->X3_USADO	,;
			SX3->X3_TIPO	,;
			SX3->X3_F3 		,;
			SX3->X3_CONTEXT,;
			SX3->X3_CBOX	,;
			SX3->X3_RELACAO})
		Endif
	endif
Next nX
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicia Processamento adicionando todos valores correspondentes,³
//³a Avaliações para preenchimento posterior da GetDados.         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
(cArqTrbN)->( dbGoTop() )
while (cArqTrbN)->( !eof() )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Procura por ocorrências de Disciplinas que existam na Grade³
	//³do Aluno dispensando as Disciplinas não Alocadas para o    ³
	//³mesmo.                                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if AsCan( aColsGrade, { |x| x[4] == (cArqTrbN)->JBR_CODDIS } ) > 0
		Aadd(aColsJBR, Array(Len(aHeaderJBR)+1))
		For nA := 1 To Len(aHeaderJBR)
			If aHeaderJBR[nA][10] <> "V"
				if Alltrim(aHeaderJBR[nA][2]) == "JBR_CODAVA"
					aColsJBR[Len(aColsJBR)][nA] := (cArqTrbN)->JBR_CODAVA
				elseif Alltrim(aHeaderJBR[nA][2]) == "JBR_CODDIS"
					aColsJBR[Len(aColsJBR)][nA] := (cArqTrbN)->JBR_CODDIS
				elseif Alltrim(aHeaderJBR[nA][2]) == "JBR_CODCUR"
					aColsJBR[Len(aColsJBR)][nA] := (cArqTrbN)->JBR_CODCUR
				elseif Alltrim(aHeaderJBR[nA][2]) == "JBR_PERLET"
					aColsJBR[Len(aColsJBR)][nA] := (cArqTrbN)->JBR_PERLET
				elseif Alltrim(aHeaderJBR[nA][2]) == "JBR_TURMA"
					aColsJBR[Len(aColsJBR)][nA] := (cArqTrbN)->JBR_TURMA
				elseif Alltrim(aHeaderJBR[nA][2]) == "JBR_HABILI"
					aColsJBR[Len(aColsJBR)][nA] := (cArqTrbN)->JBR_HABILI
				elseif Alltrim(aHeaderJBR[nA][2]) == "JBR_MATPRF"
					aColsJBR[Len(aColsJBR)][nA] := (cArqTrbN)->JBR_MATPRF
				endif
			Else
				if Alltrim(aHeaderJBR[nA][2]) == "JBR_DCURSO"
					aColsJBR[Len(aColsJBR)][nA] := Posicione("JAH",1,xFilial("JAH")+(cArqTrbN)->JBR_CODCUR,"JAH_DESC")
				elseif Alltrim(aHeaderJBR[nA][2]) == "JBR_DHABIL"
					aColsJBR[Len(aColsJBR)][nA] := Posicione("JDK",1,xFilial("JDK")+(cArqTrbN)->JBR_HABILI,"JDK_DESC")
				elseif Alltrim(aHeaderJBR[nA][2]) == "JBR_DAVALI"
					aColsJBR[Len(aColsJBR)][nA] := Posicione("JBQ",3,xFilial("JBQ")+(cArqTrbN)->JBR_CODCUR+(cArqTrbN)->JBR_PERLET+(cArqTrbN)->JBR_HABILI+(cArqTrbN)->JBR_CODAVA,"JBQ_DESC")
				elseif Alltrim(aHeaderJBR[nA][2]) == "JBR_DTURNO"
					aColsJBR[Len(aColsJBR)][nA] := Tabela("F5",Posicione("JAH",1,xFilial("JAH")+(cArqTrbN)->JBR_CODCUR,"JAH_TURNO"),.F.)
				elseif Alltrim(aHeaderJBR[nA][2]) == "JBR_DDISCI"
					aColsJBR[Len(aColsJBR)][nA] := Alltrim(Posicione("JAE",1,xFilial("JAE")+(cArqTrbN)->JBR_CODDIS,"JAE_DESC"))
				elseif Alltrim(aHeaderJBR[nA][2]) == "JBR_NOME"
					aColsJBR[Len(aColsJBR)][nA] := Alltrim(Posicione("SRA",1,xFilial("SRA")+(cArqTrbN)->JBR_MATPRF,"RA_NOME"))
				else
					aColsJBR[Len(aColsJBR)][nA] := CriaVar(aHeaderJBR[nA][2])
				endif
			Endif
		Next nA
		aColsJBR[Len(aColsJBR)][Len(aHeaderJBR)+1] := .F.
	endif
	(cArqTrbN)->( dbSkip() )
end 
aColsJBR := ASort( aColsJBR,,, {|x,y| x[2]+x[4] < y[2]+y[4] } ) 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia o aCols, caso esteja em branco.                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(aColsJBR)
	Aadd(aColsJBR, Array(Len(aHeaderJBR) + 1))
	For nA := 1 To Len(aHeaderJBR)
		if Alltrim(aHeaderJBR[nA][2]) $ "JBR_CODDIS/JBR_DDISCI/JBR_CODAVA/JBR_DAVALI/JBR_CODCUR/JBR_DCURSO/JBR_PERLET/JBR_HABILI/JBR_DHABIL/JBR_TURMA/JBR_DTURNO"
			aColsJBR[1][nA] := CriaVar(aHeaderJBR[nA][2])
		endif
	Next nA
	aColsJBR[1][Len(aHeaderJBR)+1] := .F.
EndIf
/*********************************************************************************************************************/
// Montagem de Interface Para apresentação de Mensagens específicas em tela
/*********************************************************************************************************************/
if Len(aColsJBR) > 0
	if !Empty(aColsJBR[1][1])
		DEFINE MSDIALOG oDlgAl TITLE OemtoAnsi("Simulação de Encerramento de Notas") FROM aSize1[7],0 TO iif(nHRes==800,aSize1[6]-130,aSize1[6]-308),aSize1[5]-100 PIXEL
		/*******************************************************************************************************************/
		//Montagem de Filtros
		@ aPosObj2[2,1]-48,aPosObj2[2,2] TO aPosObj2[2,3]+45, aPosObj1[2,4]-48 LABEL "Avaliações X Disciplinas - Avaliações já Lançadas (Apontamento de Notas)" PIXEL OF oDlgAl
		/*******************************************************************************************************************/
		//Montagem da GetDados relativa aos Alunos existenets na Avaliação
		oGetNot:=MsNewGetDados():New(iif(nHRes==800,aPosObj2[4,1]-118,aPosObj2[4,1]-160),aPosObj2[4,2]+2,iif(nHRes==800,aPosObj2[4,3]-78,aPosObj2[4,3]-165),aPosObj2[4,4]+70,Nil,cLinhaOk,cTudoOk,cIniCpos,;
		aAlter,nFreeze,nMax,cCampoOk,cSuperApagar,cApagaOk,oDlgNot,aHeaderJBR,aColsJBR)
		/*******************************************************************************************************************/
		ACTIVATE MSDIALOG oDlgAl CENTERED  ON INIT EnchoiceBar(oDlgAl, {|| nOpcA := 1, oDlgAl:End()},{||nOpcA := 2,oDlgAl:End()})
	else
		Aviso("Aviso","Não existem Avaliações com Lançamento de Notas efetuado para o Aluno:"+Alltrim(Posicione("JA2",1,xFilial("JA2")+cNumra,"JA2_NOME"))+" / Curso:"+Alltrim(Posicione("JAH",1,xFilial("JAH")+cCurso,"JAH_DESC"));
		+" / Período Letivo:"+cPerlet+" / Turma:"+cTurma+", a serem visualizadas !",{"OK"})
	endif
endif

Return lRet                                                                                                                     


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACUpdSX1  ºAutor  ³Denis D. Almeida    º Data ³  08/06/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza consulta ACA820 (Pergunte) com informações geradas º±±
±±º          ³durante simulações de Encerramento de Notas                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACUpdSX1(cAluD,cAluA,cCurD,cCurA,cPerD,cPerA,cTurD,cTurA,cDisD,cDisA)

Local aAux  	:= {}
Local aEfetAt   := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica campos existentes no Grupo de Perguntas correspondente³
//³a ACA820 para posterior atualização de dados                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX1->( dbSetOrder(1) )
if SX1->( dbSeek("ACA820") )
	while SX1->( !Eof() .and. Alltrim(X1_GRUPO) == "ACA820" )
		aAdd( aAux, { SX1->X1_VAR01,SX1->X1_CNT01 } )
		//Atualizando dados da consulta SX1
		if Alltrim(SX1->X1_VAR01) $ "mv_par01/mv_par02/mv_par09/mv_par10/mv_par11/mv_par12/mv_par13/mv_par14/mv_par15/mv_par16"
			RecLock("SX1", .F.)
			Do Case
				Case AsCan( aAux, {|x| Alltrim(x[1]) == "mv_par01"} ) > 0 .and. !AsCan( aEfetAt, {|x| Alltrim(x[1]) == "mv_par01"} ) > 0
					SX1->X1_CNT01 := cCurD
					aAdd( aEfetAt, { SX1->X1_VAR01 } )
				Case AsCan( aAux, {|x| Alltrim(x[1]) == "mv_par02"} ) > 0 .and. !AsCan( aEfetAt, {|x| Alltrim(x[1]) == "mv_par02"} ) > 0
					SX1->X1_CNT01 := cCurA
					aAdd( aEfetAt, { SX1->X1_VAR01 } )
				Case AsCan( aAux, {|x| Alltrim(x[1]) == "mv_par09"} ) > 0 .and. !AsCan( aEfetAt, {|x| Alltrim(x[1]) == "mv_par09"} ) > 0
					SX1->X1_CNT01 := cPerD
					aAdd( aEfetAt, { SX1->X1_VAR01 } )
				Case AsCan( aAux, {|x| Alltrim(x[1]) == "mv_par10"} ) > 0 .and. !AsCan( aEfetAt, {|x| Alltrim(x[1]) == "mv_par10"} ) > 0
					SX1->X1_CNT01 := cPerA
					aAdd( aEfetAt, { SX1->X1_VAR01 } )
				Case AsCan( aAux, {|x| Alltrim(x[1]) == "mv_par11"} ) > 0 .and. !AsCan( aEfetAt, {|x| Alltrim(x[1]) == "mv_par11"} ) > 0
					SX1->X1_CNT01 := cTurD
					aAdd( aEfetAt, { SX1->X1_VAR01 } )
				Case AsCan( aAux, {|x| Alltrim(x[1]) == "mv_par12"} ) > 0 .and. !AsCan( aEfetAt, {|x| Alltrim(x[1]) == "mv_par12"} ) > 0
					SX1->X1_CNT01 := cTurA
					aAdd( aEfetAt, { SX1->X1_VAR01 } )
				Case AsCan( aAux, {|x| Alltrim(x[1]) == "mv_par13"} ) > 0 .and. !AsCan( aEfetAt, {|x| Alltrim(x[1]) == "mv_par13"} ) > 0
					SX1->X1_CNT01 := cDisD
					aAdd( aEfetAt, { SX1->X1_VAR01 } )
				Case AsCan( aAux, {|x| Alltrim(x[1]) == "mv_par14"} ) > 0 .and. !AsCan( aEfetAt, {|x| Alltrim(x[1]) == "mv_par14"} ) > 0
					SX1->X1_CNT01 := cDisA
					aAdd( aEfetAt, { SX1->X1_VAR01 } )
				Case AsCan( aAux, {|x| Alltrim(x[1]) == "mv_par15"} ) > 0 .and. !AsCan( aEfetAt, {|x| Alltrim(x[1]) == "mv_par15"} ) > 0
					SX1->X1_CNT01 := cAluD
					aAdd( aEfetAt, { SX1->X1_VAR01 } )
				Case AsCan( aAux, {|x| Alltrim(x[1]) == "mv_par16"} ) > 0 .and. !AsCan( aEfetAt, {|x| Alltrim(x[1]) == "mv_par16"} ) > 0
					SX1->X1_CNT01 := cAluA
					aAdd( aEfetAt, { SX1->X1_VAR01 } )
			EndCase
			SX1->( MsUnlock() )
		endif
		SX1->( dbSkip() )
	end
endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Após atualização dos dados existentes no Pergunte ACA820³
//³efetua a chamada de rotina de Encerramento.             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA820(.T.)

Return     


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACMontEnchºAutor  ³Denis D. Almeida    º Data ³  20/06/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Montagem de Enchoice geral para rotinas do Painel do Aluno  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACMontEnch(_oDlgMont)
//Variaveis Locais
Local cCursoEnc	 := oGetPL:aCols[oGetPL:nAt, aScan( oGetPL:aHeader, {|x| Upper(Alltrim(x[2])) == "JBE_CODCUR" })]
Local cPerletEnc := oGetPL:aCols[oGetPL:nAt, aScan( oGetPL:aHeader, {|x| Upper(Alltrim(x[2])) == "JBE_PERLET" })]
Local cHabiliEnc := oGetPL:aCols[oGetPL:nAt, aScan( oGetPL:aHeader, {|x| Upper(Alltrim(x[2])) == "JBE_HABILI" })]
Local cTurmaEnc	 := oGetPL:aCols[oGetPL:nAt, aScan( oGetPL:aHeader, {|x| Upper(Alltrim(x[2])) == "JBE_TURMA" })]
Local oEdit1
Local oEdit2
Local oEdit3
Local oEdit4
Local oEdit5
Local oEdit6
// Cria as Groups do Sistema
//@ 019, 001  TO  119 , 387  LABEL "" PIXEL OF _oDlgMont
// Cria Componentes Padroes do Sistema
@ 017, 044  MsGet oEdit1 Var cCursoEnc Size  030 , 007  COLOR CLR_BLACK PIXEL OF _oDlgMont when .F.
@ 017, 218  MsGet oEdit2 Var Posicione("JAH",1,xFilial("JAH")+cCursoEnc,"JAH_DESC") Size  112 , 007  COLOR CLR_BLACK PIXEL OF _oDlgMont when .F.
@ 019, 005  Say "Cod. Curso" Size  028 , 007  COLOR CLR_HBLUE PIXEL OF _oDlgMont
@ 019, 180  Say "Desc.Curso" Size  029 , 007  COLOR CLR_BLACK PIXEL OF _oDlgMont
@ 028, 044  MsGet oEdit3 Var cPerletEnc Size  017 , 007  COLOR CLR_BLACK PIXEL OF _oDlgMont when .F.
@ 028, 218  MsGet oEdit4 Var cTurmaEnc Size  019 , 007  COLOR CLR_BLACK PIXEL OF _oDlgMont when .F.
@ 029, 005  Say "Per. Letivo" Size  027 , 007  COLOR CLR_HBLUE PIXEL OF _oDlgMont
@ 029, 180  Say "Turma" Size  017 , 007  COLOR CLR_HBLUE PIXEL OF _oDlgMont
@ 039, 044  MsGet oEdit5 Var cHabiliEnc Size  030 , 007  COLOR CLR_BLACK PIXEL OF _oDlgMont when .F.
@ 039, 005  Say "Habilitacao" Size  028 , 007  COLOR CLR_BLACK PIXEL OF _oDlgMont
@ 050, 044  MsGet oEdit6 Var Posicione("JDK",1,xFilial("JDK")+cHabiliEnc,"JDK_DESC") Size  250 , 007  COLOR CLR_BLACK PIXEL OF _oDlgMont when .F.
@ 052, 005  Say "Descricao" Size  026 , 007  COLOR CLR_BLACK PIXEL OF _oDlgMont
	
Return (.T.)    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACTstVer  ºAutor  ³Wilker A. Valladaresº Data ³  03/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³O objetivo da funcao eh estruturar uma query cruzando as    º±±
±±º          ³disciplinas dos curriculos atuais (JAS) passados no parame- º±±
±±º          ³tro aCodCur que ja possuam apontamento de notas (JBR/JDB) ouº±±
±±º          ³faltas (JCG) e que nao constem mais na versao de curriculo  º±±
±±º          ³sugerida no parametro cVersao (JAY), considerando sempre o  º±±
±±º          ³mesmo curso padrao como referencia. Desta forma, quando a   º±±
±±º          ³query retornar dados, significa que as disciplinas retorna- º±±
±±º          ³das nao podem ser eliminadas, e consequentemente a versao   º±±
±±º          ³do curso vigente nao pode ser alterada ate que os apontamen-º±±
±±º          ³tos sejam removidos.                                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParâmetros³ ExpA1 - Array com os cursos vigentes a serem testados      º±±
±±º          ³  array[n,1] - Codigo do Curso Vigente                      º±±
±±º          ³  array[n,2] - Periodo Letivo                               º±±
±±º          ³  array[n,3] - Habilitacao                                  º±±
±±º          ³                                                            º±±
±±º          ³ ExpC1 - Versão do Curso Padrao                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ ExpA1 - Array contendo os cursos vigentes, periodos letivosº±±
±±º          ³         e disciplinas que nao podem ser migrados para ver- º±±
±±º          ³         sao simulada por existir apontamentos de notas ou  º±±
±±º          ³         faltas que seriam eliminadas do curriculo.         º±±
±±º          ³  array[n,1] - Codigo do curso vigente                      º±±
±±º          ³  array[n,2] - Periodo Letivo                               º±±
±±º          ³  array[n,3] - Habilitacao                                  º±±
±±º          ³  array[n,4] - Disciplinas que possuem apontamentos         º±±
±±º          ³   array[n,4,x,1] - Codigo da Disciplina                    º±±
±±º          ³   array[n,4,x,2] - Possui notas de atividades (.T. ou .F.) º±±
±±º          ³   array[n,4,x,3] - Possui notas de avaliação (.T. ou .F.)  º±±
±±º          ³   array[n,4,x,4] - Possui faltas(.T. ou .F.)               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function ACTstVer( aCodCur, cVersao )
Local aReturn := {} //retorno da funcao
Local cQuery  := ""
Local nI      := 0
Local nTam    := Len(aCodCur)
Local aDiscip := {}
Local cCodCur := ""
Local cPerlet := ""
Local cHabili := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Testar a query para cada interacao dos cursos passados como parametro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
for nI := 1 to nTam
	
	cQuery := " SELECT JAS_CODCUR, JAS_PERLET, JAS_HABILI, JAS_CODDIS, JAH_CURSO, "
	cQuery += "	  ( SELECT COUNT(*) "
	cQuery += "	 FROM " + RetSqlName("JBR")
	cQuery += "	 WHERE JBR_FILIAL = '" + xFilial("JBR") + "'"
	cQuery += "			 AND JBR_CODCUR = JAS.JAS_CODCUR "
	cQuery += "			 AND JBR_PERLET = JAS.JAS_PERLET "
	cQuery += "			 AND JBR_HABILI = JAS.JAS_HABILI "
	cQuery += "			 AND JBR_CODDIS = JAS.JAS_CODDIS "
	cQuery += "			 AND D_E_L_E_T_ = ' ' "
	cQuery += "  ) AS NJBR, "
	
	cQuery += "  ( SELECT COUNT(*) "
	cQuery += "	FROM " + RetSqlName("JDB")
	cQuery += "	 WHERE JDB_FILIAL = '" + xFilial("JDB") + "'"
	cQuery += "			 AND JDB_CODCUR = JAS.JAS_CODCUR "
	cQuery += "			 AND JDB_PERLET = JAS.JAS_PERLET "
	cQuery += "			 AND JDB_HABILI = JAS.JAS_HABILI "
	cQuery += "			 AND JDB_CODDIS = JAS.JAS_CODDIS "
	cQuery += "			 AND D_E_L_E_T_ = ' ' "
	cQuery += "  ) AS NJDB, "
	
	cQuery += "  ( SELECT COUNT(*) "
	cQuery += "	FROM " + RetSqlName("JCG")
	cQuery += "	 WHERE JCG_FILIAL = '" + xFilial("JCG") + "'"
	cQuery += "			 AND JCG_CODCUR = JAS.JAS_CODCUR "
	cQuery += "			 AND JCG_PERLET = JAS.JAS_PERLET "
	cQuery += "			 AND JCG_HABILI = JAS.JAS_HABILI "
	cQuery += "			 AND JCG_DISCIP = JAS.JAS_CODDIS "
	cQuery += "			 AND D_E_L_E_T_ = ' ' "
	cQuery += "  ) AS NJCG "
	
	cQuery += "    FROM " + RetSqlName("JAS") + " JAS, " + RetSqlName("JAH") + " JAH "
	cQuery += "   WHERE JAS_FILIAL = '" + xFilial("JAS") + "'"
	cQuery += "   AND JAS_CODCUR = '" + aCodCur[nI][1] + "'"
	cQuery += "   AND JAS_PERLET = '" + aCodCur[nI][2] + "'"
	cQuery += "   AND JAS_HABILI = '" + aCodCur[nI][3] + "'"
	cQuery += "   AND ( JAS_CODCUR IN ( SELECT JBR_CODCUR "
	cQuery += "  			FROM " + RetSqlName("JBR")
	cQuery += "   		     WHERE JBR_FILIAL = '" + xFilial("JBR") + "'"
	cQuery += "  			 AND JBR_CODCUR = JAS.JAS_CODCUR "
	cQuery += "  			 AND JBR_PERLET = JAS.JAS_PERLET "
	cQuery += "  			 AND JBR_HABILI = JAS.JAS_HABILI "
	cQuery += "  			 AND D_E_L_E_T_ = ' '	 ) "
	cQuery += "          OR JAS_CODCUR IN ( SELECT JDB_CODCUR "
	cQuery += "  			FROM " + RetSqlName("JDB")
	cQuery += "   		        WHERE JDB_FILIAL = '" + xFilial("JDB") + "'"
	cQuery += " 			 AND JDB_CODCUR = JAS.JAS_CODCUR "
	cQuery += "  			 AND JDB_PERLET = JAS.JAS_PERLET "
	cQuery += "  			 AND JDB_HABILI = JAS.JAS_HABILI "
	cQuery += "  			 AND D_E_L_E_T_ = ' '	 )  "
	cQuery += "          OR JAS_CODCUR IN( SELECT JCG_CODCUR "
	cQuery += "  			FROM " + RetSqlName("JCG")
	cQuery += "   		        WHERE JCG_FILIAL = '" + xFilial("JCG") + "'"
	cQuery += "  			 AND JCG_CODCUR = JAS.JAS_CODCUR "
	cQuery += "  			 AND JCG_PERLET = JAS.JAS_PERLET "
	cQuery += "  			 AND JCG_HABILI = JAS.JAS_HABILI "
	cQuery += "  			 AND D_E_L_E_T_ = ' '	 )  ) "
	cQuery += "   AND JAS.D_E_L_E_T_ = ' ' "
	cQuery += "   AND JAH_FILIAL = '" + xFilial("JCG") + "'"
	cQuery += "   AND JAH_CODIGO = JAS_CODCUR "
	cQuery += "   AND JAH.D_E_L_E_T_ = ' ' "
	cQuery += "   AND JAS_CODDIS NOT IN ( SELECT JAY_CODDIS "
	cQuery += "                             FROM " + RetSqlName("JAY")
	cQuery += "                             WHERE JAY_FILIAL = '" + xFilial("JAY") + "'"
	cQuery += "  			    				AND JAY_CURSO = JAH.JAH_CURSO "
	cQuery += "                              	AND JAY_VERSAO = '" + cVersao + "' "
	cQuery += "  			    				AND D_E_L_E_T_ = ' ' ) "
	
	
	cQuery := ChangeQuery(cQuery)
	
	if Select("TSTVER") > 0
		TSTVER->( dbclosearea() )
	endif
	
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TSTVER", .F., .F. )
	While ! TSTVER->( Eof() )
		
		cCodCur  := TSTVER->JAS_CODCUR
		cPerlet  := TSTVER->JAS_PERLET
		cHabili  := TSTVER->JAS_HABILI
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Armazena as disciplinas no formato                      ³
		//³  aArray[n,1] - Codigo da Disciplina                    ³
		//³  aArray[n,2] - Possui notas de atividades ( .t. / .f. )³
		//³  aArray[n,3] - Possui notas de avaliacao  ( .t. / .f. )³
		//³  aArray[n,4] - Possui faltas  ( .t. / .f. )            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AADD( aDiscip, { TSTVER->JAS_CODDIS, TSTVER->NJDB > 0, TSTVER->NJBR > 0, TSTVER->NJCG > 0  } )
		
		TSTVER->( dbskip() )
		
	End
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Formatar array de retorno, conforme documentacao da funcao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if len(aDiscip) > 0
		AADD( aReturn, { cCodCur, cPerlet, cHabili, aDiscip } )
		aDiscip := {}
	endif
	
next nI // vai para o proximo curso passado como parametro

TSTVER->( dbclosearea() )
dbSelectArea("JA2")

Return aReturn

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACChgVer  ºAutor  ³Wilker A. Valladaresº Data ³  03/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³A funcao deve refazer a grade curricular dos cursos vigentesº±±
±±º          ³periodos letivos e habilitacoes informados no parametro     º±±
±±º          ³aCodCur (JAS) de acordo com a versao curricular informada   º±±
±±º          ³no parametro cVersao, tendo como base sempre o mesmo curso  º±±
±±º          ³padrao ja vinculado aos cursos vigentes.                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParâmetros³ ExpA1 - Array com os cursos vigentes a serem alterados     º±±
±±º          ³  array[n,1] - Codigo do Curso Vigente                      º±±
±±º          ³  array[n,2] - Periodo Letivo                               º±±
±±º          ³  array[n,3] - Habilitacao                                  º±±
±±º          ³                                                            º±±
±±º          ³ ExpC1 - Versão do Curso Padrao a ser vinculada             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Nenhum                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACChgVer( aCodCur, cVersao )

Processa( {|| DoChgVer( aCodCur, cVersao ) } )

Return

Static Function DoChgVer( aCodCur, cVersao )
Local nI       := 0
Local nJ       := 0
Local nTam     := Len(aCodCur)
Local cCodCur  := ""
Local cPerlet  := ""
Local cHabili  := ""
Local cCodigo  := "" // codigo do curso padrao
Local cVerAnt  := "" // versao do curso de origem
Local cQuery   := ""
Local aDispAtu := {} // array das disciplinas de origem
Local aDispNew := {} // array das disciplinas de destino
Local nPos     := 0
Local aSaiu    := {} // array das disciplinas que sairam da grade atual
Local aEntrou  := {} // array das disciplinas que entraram na grade nova
Local lAtu     := .F.

ProcRegua( Len( aCodCur ) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Analisar os cursos vigentes passados como parâmetro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nI := 1 to nTam                           

    aEntrou  := {}
    aSaiu    := {}

	aDispAtu := {} 
	aDispNew := {} 
	
	cCodCur := aCodCur[nI][1]
	cPerlet := aCodCur[nI][2]
	cHabili := aCodCur[nI][3]

	IncProc( "Atualizando período letivo "+cPerLet+" do curso vigente "+cCodCur+if( !Empty(cHabili), " na habilitação "+cHabili+"...","...") )
	
	cCodigo := Posicione("JAH",1,xFilial("JAH") + cCodCur,"JAH_CURSO")
	cVerAnt := JAH->JAH_VERSAO
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Abre as disciplinas da versao atual                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " SELECT * FROM " + RetSqlName("JAY")
	cQuery += " WHERE JAY_FILIAL = '" + xFilial("JAY") + "'"
	cQuery += " AND JAY_CURSO = '" + cCodigo  + "'"
	cQuery += " AND JAY_VERSAO = '" + cVerAnt + "'"
	cQuery += " AND JAY_PERLET = '" + cPerlet + "'"
	cQuery += " AND JAY_HABILI = '" + cHabili + "'"
	cQuery += " AND D_E_L_E_T_ = ' ' "
	cQuery += " ORDER BY JAY_CODDIS "
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "GDEATU", .F., .F. )
	
	While ! GDEATU->( Eof() )
		AADD( aDispAtu, {  	GDEATU->JAY_CODDIS,		;
							GDEATU->JAY_CARGA, 		;
							GDEATU->JAY_FRQMIN, 	;
							GDEATU->JAY_QTDFAT,  	;
							GDEATU->JAY_VALOR, 	 	;
							GDEATU->JAY_MEMO1, 	 	;
							GDEATU->JAY_MEMO2, 	 	;
							GDEATU->JAY_TIPO } )
		
		GDEATU->( dbskip() )
	End

	if Select("GDEATU") > 0
  	   GDEATU->( dbclosearea() )
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Abre as disciplinas da versao nova passada como parâmetro ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " SELECT * FROM " + RetSqlName("JAY")
	cQuery += " WHERE JAY_FILIAL = '" + xFilial("JAY") + "'"
	cQuery += " AND JAY_CURSO = '"  + cCodigo + "'"
	cQuery += " AND JAY_VERSAO = '" + cVersao + "'" // versao do curso destino, passada via parametro
	cQuery += " AND JAY_PERLET = '" + cPerlet + "'"
	cQuery += " AND JAY_HABILI = '" + cHabili + "'"
	cQuery += " AND D_E_L_E_T_ = ' ' "
	cQuery += " ORDER BY JAY_CODDIS  "
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "GDENEW", .F., .F. )
	
	While ! GDENEW->( Eof() )
		AADD( aDispNew, {  	GDENEW->JAY_CODDIS,		;
							GDENEW->JAY_CARGA, 		;
							GDENEW->JAY_FRQMIN, 	;
							GDENEW->JAY_QTDFAT,  	;
							GDENEW->JAY_VALOR, 	 	;
							GDENEW->JAY_MEMO1, 	 	;
							GDENEW->JAY_MEMO2, 	 	;
							GDENEW->JAY_TIPO } )
		GDENEW->( dbskip() )
	End

	if Select("GDENEW") > 0
  	   GDENEW->( dbclosearea() )
	endif

	nJ := 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Analise da situação quais disciplinas sairam e quais entraram na grade  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	for nJ := 1 to len(aDispNew)
		nPos := aScan( aDispAtu, { |x| x[1] == aDispNew[nJ][1] })
		if nPos == 0 // nao tem a disciplina nova na grade atual
			AADD(aEntrou, { aDispNew[nJ][1], nJ} ) // guarda o codigo da disciplina e a posicao no aDispNew
		endif
	next nJ
	
	nJ := 0
	
	for nJ := 1 to len(aDispAtu)
		nPos := aScan( aDispNew, { |x| x[1] = aDispAtu[nJ][1] })
		if nPos == 0 // nao tem a disciplina atual na nova grade
			AADD(aSaiu, { aDispAtu[nJ][1], nJ } ) // guarda o codigo da disciplina e a posicao no aDispNew
		endif
	next nJ
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Após a analise, fazer o procedimento de atualizacao da JAS³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Incluir as disciplinas novas na grade atual³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nJ := 0
	if len( aEntrou ) > 0
		lAtu := .T.
		for nJ := 1 to len(aEntrou)
			JAS->( dbsetorder(2) )
			if  ! JAS->( dbseek( xFilial("JAS") + cCodCur + cPerlet + cHabili + aEntrou[ nJ, 1 ]  ) )
				if Reclock("JAS",.T. )
					JAS->JAS_FILIAL	:= xFilial("JAS")
					JAS->JAS_CODCUR 	:= cCodCur
					JAS->JAS_PERLET 	:= cPerlet
					JAS->JAS_HABILI		:= cHabili
					JAS->JAS_CODDIS		:= aEntrou[ nJ, 1 ]
					JAS->JAS_ITEM       := ACJasItm( cCodCur, cPerlet, cHabili )
                    JAS->JAS_ESCDIA 	:= "2"
					JAS->JAS_CARGA		:= aDispNew[ aEntrou[ nJ, 2 ] , 2 ] // 2 posicao do aEntrou guarda a posicao do conteudo JAY no aDispNew
					JAS->JAS_FRQMIN		:= aDispNew[ aEntrou[ nJ, 2 ] , 3 ]
					JAS->JAS_QTDFAT		:= aDispNew[ aEntrou[ nJ, 2 ] , 4 ]
					JAS->JAS_VALOR		:= aDispNew[ aEntrou[ nJ, 2 ] , 5 ]
					JAS->JAS_MEMO1		:= aDispNew[ aEntrou[ nJ, 2 ] , 9 ]
					JAS->JAS_MEMO2		:= aDispNew[ aEntrou[ nJ, 2 ] , 10]
					JAS->JAS_TIPO		:= aDispNew[ aEntrou[ nJ, 2 ] , 11]
					JAS->( MsUnlock() )                                    
				endif
			endif
		next nJ // fim loop aEntrou
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Retirar as disciplinas movidas das tabelas     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nJ := 0
	if len( aSaiu ) > 0
		lAtu := .T.

		for nJ := 1 to len(aSaiu)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Apaga a disciplina da JAS³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JAS->( dbsetorder(2) )
			if JAS->( dbseek( xFilial("JAS") + cCodCur + cPerlet + cHabili + aSaiu[ nJ, 1 ] ) )
				if Reclock("JAS",.F.)
					JAS->( dbdelete() )
					JAS->( MsUnlock() )
				endif
			endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Apaga a disciplina da JBL/JD2/JD9/JDA/JC7  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                           `
			
			//ÚÄÄÄ¿
			//³JBL³
			//ÀÄÄÄÙ
 			JBL->( dbsetorder(1) )
			JBL->( dbseek( xFilial("JBL") + cCodCur + cPerlet + cHabili ) )
			While ! JBL->( Eof() ) .AND. JBL->( JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI ) == xFilial("JBL")+cCodCur+cPerlet+cHabili
				if JBL->JBL_CODDIS == aSaiu[ nJ, 1 ]
					if Reclock("JBL",.F.)
						JBL->( dbDelete() )
						JBL->( MsUnlock() )
					endif
				endif
				
				JBL->( dbskip() )
			End
			//ÚÄÄÄ¿
			//³JD2³
			//ÀÄÄÄÙ
			JD2->( dbsetorder(1) )
			JD2->( dbseek( xFilial("JD2") + cCodCur + cPerlet + cHabili ) )
			While ! JD2->( Eof() ) .AND. JD2->( JD2_FILIAL+JD2_CODCUR+JD2_PERLET+JD2_HABILI ) == xFilial("JD2")+cCodCur+cPerlet+cHabili
				if JD2->JD2_CODDIS == aSaiu[ nJ, 1 ]
					if Reclock("JD2",.F.)
						JD2->( dbDelete() )
						JD2->( MsUnlock() )
					endif
				endif
				
				JD2->( dbskip() )
			End
			//ÚÄÄÄ¿
			//³JD9³
			//ÀÄÄÄÙ
			JD9->( dbsetorder(1) )
			JD9->( dbseek( xFilial("JD9") + cCodCur + cPerlet + cHabili ) )
			While ! JD9->( Eof() ) .AND. JD9->( JD9_FILIAL+JD9_CODCUR+JD9_PERLET+JD9_HABILI ) == xFilial("JD9")+cCodCur+cPerlet+cHabili
				if JD9->JD9_CODDIS == aSaiu[ nJ, 1 ]
					if Reclock("JD9",.F.)
						JD9->( dbDelete() )
						JD9->( MsUnlock() )                 
					endif
				endif
				
				JD9->( dbskip() )
			End
			//ÚÄÄÄ¿
			//³JDA³
			//ÀÄÄÄÙ
			JDA->( dbsetorder(1) )
			JDA->( dbseek( xFilial("JDA") + cCodCur + cPerlet + cHabili ) )
			While ! JDA->( Eof() ) .AND. JDA->( JDA_FILIAL+JDA_CODCUR+JDA_PERLET+JDA_HABILI ) == xFilial("JDA")+cCodCur+cPerlet+cHabili
				if JDA->JDA_CODDIS == aSaiu[ nJ, 1 ]
					if Reclock("JDA",.F.)
						JDA->( dbDelete() )
						JDA->( MsUnlock() )
					endif
				endif
				
				JDA->( dbskip() )
			End
			//ÚÄÄÄ¿
			//³JC7³
			//ÀÄÄÄÙ
			JC7->( dbsetorder(1) )
			JC7->( dbseek( xFilial("JC7") + cCodCur + cPerlet + cHabili ) )
			While ! JC7->( Eof() ) .AND. JC7->( JC7_FILIAL+JC7_CODCUR+JC7_PERLET+JC7_HABILI ) == xFilial("JC7")+cCodCur+cPerlet+cHabili
				if JC7->JC7_DISCIP == aSaiu[ nJ, 1 ]
					if Reclock("JC7",.F.)
						JC7->( dbDelete() )
						JC7->( MsUnlock() )
					endif
				endif
				
				JC7->( dbskip() )
			End
			
		next nJ // fim loop aSaiu
	endif
	
	if lAtu // houve atualizacao de grade
   JAR->( dbsetorder(1) )
   if JAR->( dbseek( xFilial("JAR") + cCodCur + cPerlet + cHabili ) )
      if Reclock("JAR",.F.)
	      JAR->JAR_VERSAO := cVersao 
	      JAR->( MsUnlock() )
		  endif
	  endif
   endif
	
Next nI // loop dos cursos vigentes passado no parametro

if Select("GDEATU") > 0
   GDEATU->( dbclosearea() )
endif
       
if Select("GDEATU") > 0
   GDENEW->( dbclosearea() )
endif
dbSelectArea("JA2")

Return                                                  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACJasItm  ºAutor  ³Wilker A. Valladaresº Data ³  04/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Procura o ultimo item do gravado para o mesmo curso, periodoº±±
±±º          ³e incrementa para fins de gravacao do JAS_ITEM              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParâmetros³ ExpC1 - Codigo do curso vigente                            º±±
±±º          ³ ExpC2 - Periodo letivo                                     º±±
±±º          ³ ExpC3 - Habilitacao                                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Nenhum                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function ACJasItm( cCodCur, cPerlet, cHabili )
Local cItem  := ""
Local cQuery := ""

cQuery := " SELECT MAX(JAS_ITEM) AS JAS_ITEM FROM " + RetSqlName("JAS") 
cQuery += "  WHERE JAS_FILIAL = '" + xFilial("JAS") + "'"
cQuery += "    AND  JAS_CODCUR = '" + cCodCur + "'"
cQuery += "    AND  JAS_PERLET = '" + cPerlet + "'"
cQuery += "    AND  JAS_HABILI = '" + cHabili + "'"
cQuery += "    AND  D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "MAXITEM", .F., .F. )

if Select("MAXITEM") > 0
   cItem := StrZero( Val(MAXITEM->JAS_ITEM) + 1 , nTamJASITEM )
endif                             

MAXITEM->( dbclosearea() )
dbSelectArea("JA2")

cItem := iif(Empty(cItem),StrZero(1,nTamJASITEM),cItem)

Return cItem


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ChkPool   ºAutor  ³Rafael Rodrigues    º Data ³ 14/Jul/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se ja existe um curso de pool para atender aa      º±±
±±º          ³demanda passada nos parametros.                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ChkPool( cAno, cPeriod, cUnidade, cTurma )
Local cQuery	:= ""
Local cAlias	:= GetNextAlias()
Local aRet		:= { "", "", "", .F. }

cQuery := "select distinct JAR_CODCUR, JAR_PERLET, JAR_HABILI"
cQuery += "  from "
cQuery += RetSQLName("JAH")+" JAH, "
cQuery += RetSQLName("JAR")+" JAR "
cQuery += " where JAH_FILIAL = '"+xFilial("JAH")+"' and JAH.D_E_L_E_T_ = ' '"
cQuery += "   and JAR_FILIAL = '"+xFilial("JAR")+"' and JAR.D_E_L_E_T_ = ' '"
cQuery += "   and JAH_CODIGO = JAR_CODCUR"
cQuery += "   and JAH_UNIDAD = '"+cUnidade+"'"
cQuery += "   and JAH_TIPO   = '006'"
cQuery += "   and JAR_ANOLET = '"+cAno+"'"
cQuery += "   and JAR_PERIOD = '"+cPeriod+"'"

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )

if (cAlias)->( !eof() )
	// Estrutura de retorno:
	// aRet[1] - Codigo do curso vigente
	// aRet[2] - Periodo letivo
	// aRet[3] - Habilitacao
	// aRet[4] - Flag se a turma informada ja existe (.T.) ou nao existe (.F.)
	aRet[1] := (cAlias)->JAR_CODCUR
	aRet[2] := (cAlias)->JAR_PERLET
	aRet[3] := (cAlias)->JAR_HABILI
	
	JBO->( dbSetOrder(1) )
	aRet[4] := JBO->( dbSeek( xFilial("JBO")+aRet[1]+aRet[2]+aRet[3]+cTurma ) )
else
	aRet[1] := GetSXENum("JAH", "JAH_CODIGO")
	aRet[2] := "01"
	aRet[3] := Space(6)
	aRet[4] := .F.
endif

(cAlias)->( dbCloseArea() )
dbSelectArea("JA2")

Return aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GrvPool   ºAutor  ³Rafael Rodrigues    º Data ³ 14/Jul/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria/atualiza pool a partir dos dados recebidos             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GrvPool( cCodCur, cPerLet, cHabili, cTurma, cAno, cPeriod, cUnidade, cPredio, cAndar, cSala, cCalend, dData1, dData2, aDiscip )
Local cItemJAY	:= ""
Local cItemJAS	:= ""
Local lAtuJAY	:= .F.
Local lAtuJAS	:= .F.
Local i

JAH->( dbSetOrder(1) )
if JAH->( !dbSeek( xFilial("JAH")+cCodCur ) )
	GeraCVPool( cCodCur, cAno, cPeriod, cUnidade, cCalend, dData1, dData2 )
endif

RecLock("JBO",.T.)
JBO->JBO_FILIAL	:= xFilial("JBO")
JBO->JBO_CODCUR	:= cCodCur
JBO->JBO_PERLET	:= cPerLet
JBO->JBO_HABILI	:= cHabili
JBO->JBO_TURMA	:= cTurma
JBO->JBO_CODLOC	:= cUnidade
JBO->JBO_CODPRE	:= cPredio
JBO->JBO_ANDAR	:= cAndar
JBO->JBO_CODSAL	:= cSala
JBO->JBO_LUGAR	:= Posicione( "JA5", 1, xFilial("JA5")+cUnidade+cPredio+cAndar+cSala, "JA5_LUGAR" )
JBO->JBO_LIVRE	:= JBO->JBO_LUGAR
JBO->( msUnlock() )

JAS->( dbSetOrder(1) )	// JAS_FILIAL+JAS_CODCUR+JAS_PERLET+JAS_HABILI+JAS_ITEM
JAS->( dbSeek( xFilial("JAS")+cCodCur+cPerLet+cHabili ) )
while JAS->( !eof() .and. JAS_FILIAL+JAS_CODCUR+JAS_PERLET+JAS_HABILI == xFilial("JAS")+cCodCur+cPerLet+cHabili )
	cItemJAS := JAS->JAS_ITEM
	JAS->( dbSkip() )
end

JAY->( dbSetOrder(2) )	// JAY_FILIAL+JAY_CURSO+JAY_VERSAO+JAY_PERLET+JAY_HABILI+JAY_ITEM+JAY_CODDIS
JAY->( dbSeek( xFilial("JAY")+JAH->(JAH_CURSO+JAH_VERSAO)+cPerLet+cHabili ) )
while JAY->( !eof() .and. JAY_FILIAL+JAY_CURSO+JAY_VERSAO+JAY_PERLET+JAY_HABILI == xFilial("JAY")+JAH->(JAH_CURSO+JAH_VERSAO)+cPerLet+cHabili )
	cItemJAY := JAY->JAY_ITEM
	JAY->( dbSkip() )
end

JAY->( dbSetOrder(1) )	// JAY_FILIAL+JAY_CURSO+JAY_VERSAO+JAY_PERLET+JAY_HABILI+JAY_CODDIS
JAS->( dbSetOrder(2) )	// JAS_FILIAL+JAS_CODCUR+JAS_PERLET+JAS_HABILI+JAS_CODDIS

for i := 1 to Len( aDiscip )
	if JAY->( !dbSeek( xFilial("JAY")+JAH->(JAH_CURSO+JAH_VERSAO)+cPerLet+cHabili+aDiscip[i] ) )
		RecLock("JAY",.T.)

		JAY->JAY_FILIAL	:= xFilial("JAY")
		JAY->JAY_CURSO	:= JAH->JAH_CURSO
		JAY->JAY_VERSAO	:= JAH->JAH_VERSAO
		JAY->JAY_ITEM	:= Soma1( cItemJAY )
		JAY->JAY_PERLET	:= cPerLet
		JAY->JAY_CODDIS	:= aDiscip[i]
		JAY->JAY_CARGA	:= Posicione("JAE",1,xFilial("JAE")+aDiscip[i], "JAE_CARGA")
		JAY->JAY_TIPO	:= CriaVar("JAY_TIPO")
		JAY->JAY_STATUS	:= CriaVar("JAY_STATUS")
		JAY->JAY_FRQMIN	:= CriaVar("JAY_FRQMIN")
		JAY->JAY_QTDFAT	:= CriaVar("JAY_QTDFAT")
		JAY->JAY_VALOR	:= CriaVar("JAY_VALOR")
		JAY->JAY_CONSDP	:= CriaVar("JAY_CONSDP")
		JAY->JAY_HABILI	:= cHabili
		JAY->JAY_ITEJAW	:= StrZero( 1, Len(JAY->JAY_ITEJAW) )
		JAY->( msUnlock() )
		
		cItemJAY	:= JAY->JAY_ITEM
		lAtuJAY		:= .T.
	endif
	
	if JAS->( !dbSeek( xFilial("JAS")+cCodCur+cPerLet+cHabili+aDiscip[i] ) )
		RecLock("JAS",.T.)
		JAS->JAS_FILIAL	:= xFilial("JAS")
		JAS->JAS_CODCUR	:= cCodCur
		JAS->JAS_PERLET	:= cPerLet
		JAS->JAS_HABILI	:= cHabili
		JAS->JAS_ITEM	:= Soma1( cItemJAS )
		JAS->JAS_CODDIS	:= aDiscip[i]
		JAS->JAS_CARGA	:= Posicione("JAE",1,xFilial("JAE")+aDiscip[i], "JAE_CARGA")
		JAS->JAS_FRQMIN	:= CriaVar("JAS_FRQMIN")
		JAS->JAS_AMG_	:= CriaVar("JAS_AMG_")
		JAS->JAS_QTDFAT	:= CriaVar("JAS_QTDFAT")
		JAS->JAS_TIPO	:= CriaVar("JAS_TIPO")
		JAS->JAS_VALOR	:= CriaVar("JAS_VALOR")
		JAS->JAS_TIPNOT	:= CriaVar("JAS_TIPNOT")
		JAS->JAS_ESCDIA	:= CriaVar("JAS_ESCDIA")
		JAS->JAS_QAULAS	:= CriaVar("JAS_QAULAS")
		JAS->( msUnlock() )

		cItemJAS	:= JAS->JAS_ITEM
		lAtuJAS		:= .T.
	endif
next i

// Recalcula as cargas horarias dos periodos letivos e cursos
if lAtuJAS
	cSQL := "update "+RetSQLName("JAR")+" set JAR_CARGA = ( Select sum(JAS_CARGA)"
	cSQL += "                                                 from "+RetSQLName("JAS")+" JAS"
	cSQL += "                                                where jas_filial = '"+xFilial("JAS")+"' and JAS.D_E_L_E_T_ = ' '"
	cSQL += "                                                  and jas_codcur = jar_codcur"
	cSQL += "                                                  and jas_perlet = jar_perlet"
	cSQL += "                                                  and jas_habili = jar_habili )"
	cSQL += " where jar_filial = '"+xFilial("JAR")+"' and D_E_L_E_T_ = ' '"
	cSQL += "   and jar_codcur = '"+cCodCur+"'"
	
	TCSQLExec( cSQL )
	
	cSQL := "update "+RetSQLName("JAH")+" set JAH_CARGA = ( Select sum(JAR_CARGA)"
	cSQL += "                                                 from "+RetSQLName("JAR")+" JAR"
	cSQL += "                                                where jar_filial = '"+xFilial("JAR")+"' and JAR.D_E_L_E_T_ = ' '"
	cSQL += "                                                  and jar_codcur = jah_codigo)"
	cSQL += " where jah_filial = '"+xFilial("JAH")+"' and D_E_L_E_T_ = ' '"
	cSQL += "   and jah_codigo = '"+cCodCur+"'"
	
	TCSQLExec( cSQL )
	
	TCSQLExec( "commit" )
endif

if lAtuJAY
	cSQL := "update "+RetSQLName("JAW")+" set JAW_CARGA = ( Select sum(JAY_CARGA)"
	cSQL += "                                                 from "+RetSQLName("JAY")+" JAY"
	cSQL += "                                                where jay_filial = '"+xFilial("JAY")+"' and JAY.D_E_L_E_T_ = ' '"
	cSQL += "                                                  and jay_curso  = jaw_curso"
	cSQL += "                                                  and jay_versao = jaw_versao"
	cSQL += "                                                  and jay_perlet = jaw_perlet"
	cSQL += "                                                  and jay_habili = jaw_habili )"
	cSQL += " where jaw_filial = '"+xFilial("JAW")+"' and D_E_L_E_T_ = ' '"
	cSQL += "   and jaw_curso  = '"+JAH->JAH_CURSO+"'"
	cSQL += "   and jaw_versao = '"+JAH->JAH_VERSAO+"'"
	
	TCSQLExec( cSQL )

	cSQL := "update "+RetSQLName("JAF")+" set JAF_CARGA = ( Select sum(JAW_CARGA)"
	cSQL += "                                                 from "+RetSQLName("JAW")+" JAW"
	cSQL += "                                                where jaw_filial = '"+xFilial("JAW")+"' and JAW.D_E_L_E_T_ = ' '"
	cSQL += "                                                  and jaw_curso  = jaf_cod"
	cSQL += "                                                  and jaw_versao = jaf_versao )"
	cSQL += " where jaf_filial = '"+xFilial("JAF")+"' and D_E_L_E_T_ = ' '"
	cSQL += "   and jaf_cod    = '"+JAH->JAH_CURSO+"'"
	cSQL += "   and jaf_versao = '"+JAH->JAH_VERSAO+"'"

	TCSQLExec( cSQL )
	
	TCSQLExec( "commit" )
endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GeraCVPoolºAutor  ³Rafael Rodrigues    º Data ³ 14/Jul/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria um curso vigente de pool                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GeraCVPool( cCodCur, cAno, cPeriod, cUnidade, cCalend, dData1, dData2 )
Local cQuery	:= ""
Local cAlias	:= GetNextAlias()

cQuery := "select JAF.R_E_C_N_O_ REC"
cQuery += "  from "
cQuery += RetSQLName("JAF")+" JAF, "
cQuery += RetSQLName("JAH")+" JAH "
cQuery += " where JAF_FILIAL = '"+xFilial("JAF")+"' and JAF.D_E_L_E_T_ = ' '"
cQuery += "   and JAH_FILIAL = '"+xFilial("JAH")+"' and JAH.D_E_L_E_T_ = ' '"
cQuery += "   and JAF_COD    = JAH_CURSO"
cQuery += "   and JAF_VERSAO = JAH_VERSAO"
cQuery += "   and JAH_TIPO   = '006'"

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )

if (cAlias)->( !eof() )
	JAF->( dbGoTo( (cAlias)->REC ) )
else	
	RecLock("JAF", .T.)
	JAF->JAF_FILIAL	:= xFilial("JAF")
	JAF->JAF_COD	:= GetSXENum("JAF","JAF_COD")
	JAF->JAF_VERSAO := StrZero(1, TamSX3("JAF_VERSAO")[1])
	JAF->JAF_DESC	:= "Pool de disciplinas"
	JAF->JAF_DESMEC	:= "Pool de disciplinas"
	JAF->JAF_TIPHOR	:= "1"		// Hora Aula
	JAF->JAF_PROVAO	:= "2"		// Nao
	JAF->JAF_REGIME	:= "002"	// Semestral
	JAF->JAF_CRIAVA	:= "1"		// Nota
	JAF->JAF_PROCUR	:= "2"		// Nao
	JAF->JAF_TIPGRD	:= "1"		// Semanal
	JAF->( msUnlock() )

	RecLock("JAW", .T.)
	JAW->JAW_FILIAL	:= xFilial("JAW")
	JAW->JAW_CURSO	:= JAF->JAF_COD
	JAW->JAW_VERSAO	:= JAF->JAF_VERSAO
	JAW->JAW_ITEM	:= StrZero( 1, Len(JAW->JAW_ITEM) )
	JAW->JAW_PERLET	:= StrZero( 1, Len(JAW->JAW_ITEM) )
	JAW->JAW_DPERLE	:= "1º Semestre"
	JAW->( msUnlock() )
endif

RecLock("JAH", .T.)
JAH->JAH_FILIAL	:= xFilial("JAH")
JAH->JAH_CURSO	:= JAF->JAF_COD
JAH->JAH_VERSAO	:= JAF->JAF_VERSAO
JAH->JAH_CODIGO	:= cCodCur
JAH->JAH_DESC	:= JAF->JAF_DESC
JAH->JAH_AMG_	:= "2"
JAH->JAH_TIPO	:= "006"
JAH->JAH_STATUS	:= "1"
JAH->JAH_UNIDAD	:= cUnidade
JAH->JAH_MAXDIS	:= 1
JAH->( msUnlock() )

RecLock("JAR", .T.)
JAR->JAR_FILIAL	:= xFilial("JAR")
JAR->JAR_CODCUR	:= JAH->JAH_CODIGO
JAR->JAR_PERLET	:= StrZero( 1, Len(JAR->JAR_PERLET) )
JAR->JAR_DPERLE	:= "1º Semestre"
JAR->JAR_DATA1	:= dData1
JAR->JAR_DATA2	:= dData2
JAR->JAR_ANOLET	:= cAno
JAR->JAR_PERIOD	:= cPeriod
JAR->JAR_DPMAX	:= CriaVar( "JAR_DPMAX" )
JAR->JAR_ALTGRA	:= "1"
JAR->JAR_MEDAPR	:= CriaVar( "JAR_MEDAPR" )
JAR->JAR_EXAME	:= CriaVar( "JAR_EXAME" )
JAR->JAR_MEDEXA	:= CriaVar( "JAR_MEDEXA" )
JAR->JAR_DEPREP	:= CriaVar( "JAR_DEPREP" )
JAR->JAR_AULA1	:= CriaVar( "JAR_AULA1" )
JAR->JAR_AULA2	:= CriaVar( "JAR_AULA2" )
JAR->JAR_AULA3	:= CriaVar( "JAR_AULA3" )
JAR->JAR_AULA4	:= CriaVar( "JAR_AULA4" )
JAR->JAR_AULA5	:= CriaVar( "JAR_AULA5" )
JAR->JAR_AULA6	:= CriaVar( "JAR_AULA6" )
JAR->JAR_AULA7	:= CriaVar( "JAR_AULA7" )
JAR->JAR_QTDVAG	:= 9999
JAR->JAR_QTDLIV	:= 9999
JAR->JAR_CALACA	:= cCalend
JAR->JAR_APFALT	:= CriaVar( "JAR_APFALT" )
JAR->JAR_FALTAS	:= CriaVar( "JAR_FALTAS" )
JAR->JAR_FRQMIN	:= CriaVar( "JAR_FRQMIN" )
JAR->JAR_MAXDIS	:= CriaVar( "JAR_MAXDIS" )
JAR->JAR_NOTMIN	:= CriaVar( "JAR_NOTMIN" )
JAR->JAR_CRIAVA	:= CriaVar( "JAR_CRIAVA" )
JAR->JAR_EQVCON	:= CriaVar( "JAR_EQVCON" )
JAR->JAR_COBMAT	:= CriaVar( "JAR_COBMAT" )
JAR->( msUnlock() )

RecLock("JBN", .T.)
JBN->JBN_FILIAL	:= xFilial("JBN")
JBN->JBN_CODCUR	:= JAH->JAH_CODIGO
JBN->JBN_HABILI	:= JAR->JAR_HABILI
JBN->JBN_PERLET	:= JAR->JAR_PERLET
JBN->( msUnlock() )

(cAlias)->( dbCloseArea() )
dbSelectArea("JA2")

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AcCodCliBxºAutor  ³Eduardo de Souza    º Data ³ 04/Ago/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o codigo do cliente/loja a ser utilizado na pesquisaº±±
±±º          ³Se o aluno possuir bolsa do tipo empresa, o codigo do clientº±±
±±º          ³e podera ser diferente; desta forma, busca o codigo correto º±±
±±º          ³para as integracoes                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºProgramador ³ Data   ³ BOPS ³  Motivo da Alteracao                     º±±
±±ºÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ º±±
±±ºVOLPIX      ³17/01/07³114308³ ROTINA ALTERADA PARA RETORNAR O CODIGO   º±±
±±º            ³        ³      ³ DO CLIENTE VALIDO PARA GERACAO DO BOLETO º±±
±±º            ³        ³      ³ CASO O ALUNO TENHA BOLSA EMPRESA O MESMO º±±
±±º            ³        ³      ³ RETORNA O CODIGO DO CLIENTE PARA GERACAO º±±
±±º            ³        ³      ³ DO BOLETO E VALIDACOES                   º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

*/
Function AcCodCliBx(cCodCli, cLoja, cNumRa, cPrefixo, cCursoV)
Local aRet			:= {}
Local aArea 		:= GetArea()
Local lAchou		:= .F.
local bCondicao
Default cPrefixo	:= Space(TamSX3("E1_PREFIXO")[1])
Default cCursoV		:= Space(TamSX3("JAH_CODIGO")[1])
Default cCodCli		:= Space(TamSX3("E1_CLIENTE")[1])
Default cLoja		:= Space(TamSX3("E1_LOJA")[1])      

If ! FunName() == 'ACAA480'
	cCursoV	:= Substr(SE1->E1_NRDOC,1,TamSX3("JBE_CODCUR")[1])
Endif

bCondicao	:= {|| Iif(!Empty(cCursoV), cCursoV == JC5->JC5_CURSO .Or. Empty(JC5->JC5_CURSO) , .T.) .And. Iif(cPrefixo == "MAT", JC5->JC5_MATR == '1', .T.) }

JA2->(dbSetOrder(1))
If JA2->(DbSeek(xFilial("JA2")+cNumra))
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se o codigo divergir, verificar se existe bolsa empresa para ³
	//³o aluno; neste caso, atualizar com o codigo encontrado na JA2³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If cCodCli + cLoja <> JA2->(JA2_CLIENT + JA2_LOJA)
		If JAH->( FieldPos("JAH_TPPARC") ) > 0 .and. Posicione("JAH",1,xFilial("JAH")+cCursoV,"JAH_TPPARC") == "2" // Se o tipo de parcelamento for por forma de pagamento
			cCodCli := JA2->JA2_CLIENT
			cLoja	:= JA2->JA2_LOJA
		Else
			JC5->(dbSetOrder(1))
			If JC5->(DbSeek(xFilial("JC5")+cNumra))
				JC4->(DbSetOrder(1))
				While JC5->(!Eof()) .And. JC5->(JC5_FILIAL + JC5_NUMRA) == xFilial("JC5") + cNumra .And. !lAchou
					If JC4->(DbSeek(xFilial("JC4")+JC5->JC5_TIPBOL))
						If DtoS(dDataBase) >= DtoS(JC5->JC5_DTVAL1) .And. DtoS(dDataBase) <= DtoS(JC5->JC5_DTVAL2) .And. Eval(bCondicao)
							
							If cCodCli + cLoja == JC5->(JC5_CLIENT + JC5_LOJA)
								/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³O aluno realmente possui uma bolsa empresa vinculada ao codi-³
								//³go do cliente do titulo.                                     ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
								lAchou 	:= .T.
								cCodCli := JA2->JA2_CLIENT
								cLoja	:= JA2->JA2_LOJA
							Else
								lAchou 	:= .T.
								cCodCli := JC5->JC5_CLIENT
								cLoja	:= JC5->JC5_LOJA
							Endif
						Endif
					Endif
					JC5->(DbSkip())
				End
			Endif
		EndIf
	Endif
Endif

If !lAchou .And. Empty(cCodCli) .And. Empty(cLoja)
	If FunName() == 'ACAA480'
		//Verifica o responsável financeiro, pois o código do cliente é diferente do aluno.
		JC1->(dbSetOrder(1))
		JC1->(dbSeek(xFilial("JC1")+cNumra))
		While JC1->(!Eof() .And. JC1_FILIAL+JC1_NUMRA == xFilial("JC1")+cNumra)
			If JC1->JC1_TIPO $ '23' // Responsaveis financeiros ou ambos
				aAdd(aRet, {JC1->JC1_CLIENT,JC1->JC1_LOJA})
				lAchou := .T.
				Exit
			EndIf	
			JC1->(dbSkip())
		EndDo
	EndIf
	If !lAchou
		aAdd(aRet, {JA2->JA2_CLIENT, JA2->JA2_LOJA})	
	EndIf
Else
	aAdd(aRet, {cCodCli, cLoja})
Endif

RestArea(aArea)
Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GEExistCpoºAutor  ³Viviane Miam        º Data ³ 10/Ago/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna .T. se o valor digitado na consulta foi encontrado, º±±
±±º          ³respeitando as regras de visibilidade. Essa validação é rea-º±±
±±º          ³lizada tanto na consulta F5 quando na digitação do campo.   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GEExistCpo( cAlias, cFiltro, nOrdem )
Local   lCharPerm       := .T.   //Flag para controle dos caracteres inseridos na query. 
Local 	nInd			:= 0
Local 	nPosicao		:= 1
Local 	cIndice 		:= ""
Local 	cCampos 		:= ""
Local 	cQuery			:= ""
Local 	cQuery1			:= ""
Local 	aCampos 		:= {}
Local 	aTamanhos		:= {}
Local 	aValores		:= {}
Local   lRet			:= .F.
Local   cVisibilidade	:= ""
Default cFiltro 		:= &(ReadVar())
Default	nOrdem			:= 0
                       
SX2->( DbSetOrder(1) )
SX2->( MsSeek(cAlias) )

dbSelectArea( cAlias )

if nOrdem > 0
	dbSetOrder( nOrdem )  
endif

cIndice := (cAlias)->( IndexKey() )
aCampos := AcSepara( cIndice, "+" )

For nInd := 2 To Len( aCampos )
	aCampos[nInd] := StrTran(Upper(aCampos[nInd]), "DTOS(", "")
	aCampos[nInd] := StrTran(Upper(aCampos[nInd]), ")", "")	
	Aadd(aTamanhos, TamSX3( aCampos[nInd])[1])
Next

For nInd := 1 To Len( aTamanhos ) 
	if !Empty(cFiltro) .and. Len(cFiltro) >= nPosicao
		Aadd(aValores, Substr(cFiltro, nPosicao, aTamanhos[nInd]))
		nPosicao += aTamanhos[nInd]
	endif
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o termo a ser validado não montara uma query invalida.                ³
//|Analisa a existencia de caracteres que possam dar entendimento incoerente a query ³
//|Em caso positivo, funcao retorna False e alerta o usuario sobre o caractere invali³
//³Ex: Usuario digita ' e query valida WHERE CAMPO = ' ' '                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nInd := 1 to len(aValores)
	if "'" $ alltrim(aValores[nInd]) 
	 	lCharPerm := .F.  
	 	lRet      := .F.
	 	msgInfo("Não são permitidas consultas contendo o caractere '")
	 	exit
	endif
Next nInd 


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a query para consulta do termo informado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lCharPerm
	cQuery := "SELECT COUNT(*) QUANT"
	cQuery += "    FROM " + RetSQLName(cAlias) + " " + cAlias
	
	if !Empty( AcGetFil( cAlias ) ) 
		cVisibilidade := " WHERE " + AcGetFil( cAlias )
	Endif 
	
	if Empty( cVisibilidade )
		cQuery += " WHERE " + ACAliasPrf( cAlias ) + "_FILIAL = '" + xFilial(cAlias) + "' "
		cQuery += "   AND " + cAlias + ".D_E_L_E_T_ <> '*' "	
	Endif
	    
	
	if Len( aValores ) > 0
		For nInd := 1 To Len( aValores)                                               
			cQuery1 += "  AND " + aCampos[nInd+1] + " = '" + aValores[nInd] + "' "
		Next  
	ENDIF
	   
	if !Empty( cVisibilidade)
	    cQuery += cVisibilidade + cQuery1
	else
		cQuery += cQuery1
	endif
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "QRYVIS", .F., .F. )
		
	if (QRYVIS->QUANT) > 0
		lRet	:= .T.
	endif
		
	QRYVIS->( dbCloseArea() )
	dbSelectArea( cAlias )
endif


Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAliasPrfºAutor  ³Viviane Miam        º Data ³ 14/Ago/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Determina o prefixo dos campos de uma tabela a partir de    º±±
±±º          ³seu alias. Alias iniciados com S utilizam 2 posicoes nos    º±±
±±º          ³prefixos dos campos, enquanto os demais alias utilizam as   º±±
±±º          ³tres posicoes.                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAliasPrf( cAlias )
Return if(Left(cAlias, 1) == "S", Subs(cAlias,2), cAlias)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACVincMat ºAutor  ³ Gustavo Henrique   º Data ³  14/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Verifica se deve vincular a matricula ao pagamento, no     º±±
±±º          ³ momento da baixa do titulo de matricula - ACFina070()      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACVincMat(cNumRA, cCurso, cPerLet, cHabili)

Local lVincMat := .F.

lVincMat := (Posicione("JB5",1,xFilial("JB5")+cCurso+cPerLet+cHabili+"01", "JB5_MATPAG") == "1")

If JAH->( FieldPos( "JAH_TPPARC" ) ) > 0
	JAH->( dbSetOrder(1) ) //Ordem: JAH_FILIAL+JAH_CODIGO
	JAH->( dbSeek(xFilial("JAH")+cCurso) )
endif
			
If JAH->( FieldPos( "JAH_TPPARC" ) > 0 ) .And. JAH->JAH_TPPARC == "2" .And. JF6->( FieldPos( "JF6_MATPAG" ) > 0 )
	JIE->( dbSetOrder(2))
	JIG->( dbSetOrder(2))
	JF6->( dbSetOrder(1) )
	JIE->( MsSeek( xFilial("JIE") + cNumRA ) )
	JIG->( MsSeek( xFilial("JIG") + JIE->JIE_CODPLA + cCurso + cPerLet + cHabili ) )
	JF6->( MsSeek( xFilial("JF6") + JIG->JIG_CODFOR ) )
	lVincMat := (JF6->JF6_MATPAG == "1")
EndIf

Return lVincMat


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACMatBx  ºAutor  ³ Gustavo Henrique   º Data ³ 14/08/06    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Verifica se todos os titulos de matricula estao baixados   º±±
±±º          ³ para efetivar a matricula do aluno no curso.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACMatBx(cNumRA, cPrf, cNRDoc, cPrfMAT, lAberto)

Local lRet		:= .T.
Local aArea		:= GetArea() 
Local aAreaSE1	:= SE1->( GetArea() )         
Local aAreaSA1	:= SA1->( GetArea() )                 

Default lAberto := .T. //verifica se existe saldo > 0

if cPrf == cPrfMAT //Se for baixa de boleto com prefixo MAT (Matricula)

	SE1->( dbSetOrder(18) ) //Ordem: E1_FILIAL+E1_NUMRA+DTOS(E1_VENCTO)+E1_PREFIXO
	SE1->( MsSeek( xFilial("SE1") + cNumRA  ) ) 
	
	While SE1->( ! EoF() .And. E1_FILIAL + E1_NUMRA == xFilial("SE1") + cNumRA )
		If AllTrim(SE1->E1_PREFIXO) == AllTrim(cPrf) .and. SE1->E1_NRDOC == cNRDoc .and. Iif(lAberto, SE1->E1_SALDO > 0, SE1->E1_SALDO <= 0 ) 
			lRet := .F.
			Exit
		EndIf	
		SE1->( dbSkip() )     
	End

endif

RestArea( aAreaSE1 )
RestArea( aAreaSA1 )
RestArea( aArea )

Return lRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ ACPictureºAutor  ³ Cristina S. Souza  º Data ³ 11/12/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Retorna a mascara apropriada para o campo informado        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACPicture(cCampo)
Local nTam
Local nDec
Local nPonto 
Local cMask

SX3->(dbSetOrder(2))
SX3->(dBSeek(cCampo))

If UPPER(SX3->X3_TIPO) <> "N"
	Return SX3->X3_PICTURE
Elseif 	UPPER(SX3->X3_TIPO) == "N" .and. Upper(Substr(SX3->X3_PICTVAR,1,2))=="U_"
	Return Eval({||&(SX3->X3_PICTVAR)})
Endif

nTam := SX3->X3_TAMANHO
nDec := SX3->X3_DECIMAL
nPonto := Iif(nDec > 0, 1, 0 )
 
cMask := Replicate("9", nTam - (nDec + nPonto)) + Iif(nPonto > 0, ".", "") + Replicate("9", nDec)

Return cMask
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACVerDPComp  ºAutor  ³ Karen Honda    º Data ³ 22/12/06    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Verifica se aluno está aprovado na disciplina, conforme tipo±±
±±º          ³ de aprovação do componente curricular, se o mesmo existir  º±±   
±±ºParametros ³ <cNumRa>: Numero do RA                                     ±±
±±º           ³ <cCodCur> : Código curso vigente                          º±±
±±º           ³ <cPerLet> : Periodo Letivo                                º±±
±±º           ³ <cHabili> : Habilitação                                   º±±
±±º           ³ <cDiscip> : Codigo disciplina                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
         
Function ACVerDPComp(cNumRA, cCodCur, cPerLet, cHabili, cDiscip)

Local lExistJI6 := TCCanOpen(RetSQLName("JI6"))
Local cCodComp 
Local cTipoApr
Local lAprovComp := .f. 
Local lRet                                               

//  verifica se disciplina pertence a componente curricular
JAS->( dbSetOrder(2) )
JAS->( dbSeek( xFilial("JAS") + cCodcur + cPerlet + cHabili + cDiscip ) )
cCodComp := If( JAS->(FieldPos("JAS_COMP")) > 0, JAS->JAS_COMP,"")                           
    
cTipoApr := ""
If lExistJI6 .and. !Empty(cCodComp)
	// se for componente curricular verifica tipo de aprovação
	JI6->( dbSetOrder(1) )
	JI6->( dbSeek( xFilial("JI6") + cNumRA + cCodcur + cCodComp ) )
	If JI6->( !Eof() )
		// verifica se tipo de aprovação é por componente(1) ou item a item(2)
		cTipoApr := Posicione("JI3",1,xFilial("JI3") + cCodcur + cPerlet + cHabili + cCodComp, "JI3_TIPAPR" )
		lAprovComp := JI6->JI6_SITUAC == "2"      // verifica se componente esta aprovado
	EndIf                               
EndIf
           
If lAprovComp .and. cTipoApr == "1" 
	// se componente esta aprovado e aprovação for por componente -> aprova aluno
	lRet := .T.
Else
	lRet := .F.
EndIf



Return lRet
           
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACVerRPComp  ºAutor  ³ Karen Honda    º Data ³ 22/12/06    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Verifica se aluno está reprovado na disciplina, conforme tipo±±
±±º          ³ de reprovação do componente curricular, se o mesmo existir  º±±   
±±ºParametros ³ <cNumRa>: Numero do RA                                     ±±
±±º           ³ <cCodCur> : Código curso vigente                          º±±
±±º           ³ <cPerLet> : Periodo Letivo                                º±±
±±º           ³ <cHabili> : Habilitação                                   º±±
±±º           ³ <cDiscip> : Codigo disciplina                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±± Retorno: Array <1> : Codigo da disciplina reprovada por componente      ±±
±±                <2> : Periodo Letivo                                     ±±
±±                <3> : Turma											   ±±
±±                <4> : Codigo do curso									   ±±	
±±				  <5> : Habilitação 									   ±±
±±				  <6> :	situacao do componente							   ±±
±±				  <7> :	situacao da disciplina							   ±±
±±																		   ±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
         
Function ACVerRPComp(cNumRA, cCodCur, cPerLet, cHabili, cDiscip)

Local lExistJI6 := TCCanOpen(RetSQLName("JI6"))
Local cCodComp // código do componente
Local cTipoRepr // tipo de reprovação do componente
Local aDiscRp := {}  // array com as disciplinas do componente
Local cQuery

//  verifica se disciplina pertence a componente curricular
JAS->( dbSetOrder(2) )
JAS->( dbSeek( xFilial("JAS") + cCodcur + cPerlet + cHabili + cDiscip ) )

cCodComp := If( JAS->(FieldPos("JAS_COMP")) > 0, JAS->JAS_COMP,"")                           
cTipoApr := ""

If lExistJI6 .and. !Empty(cCodComp)

	// se for componente curricular verifica tipo de reprovação
	JI6->( dbSetOrder(1) )
	JI6->( dbSeek( xFilial("JI6") + cNumRA + cCodcur + cCodComp ) )

	If JI6->( !Eof() )

		// verifica se tipo de reprovação é por componente(1) ou item a item(2)
		cTipoRepr := Posicione("JI3",1,xFilial("JI3") + cCodcur + cPerlet + cHabili + cCodComp, "JI3_TIPREP" )

		If JI6->JI6_SITUAC $ "345" .and. cTipoRepr == "1" 

			// se componente esta reprovado e reprovação for por componente -> reprovar todas disciplinas do componente
			
			// pega todas as disciplinas do componente que nao foram reprovadas
            cQuery := " SELECT DISTINCT JAS.JAS_CODDIS, "
            cQuery += " JC7.JC7_PERLET, JC7.JC7_TURMA,  "
			cQuery += " JC7.JC7_CODCUR,JC7.JC7_HABILI,JC7.JC7_SITDIS "
            cQuery += " FROM " + RetSQLName("JAS") + " JAS, "
            cQuery +=   RetSQLName("JC7") + " JC7 "
            cQuery += " WHERE JC7.JC7_FILIAL = '" + xFilial("JC7") + "' "
            cQuery += " AND JAS.JAS_FILIAL = '" + xFilial("JAS") + "' "
			cQuery += " AND JAS.JAS_CODCUR = '" + cCodcur + "' " 
			cQuery += " AND JAS.JAS_PERLET = '" + cPerlet + "' " 
			cQuery += " AND JAS.JAS_HABILI = '" + cHabili + "' " 			
			cQuery += " AND JAS.JAS_COMP = '" + cCodComp + "' "
			cQuery += " AND JAS.D_E_L_E_T_ <> '*' "
			cQuery += " AND JC7.JC7_DISCIP = JAS.JAS_CODDIS "
			cQuery += " AND JC7.JC7_CODCUR = JAS.JAS_CODCUR "
			cQuery += " AND JC7.JC7_PERLET = JAS.JAS_PERLET "
			cQuery += " AND JC7.JC7_SITUAC = '2' "
			cQuery += " AND JC7.JC7_NUMRA = '" + cNumRA + "' "
			cQuery += " AND JC7.D_E_L_E_T_ <> '*' "

			cQuery := ChangeQuery( cQuery )
			dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "QRYVIS", .F., .F. )
			
			While QRYVIS->( !Eof() )

			    AaDD( aDiscRp, { QRYVIS->JAS_CODDIS, ;
			    				 QRYVIS->JC7_PERLET, ;
			    				 QRYVIS->JC7_TURMA , ;
			    				 QRYVIS->JC7_CODCUR, ;
			    				 QRYVIS->JC7_HABILI, ;
			    				 JI6->JI6_SITUAC   , ;
			    				 QRYVIS->JC7_SITDIS } ) 
				QRYVIS->( DBSkip() )

			EndDo

            QRYVIS->( dbCloseArea() )
			
		EndIf

	EndIf                               

EndIf

Return aDiscRp

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ PegaSX3  ³ Autor ³ Carlos Roberto        ³ Data ³ 02/02/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Alimenta os vetores aHead com os campo do Alias            ³±±
±±³          ³ 											                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Educacional - Sigage                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function PegaSX3(cAlias)
aHead   := {}

dbSelectArea("SX3")
dbSetOrder(1)
SX3->( dbSeek( cAlias ) )
While SX3->( !EOF() ) .and. X3_ARQUIVO == cAlias
	if (SX3->X3_CONTEXT <> 'V')
		aAdd(aHead,  SX3->X3_CAMPO)
	endif	
	SX3->( dbSkip() )
Enddo

dbSelectArea(cAlias)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACTrfAlu ³ Autor ³ Carlos Roberto        ³ Data ³ 06/02/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Confirma a transferencia do aluno para outra filial        ³±±
±±³          ³ 											                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Educacional - Sigage                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ACTrfAluno(cRAPer, cFildes, cFilAnt, cCursoN, cCurOri)
Local i,j	   := 0
Local cNumra   := ""
Local cBolsa   := ""
Local cCliente := ""
Local aDad     := {}
Local aDadSE1  := {}
Local aHeadJC5 := {}
Local aHeadSE1 := {}
Local cRaAnt   := "" 
Local cCodCliAnt := ""
Local cCodLjAnt  := ""
Local cE1NumAnt  := ""
Local cPrefAnt   := "" 
Local cE1NumNov  := ""
Local nItem := 0	//-- Verificar Item da JC6 (Documentos)
Local nRecJc6 := 0  
Local JC6Doc := ""
Local nRecJc6Vol := 0

Private aHead  := {}
    
dbSelectArea("JA2")
dbSetOrder(1) // JA2_FILIAL+JA2_NUMRA
JA2->( dbSeek(xFilial("JA2") + cRAPer) ) //-- Ra da filial de Destino (é a filial que eu estou usando!)
//-- Ativar o aluno
RecLock("JA2",.F.)
JA2->JA2_STATUS = "1" //-- Matriculado
MsUnlock()

cRaAnt := SubStr(JA2->JA2_RAANT,3,17)   //-- Pegar o RA da filial de Origem para poder trazer dados
cCodCliAnt := JA2->JA2_CLIENT 
cCodLjAnt  := JA2->JA2_LOJA

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga temporario do JCR								                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JCR")
dbSetOrder(2) // JCR_FILIAL+JCR_CPF
if JCR->( dbSeek(cFildes + JA2->JA2_CPF) ) 
	RecLock("JCR",.F.)
	JCR->( dbDelete() )
	MsUnlock()
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava dados na JC1 (RESPOSANVEIS) da filial destino                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JC1")
dbSetOrder(1) //JC1_FILIAL+JC1_NUMRA+JC1_ITEM
//if JC1->( dbSeek(xFilial("JC1") + cRAPer) )
if JC1->( dbSeek(cFilAnt + cRaAnt) )

	// Alimenta aHead
	U_PegaSx3("JC1")
	aDad := {}
	While JC1->( !EOF() ) .and. JC1->(JC1_FILIAL+JC1_NUMRA) == cFilAnt + cRaAnt   //xFilial("JC1")+cRAPer
		aAdd(aDad, Array(Len(aHead)))
		for i:= 1 to Len(aHead)
			aDad[Len(aDad),i] := &(aHead[i])
		next i
		JC1->( dbSkip() )
	Enddo
	for j:= 1 to Len(aDad)
		dbSelectArea("JC1")
		RecLock("JC1",.T.)
		for i:= 1 to Len(aHead)
			if Trim(aHead[i]) == "JC1_FILIAL"
				JC1->JC1_FILIAL := xFilial("JC1")    //-- Filial Destino
			elseif Trim(aHead[i]) == "JC1_NUMRA"
				JC1->JC1_NUMRA := JA2->JA2_NUMRA
			else
				JC1->(&(Trim(aHead[i]))) := aDad[j,i]
			endif
		Next i	
		MsUnlock()
	Next j
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava dados na JC6 (DOCUMENTOS) da filial destino                       ³
//³ Update na JC6 para passar os documentos pendentes para o curso destino  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JC6")
dbSetOrder(1) //JC6_FILIAL+JC6_NUMRA+JC6_ITEM+JC6_CODCUR+JC6_DOC
if JC6->( dbSeek(cFilAnt + cRAAnt) ) 

	//-- Verificar o Maior Item para ir adicionando     
    cQuery := "Select Nvl(max(JC6_ITEM), '00') JC6_ITEM "
	cQuery += " from JC6010 JC6 "
	cQuery += " where JC6.JC6_FILIAL = '" + xFilial("JC6") + "' "
	cQuery += "       and JC6.JC6_NUMRA = '" + JA2->JA2_NUMRA + "' "
	cQuery += "       and JC6.JC6_CODCUR = '" + cCursoN + "'"
	cQuery += "       and D_E_L_E_T_ = ' ' "
	
	cQuery := ChangeQuery(cQuery)	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TMP", .F., .T.)
	
	If TMP->(!EOF()) //Verificar se tem segunda habilitação	
		cItem := TMP->JC6_ITEM
	Else
		cItem := "00"
	EndIf
	TMP->(DBCloseArea())
	While JC6->( !EOF() ) .and. JC6->(JC6_FILIAL+JC6_NUMRA) == cFilAnt + cRAAnt
	
		If JC6->JC6_STATUS == "1" //-- Apenas passar os pendentes
		
			//-- Guardar Recno do anterior
			cJC6Doc := JC6->JC6_DOC
			nRecJc6 := JC6->( Recno() )
			                 
			//-- Guardar Recno do próximo para voltar depois no loop corretamente
			JC6->( dbSkip() )
			nRecJc6Vol := JC6->( Recno() )
			
			dbSelectArea("JC6")
			dbSetOrder(2) //-- JC6_FILIAL+JC6_CODCUR+JC6_NUMRA+JC6_DOC
		    
		    //-- Verifica se já existe esse Documento para o curso destino
		    //-- Se não tiver, alterar!
		    If JC6->( !dbSeek(xFilial("JC6") + cCursoN + JA2->JA2_NUMRA + cJC6Doc ) ) 

		    	dbSelectArea("JC6")
				dbSetOrder(1)

		    	JC6->( dbGoto( nRecJc6 ) )	// Garante o reposicionamento da tabela JC6.
				//-- Posso ter documentos de outros cursos que não o de transferência, esses eu não altero                                                                      
				If JC6->JC6_CODCUR == cCurOri  
				
					RecLock("JC6",.F.)              
			
					JC6->JC6_FILIAL := xFilial("JC6")  //-- Filial Destino
					JC6->JC6_NUMRA := JA2->JA2_NUMRA
					JC6->JC6_ITEM := Soma1(cItem)
					JC6->JC6_CODCUR := cCursoN
			                               
					cItem := Soma1(cItem)
			
					MsUnlock()
					
				EndIf
		    //-- Se ja tiver, exclui no curso origem!
		    Else
		    
			    If JC6->JC6_CODCUR == cCurOri
		    
			    	dbSelectArea("JC6")
					dbSetOrder(1)
			    	JC6->( dbGoto( nRecJc6 ) )	// Garante o reposicionamento da tabela JC6.
			    
			    	RecLock("JC6", .F.)
					JC6->( dbDelete() )
					JC6->( msUnLock() )
					
				EndIf
				
		    EndIf
		    
		    dbSelectArea("JC6")
			dbSetOrder(1)

		    JC6->( dbGoto( nRecJc6Vol ) )	// Garante o reposicionamento da tabela JC6.
		
		Else
			JC6->( dbSkip() )
		EndIf	
		
	Enddo  
	
endif

Return    










/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACRepCursaºAutor  ³Leandro Duarte      º Data ³  12/12/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ analise se o aluno esta matriculado num curso  que promove º±±
±±º          ³ cursando e o aluno esta num periodo superior e ele esta    º±±
±±º          ³ reprovado ou com disciplinas em dependencia superior a     º±±
±±º          ³ a quantidade maxima de disciplinas reprovadas no curso.    º±±
±±º          ³ Para isso deve reprovar o aluno ou deixar ele matriculado  º±±
±±º          ³ em dependencia no proximo periodo onde o mesmo ultrapa-se  º±±
±±º          ³ a quantidade maxima de disciplinas reprovadas no curso.    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ mp8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
function AcRepCursa(cCurso, cPerLet, cHabilitacao, cTurma, cDisciplina, aAlunos)
Local aArea 	:= getArea()
Local JAFaArea 	:= getArea()
Local nIndA		:= 0
Local cCursoAtu	:= ""
Local cPerleAtu	:= ""
Local cHabilAtu	:= ""
Local cTurmaAtu	:= ""
Local lSoDP     := .F.  
Local aMsgs     := {}
Local lNaoCic   := JAH->( FieldPos("JAH_MANCIC") ) > 0
Local cAnoAnt	:= "" // ano do periodo letivo anterior
Local cPerAnt	:= "" // periodo letivo anterior
Local cAnoLet	:= "" // ano atual
Local cPeriod	:= "" // periodo do ano atual
Local aPeriod   := {}

For nIndA := 1 to Len(aAlunos)
 		
 		JBE->( DBSetOrder(3) )               
 		If JBE->(DBSeek(xFilial("JBE")+'1'+aAlunos[nIndA][1]+cCurso))
 	   		cCursoAtu	:= JBE->JBE_CODCUR
		cPerleAtu	:= JBE->JBE_PERLET
		cHabilAtu	:= JBE->JBE_HABILI 
		cTurmaAtu   := JBE->JBE_TURMA
		cAnoLet		:= JBE->JBE_ANOLET
		cPeriod		:= JBE->JBE_PERIOD
	EndIf
	
	JAH->( dbsetorder(1) )
	JAH->( dbseek( xFilial("JAH")+  cCursoAtu ) )

	If lNaoCic .and. JAH->JAH_MANCIC == "1"                             
		//Se for curso nao ciclico lozaliza o periodo do ano anterior
		aPeriod := AC682PerAnt( cCursoAtu, cAnoLet, cPeriod )
		cAnoAnt := aPeriod[1]
		cPerAnt := aPeriod[2]
			
		JAR->( dbSetOrder(2) ) //JAR_FILIAL, JAR_ANOLET, JAR_PERIOD, JAR_CODCUR, R_E_C_N_O_, D_E_L_E_T_
		JAR->( dbSeek(xFilial("JAR")+cAnoAnt+cPerAnt+cCursoAtu ) ) 
	
	Else
		cPerAnt := StrZero(Val(cPerLeAtu)-1,2)	
       	// Posiciona a JAR no periodo letivo anterior
		JAR->( dbSetOrder(1) )
		if JAR->( !dbSeek(xFilial("JAR")+cCursoAtu+cPerAnt+cHabilAtu ) ) 
			JAR->( dbSeek(xFilial("JAR")+cCursoAtu+cPerAnt ) )
        	EndIf                     
	EndIf	
        
        //ACBloq para verificar se o aluno possui dependencia nos periodos anteriores.
  	lSoDP := AcBloq( aAlunos[nIndA][1], cCursoAtu,cPerAnt, cHabilitacao, JAR->JAR_DPMAX)
  		
  		If !Empty(cCursoAtu) .and. !Empty(cPerleAtu).and. !Empty(cTurmaAtu)
	   If lSoDP .and. cCurso+cPerlet+cHabilitacao+cTurma <> cCursoAtu+cPerleAtu+cHabilAtu+cTurmaAtu 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³colocar o aluno em dependencia no periodo letivo em que esteja cursando³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			// verificando se ja existem apontamento de notas para o aluno no periodo ativo
	    	If ACTemMov( aAlunos[nIndA][1], cCursoAtu, cPerleAtu, cHabilAtu, cTurmaAtu )
		     	AADD( aMsgs, { aAlunos[nIndA][1]} )   
		     	
		     	JBE->(DbSetOrder(3))
			  	If JBE->(DBSEEK(xFilial("JBE")+'1'+aAlunos[nIndA][1]+cCursoAtu+cPerleAtu+cHabilAtu+cTurmaAtu))
				 RECLOCK("JBE",.F.)
				 JBE->JBE_MENSAG := STR0206 //1=Regular 
				 MSUNLOCK()
		     	EndIf
		     		     	
		 	else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Alterando os dados do aluno para matricular em Dependencia           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				JC7->(DbSetOrder(1)) 
				JC7->( dbSeek( xFilial("JC7")+aAlunos[nIndA][1]+cCursoAtu+cPerleAtu+cHabilAtu+cTurmaAtu) )
				While JC7->(!Eof()) .And. (JC7->(JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA) == xFilial("JC7")+aAlunos[nIndA][1]+cCursoAtu+cPerleAtu+cHabilAtu+cTurmaAtu)					
					If JC7->JC7_SITDIS == "010"
						RECLOCK("JC7",.F.)           
						JC7->JC7_SITUAC := 'A'  	//A Cursar
						MSUNLOCK()
					EndIf 
				JC7->(Dbskip())
				End
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Matricular o aluno em Dependencia³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				JBE->(DbSetOrder(3))
			 	if	JBE->(DBSEEK(xFilial("JBE")+'1'+aAlunos[nIndA][1]+cCursoAtu+cPerleAtu+cHabilAtu+cTurmaAtu))
					RECLOCK("JBE",.F.)
					JBE->JBE_TIPO   := '2'//2=Somente Dependencia
					JBE->JBE_MENSAG := STR0204 //O aluno não esta matriculado nas Disciplinas de Dependência, entre na Movimentação para matriculá-lo.
					MSUNLOCK()
				Endif
		    Endif
	   Else
	   
	   //Caso nao esteja bloqueado por dependencia atualiza a JBE e JC7     
		   JBE->(DbSetOrder(3))
		   if JBE->(DBSEEK(xFilial("JBE")+'1'+aAlunos[nIndA][1]+cCursoAtu+cPerleAtu+cHabilAtu+cTurmaAtu))
		   		JAR->(DbSetOrder(1))
		   		JAR->( dbSeek(xFilial("JAR")+JBE->(JBE_CODCUR+JBE_PERLET+JBE_HABILI ) )) 
				if JBE->( JBE_ANOLET+JBE_PERIOD <= JAR->JAR_ANOLET+JAR->JAR_PERIOD )
					RECLOCK("JBE",.F.)
					JBE->JBE_TIPO   := '1'//1=Normal
					JBE->JBE_MENSAG := " "
					MSUNLOCK()
				Endif
		   Endif   
		   JC7->(DbSetOrder(1)) 
		   JC7->( dbSeek( xFilial("JC7")+aAlunos[nIndA][1]+cCursoAtu+cPerleAtu+cHabilAtu+cTurmaAtu) )
		   While JC7->(!Eof()) .And. (JC7->(JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA) == xFilial("JC7")+aAlunos[nIndA][1]+cCursoAtu+cPerleAtu+cHabilAtu+cTurmaAtu)					
				If JC7->JC7_SITDIS == "010" .and.  JC7->JC7_SITUAC == 'A'
					RECLOCK("JC7",.F.)           
					JC7->JC7_SITUAC := '1'  	//Cursando
				    MSUNLOCK()
				EndIf 
			 JC7->(Dbskip())
		   End      
		Endif
	Endif
next nIndA   
       

If Len(aMsgs) > 0
//Existem notas ou Faltas apontadas para o aluno, impossibilitando a matricula em Dependencia nesse periodo. //Ao promovelo o aluno Ficara Reprovado ou matriculado em Dependência"
	if Aviso( STR0095,STR0201+chr(13)+chr(10)+STR0202, {STR0203, STR0205}, 2 ) == 2 //Processo Finalizado
		GeraRel( aMsgs )
	EndIf
endif
				 
Restarea(aArea)
Restarea(JAFaArea)
return        

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GeraRel   ºAutor  ³Rafael Rodrigues    º Data ³ 26/Jul/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ACAXFUN                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

*/
Function GeraRel( aMsgs, cLogFile )
Local cLinha     := ""
Local aInfoExc  := {}
Local aLogs     := Array( 1 )
Local nModOld   := nModulo
Local i
Local aLogTitle := { STR0207 + Chr(13) + Chr(10) + Chr(13) + Chr(10) } 

Default cLogFile := "ACAXFUN"

aLogTitle[1] += PadR( STR0056	, 15 )
aLogTitle[1] += PadR( STR0007	, 25 )

nModulo := 51
aMsgs := aSort( aMsgs,,,{|x,y| x[1] < y[1] } )

For i := 1 To Len(aMsgs)
	cLinha	:= PadR( Alltrim( aMsgs[i,1] )+" "+Alltrim( Posicione("JA2",1,xFilial("JA2")+aMsgs[i,1],"JA2_NOME") ), 75 )
	aAdd( aInfoExc, cLinha )
Next i

aLogs[1]  := aClone( aInfoExc )
cLogFile  := fMakeLog( aLogs,  aLogTitle, , , Upper(alltrim(cLogFile)), STR0208 , "G", "L", , .F.)   //Relação Alunos
nModulo := nModOld

Return                                                     


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACCancCompºAutor  ³ Karen Honda        º Data ³ 11/07/07    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Atualiza o status do componente do aluno JI6_SITUAC que não ±±
±±º          ³ sera mais cursado quando houver transferencia de aluno	  º±±   
±±ºParametros ³ <cNumRa>: Numero do RA                                     ±±
±±º           ³ <cCodCur> : Código curso vigente                          º±±
±±º           ³ <cSituac> : Codigo da situação                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
         
Function ACCancComp(cNumRA, cCodCur, cSituac)                     
Local aAreaJI3 := JI3->( GetArea() )

JC7->( dbSetOrder(1) ) //ORDEM: JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP+JC7_CODLOC+JC7_CODPRE+JC7_ANDAR+JC7_CODSAL+JC7_DIASEM+JC7_HORA1+JC7_SEQ
JI6->( DbSetORder(1) ) //JI6_FILIAL+JI6_NUMRA+JI6_CODCUR+JI6_COMP
       
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Varre a tabela JI3 buscando todos os componentes do curso³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JI3")
JI3->( dbSetOrder(1) ) //ORDEM: JI3_FILIAL+JI3_CODCUR+JI3_PERLET+JI3_HABILI+JI3_COMP
JI3->( dbSeek(xFilial("JI3") + cCodCur ))
					
While !JI3->(Eof()) .And. JI3->JI3_FILIAL+JI3->JI3_CODCUR  == xFilial("JI3")+cCodCur 

	// VERIFICA SE EXISTE JC7 DO ALUNO NESTE CURSO E PERIODO LETIVO
	IF JC7->( !DbSeek( xFilial("JC7") + cNumRA + JI3->JI3_CODCUR + JI3->JI3_PERLET + JI3->JI3_HABILI ) )
        //SE NAO EXISTIR JC7, CANCELAR O COMPONENTE DO ALUNO NA JI6
		If JI6->( DBSeek( xFilial("JI6") + cNumRA +  cCodCur + JI3->JI3_COMP ) )			
			Reclock("JI6", .F.)
			JI6->JI6_SITUAC = cSituac
			JI6->(MSUnlock())
		EndIf     
	Else      
		If JI6->( DBSeek( xFilial("JI6") + cNumRA +  cCodCur + JI3->JI3_COMP ) )	.and. JI6->JI6_SITUAC = "1"
			Reclock("JI6", .F.)
			JI6->JI6_SITUAC = cSituac
			JI6->(MSUnlock())
		EndIf     
	ENDIF	
	JI3->(DBSkip())
EndDo   
JI3->( RestArea( aAreaJI3 ) )
Return 
        
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ADesperAntºAutor  ³Denis D. Almeida    º Data ³  01/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Desativa os períodos anteriores relacionados ao Aluno duran-º±±
±±º          ³te a Baixa dos títulos                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ADesperAnt(cNumra,cCodcur,cPerlet,cHabilitac,cTurma,cSeq)

local cQuery    := ""
local cAlias1   := GetNextAlias()  
local cQuery2   := ""
local cAlias2   := GetNextAlias()
local aAtivos   := {}  
local lSoDP     := .f.
local i 	    := 0
local cUltperlet:= ""   
local lFormado  := .f.             
local ljbeSeq 	:= JBE->(FieldPos("JBE_SEQ") > 0)

Default cSeq    := ""

ProcRegua(7)
//Pegando todos os Cursos Ativos para o aluno
jbe->( dbsetorder(3) )
if jbe->( dbseek( xfilial("JBE")+"1"+cNumRA ) )
	while jbe->( !eof() .and. jbe_filial+jbe_ativo+jbe_numra == xfilial("JBE")+"1"+cNumRA )
		aAdd( aAtivos, { jbe->jbe_numra,jbe->jbe_codcur,jbe->jbe_perlet,jbe->jbe_habili,jbe->jbe_turma  } )
		jbe->( dbskip() ) 
	end	
endif
//Verificando para os Cursos Ativos a pendencia de Disciplinas com Status Bloqueado para posterior aceitação de 
//Requerimento de Retorno de Aluno
jar->( dbsetorder(1) ) 
jbe->( dbsetorder(1) )
for i := 1 to len(aAtivos)  
	Incproc(STR0210)
	if jbe->( dbseek( xfilial("JBE")+aAtivos[i,1]+aAtivos[i,2] ) )
		while jbe->( !eof() .and. jbe_filial+jbe_numra+jbe_codcur == xfilial("JBE")+aAtivos[i,1]+aAtivos[i,2] )
			// Posiciona a JAR no periodo letivo anterior
			if JAR->( !dbSeek(xFilial("JAR")+jbe->jbe_codcur+jbe->jbe_perlet+jbe->jbe_habili ) )
				JAR->( dbSeek(xFilial("JAR")+jbe->jbe_codcur+jbe->jbe_perlet ))
        	EndIf                     
        
			If	AcBloq( jbe->jbe_numra, jbe->jbe_codcur, StrZero(Val(jbe->jbe_perlet)-1,2), jbe->jbe_habili, jar->jar_dpmax)
				lSoDP := .t.
			endif
			
			jbe->( dbskip() ) 
		end
	endif 
next i

jbe->( dbsetorder(1) )
//Pegando o ultimo Semestre relacionado ao Curso Vigente
cQuery2 := " select   max(jar.jar_perlet) jar_perlet "
cQuery2 += "     from "+retsqlname("JAR")+" jar "
cQuery2 += "    where jar.jar_filial = '"+xfilial("JAR")+"' "
cQuery2 += "      and jar.d_e_l_e_t_ = ' ' "
cQuery2 += "      and jar.jar_codcur = '"+cCodcur+"' "
cQuery2 := ChangeQuery(cQuery2)
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery2), cAlias2, .f., .f. )   

//Pegando semestre anterior Ativo para posterior desativação e reativação do Atual
cQuery := " select jbe.* "
cQuery += "   from "+retsqlname("JBE")+" jbe ,  "
cQuery += "        "+retsqlname("JAH")+" jah ,  "
cQuery += "        "+retsqlname("JAF")+" jaf  "
cQuery += "  where jbe_filial = '"+xfilial("JBE")+"'  "
cQuery += "    and jah_filial = '"+xfilial("JAH")+"'  "
cQuery += "    and jaf_filial = '"+xfilial("JAF")+"'  "
cQuery += "    and jbe_codcur between '"+cCodcur+"' and '"+cCodcur+"'  "
cQuery += "    and jbe_numra  between '"+cNumra+"' and '"+cNumra+"'  "
cQuery += "    and jbe_ativo  = '1'  "
cQuery += "    and jbe_situac = '2'  "
cQuery += "    and jbe_codcur = jah_codigo  "
cQuery += "    and jah_curso  = jaf_cod  "
cQuery += "    and jah_versao = jaf_versao "
cQuery += "    and jbe_numra  = '"+cNumra+"'  "
cQuery += "    and jbe.d_e_l_e_t_ = ' '  "
cQuery += "    and jah.d_e_l_e_t_ = ' '  "
cQuery += "    and jaf.d_e_l_e_t_ = ' '  "
cQuery += " order by "
cQuery += " 	jbe_numra, "
cQuery += " 	jbe_ativo "
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias1, .f., .f. )

(cAlias2)->( dbgotop() )
cUltperlet := (cAlias2)->jar_perlet
//Verificando se é o ultimo semestre cursado e se o Aluno encontra-se formado
if cPerlet == cUltperlet  
	if jbe->( dbseek( xfilial("JBE")+cNumra+cCodcur+cUltperlet+cHabilitac+cTurma ) )
		lFormado := iif(jbe->jbe_ativo $ "5",.t.,.f.) //Aluno Formado
	endif
endif
//Alunos não Fomardos
if !lFormado	
	(cAlias1)->( dbgotop() )
	while (cAlias1)->( !eof() )
		Incproc(STR0211)
		//Informações relativas ao Semestre anterior do Aluno desativando o Semestre Anterior do Aluno
		if cPerlet != (cAlias1)->jbe_perlet
			if jbe->( dbseek( xfilial("JBE")+(cAlias1)->jbe_numra+(cAlias1)->jbe_codcur+(cAlias1)->jbe_perlet+(cAlias1)->jbe_habili+(cAlias1)->jbe_turma+iif(ljbeSeq,(cAlias1)->jbe_seq,"") ) )
				reclock("jbe", .f.) 
				jbe->jbe_ativo := "2" //Nao Ativo
				jbe->jbe_situac:= "2" //Matricula
				jbe->( msunlock() )
				
				If TCCanOpen(RetSqlName("JJ2"))
					JJ2->( dbSetOrder( 1 ) )
		   			If JJ2->( dbSeek( xFilial( "JJ2" ) + JBE->JBE_NUMRA + JBE->JBE_CODCUR ) )
		   				While xFilial( "JJ2" )+ JBE->JBE_NUMRA + JBE->JBE_CODCUR  == AllTrim( JJ2->JJ2_FILIAL + JJ2->JJ2_NUMRA + JJ2->JJ2_CURSO ) .and. !JJ2->(Eof())
							RecLock( "JJ2", .F. )	
							JJ2->JJ2_ATIVO  := "2"	
			   				JJ2->( MsUnlock() )
			   			   
			   				JJ2->(dbSkip())
			   			End 
			   			
		   				cQuery1 := " UPDATE "
				   		cQuery1 += " " + RetSQLName("SE1") + " "
				   		cQuery1 += " SET E1_NUMPRO = '' "
						cQuery1 += " where E1_FILIAL = '"+xFilial("SE1")+"' "
						cQuery1 += " and E1_NUMRA = '"+ JBE->JBE_NUMRA +"' "
					   	cQuery1 += "  and Substring(E1_NRDOC,1,"+Str(Tamsx3("JAH_CODIGO")[1])+") = '"+ JBE->JBE_CODCUR +"' " 
					  	cQuery1 += " and D_E_L_E_T_ = ' '         "  
					   	
						TcSqlExec( cQuery1 )
	   			
				    Endif
				Endif
				ACDifer(JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, .T., .F.)
		
			endif
		endif
		(cAlias1)->( dbskip() )
	end
	If !lSoDP
	//Ativando o Aluno no semestre atual
		if jbe->( dbseek( xfilial("JBE")+cNumra+cCodcur+cPerlet+cHabilitac+cTurma+iif(ljbeSeq,cSeq,"") ) )
			Incproc(STR0212)
			if jbe->jbe_ativo != "1"
				reclock("jbe", .f.)
				jbe->jbe_ativo := "1" //Ativo
				jbe->jbe_situac:= "2" //Matricula
				jbe->( msunlock() )
			endif		 
		endif
	Else
		//Ativando o Aluno no semestre atual
		if jbe->( dbseek( xfilial("JBE")+cNumra+cCodcur+cPerlet+cHabilitac+cTurma+iif(ljbeSeq,cSeq,"") ) )
			Incproc(STR0212)
			if jbe->jbe_ativo != "1"
				reclock("jbe", .f.)
				jbe->jbe_ativo := "1" //Ativo
				jbe->jbe_situac:= "2" //Matricula
				jbe->jbe_tipo  := "2" //Somente Dependencia
				jbe->( msunlock() )
			endif		 
		endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Alterando os dados do aluno para matricular em Dependencia           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JC7->(DbSetOrder(1)) 
		JC7->( dbSeek( xFilial("JC7")+cNumra+cCodcur+cPerlet+cHabilitac+cTurma) )
		While JC7->(!Eof()) .And. (JC7->(JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA) == xFilial("JC7")+cNumra+cCodcur+cPerlet+cHabilitac+cTurma)					
			If JC7->JC7_SITDIS == "010"
				RECLOCK("JC7",.F.)           
				JC7->JC7_SITUAC := 'A'  	//A Cursar
				JC7->( MsUnLock() )
			EndIf 
			JC7->(Dbskip())
		End
					
	EndIf
	                                                            
	//Efetuando o Recálculo de Vagas
	ACM010Rec( cCodcur, cPerlet, cTurma, cHabilitac )
endif		
(cAlias1)->( dbclosearea() )
(cAlias2)->( dbclosearea() )
dbselectarea("jbe")	

return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VldCliLj  ºAutor  ³Cesar A. Bianchi    º Data ³  11/08/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida o cliente e a loja a partir do RA                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ X3_VALID do campo RA na rotina de Faturas                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


Function VldCliLj(oCli,OLj,cRa,cCli,cLoja)
Local lRet := .F.
  
dbSelectArea('JA2')
JA2->(dbSetOrder(1)) 

if JA2->(dbSeek(xFilial('JA2')+alltrim(cRa)))

	cCli := alltrim(JA2->JA2_CLIENT)
	dbSelectArea('SA1')
	SA1->(dbSetOrder(1))
	if SA1->(dbSeek(xFilial('SA1')+cCli))
		cLoja := alltrim(SA1->A1_LOJA)             
		oCli:cVariable := "cCli"
		oCli:bSetGet := {|u| If(PCount()>0,cCli:=u,cCli) }
		oCli:Refresh()
		
		oLj:cVariable := "cLoja"
		oLj:bSetGet := {|u| If(PCount()>0,cLoja:=u,cLoja)}
		oLj:Refresh()    	
  	endif		
endif   

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VLDRA     ºAutor  ³Cesar A. Bianchi    º Data ³  10/25/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida o RA do aluno e retorna o cod CLiente               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


Function VldRa(oCli,cRa,cCli)
Local lRet := .T.

dbSelectArea('JA2')
JA2->(dbSetOrder(1))
if JA2->(dbSeek(xFilial('JA2')+cRA))
	cCli := alltrim(JA2->JA2_CLIENT) 
endif
                                   
oCli:cVariable := "cCli"
oCli:bSetGet := {|u| If(PCount()>0,cCli:=u,cCli) }
oCli:Refresh()

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VLDLj     ºAutor  ³Cesar A. Bianchi    º Data ³  10/25/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida o cod Cliente e retorna o cod loja                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function VldLj(oLj,cRA,cLoja)
Local cCli 
Local lRet := .T.
  
dbSelectArea('JA2')
JA2->(dbSetOrder(1))
cCli := alltrim(JA2->JA2_CLIENT)

dbSelectArea('SA1')
SA1->(dbSetOrder(1))
if SA1->(dbSeek(xFilial('SA1')+cCli))
	cLoja := alltrim(SA1->A1_LOJA)
endif
		                                   
oLj:cVariable := "cLoja"
oLj:bSetGet := {|u| If(PCount()>0,cLoja:=u,cLoja)}
oLj:Refresh()    

Return(lRet) 

                                                                                                 
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACTemTur  ºAutor  ³Karen Honda         º Data ³  11/22/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se existe a turma x sala(JBO), a grade horaria(JBK)º±±
±±º          ³e vaga disponivel ao informar a turma nos requerimentos e   º±±
±±º          ³na analise de grade                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametro | 1-Curso Vigente                                            º±±
±±º          | 2-Periodo letivo                                           º±±
±±º          | 3-Habilitacao                                              º±±
±±º          | 4-Turma                                                    º±±
±±º          | 5-Numero do requerimento                                   º±±
±±º          | 6-Filial de destino                                        º±±
±±º          | 7-Valida Vaga e Sala                                       º±±
±±º          | 8-Valida Grade de aulas                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GE                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/         
Function ACTemTur(cCodCur, cPerlet, cHabili,cTurma,cNumReq, cFilDes, lVaga, lGrade)
Local lRet := .T.
Local cFilJBK := Iif(!Empty(cFildes), cFildes, xFilial("JBK") )
Local lVldTur := GetNewPar("MV_ACVLDTU",.F.) // .T. valida se a turma possui salas, vagas e grade horaria  
                                      
Default lVaga  := .F.
Default lGrade := .F.                                       

If lVldTur
	lVaga  := .T.	
	lGrade := .T.                                       	
EndIf               
    
If lVaga                                                    
	//Verifica se existe vaga e turma x sala (JBO)
	lRet := ACTemVaga( cCodCur, cPerLet, cHabili, cTurma, cNumReq, cFilDes )
EndIf

If lGrade
	If lRet
		//Verifica se existe grade de aulas
		JBK->(DbSetOrder(1)) //JBK_FILIAL, JBK_CODCUR, JBK_PERLET, JBK_HABILI, JBK_TURMA, R_E_C_N_O_, D_E_L_E_T_
		If JBK->( !DBSeek( cFilJBK + cCodCur + cPerlet + cHabili + cTurma ) )
			lRet := .F.
			Aviso(STR0093,STR0213,{"OK"}) // "Não existe grade de aulas cadastrada para esta turma!"
		
		Elseif !ExistBlock("AC670JBK") .or. ExecBlock("AC670JBK", .F., .F., )
			If JBK->JBK_ATIVO == '2' // Grade nao ativa
				lRet := .F.
				Aviso(STR0093,STR0171,{"OK"})
			EndIf	
		EndIf

	EndIf
    
EndIf    

Return lRet   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AcSxbCepGrºAutor  ³Denis D Almeida     º Data ³  26/03/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Consulta SXB para ususários que compraram a Base dos        º±±
±±º          ³correios onde existe o mesmo CEP para Logradouros diferentesº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AcSxbCepGr()

local oConfirma
local oGrp12
local oList13
local oSay14
local cFiltrCep    := Space(15)
local lNota
local oTOk
local oCancela
local nCont        := 0
local nRecno       := 0

private aCols      := {}
private aHeader    := {}
private nUsado     := 0
private oDlg
private oFiltrCep
private aColsTmp1  := {} 
private lFirstLoad := .f. 
private oGetFiltro 
private cGetFiltro := Space(150)
private oChk
private oGet 
private cGetFilAnt := "" 
private nRecIncic  := 0 
private nRecnoFim  := 0    
private lMSSQL	   := "MSSQL"$Upper(TCGetDB())							//Variaveis para tratamento de Banco de dados
private lMySQL	   := "MYSQL"$Upper(TCGetDB())							//Variaveis para tratamento de Banco de dados 
private lOracle	   := "ORACLE"$Upper(TCGetDB())
private cValTop    := " "
private cLimit     := " "
private cTopWhere  := " " 

jc2->( dbsetorder(1) )
oDlg := MSDIALOG():Create()
oDlg:cName := "oDlg"
oDlg:cCaption := "Consulta Padrão - CEP"
oDlg:nLeft := 0
oDlg:nTop := 0
oDlg:nWidth := 555
oDlg:nHeight := 448
oDlg:lShowHint := .F.
oDlg:lCentered := .t.

oFiltrCep := TCOMBOBOX():Create(oDlg)
oFiltrCep:cName := "oFiltrCep"
oFiltrCep:nLeft := 11
oFiltrCep:nTop := 6
oFiltrCep:nWidth := 460
oFiltrCep:nHeight := 21
oFiltrCep:lShowHint := .F.
oFiltrCep:lReadOnly := .F.
oFiltrCep:Align := 0
oFiltrCep:cVariable := "cFiltrCep"
oFiltrCep:bSetGet := {|u| If(PCount()>0, cFiltrCep:=u, cFiltrCep) }
oFiltrCep:lVisibleControl := .T.
oFiltrCep:aItems := { "Cep","Logradouro"}
oFiltrCep:nAt := 1
oFiltrCep:bChange := {|| AcColsPos() }

oConfirma := TBUTTON():Create(oDlg)
oConfirma:cName := "oConfirma"
oConfirma:cCaption := "Pesquisar"
oConfirma:nLeft := 476
oConfirma:nTop := 4
oConfirma:nWidth := 70
oConfirma:nHeight := 22
oConfirma:lShowHint := .F.
oConfirma:lReadOnly := .F.
oConfirma:Align := 0
oConfirma:lVisibleControl := .T.
oConfirma:bAction := {|| .t.,AcSxbCons(cGetFiltro) } 

oGetFiltro := TGET():Create(oDlg)
oGetFiltro:cName := "oGetFiltro"
oGetFiltro:nLeft := 11
oGetFiltro:nTop := 29
oGetFiltro:nWidth := 460
oGetFiltro:nHeight := 21
oGetFiltro:lShowHint := .F.
oGetFiltro:lReadOnly := .F.
oGetFiltro:Align := 0
oGetFiltro:lVisibleControl := .T.
oGetFiltro:lPassword := .F.
oGetFiltro:lHasButton := .F.
oGetFiltro:cVariable := "cGetFiltro"
oGetFiltro:bSetGet := {|u| If(PCount()>0,cGetFiltro:=u,cGetFiltro) }
oGetFiltro:Picture := "@R 99999-999"
oGetFiltro:bWhen := {|| .t.,AcSxbCons(cGetFiltro) }

oChk := TCHECKBOX():Create(oDlg)
oChk:cName := "oChk"
oChk:cCaption := "Posicionar no Browse na abertura"
oChk:nLeft := 11
oChk:nTop := 51
oChk:nWidth := 210
oChk:nHeight := 17
oChk:lShowHint := .F.
oChk:lReadOnly := .F.
oChk:Align := 0
oChk:lVisibleControl := .T.
oChk:cVariable := "lNota"
oChk:bSetGet := {|u| If(PCount()>0,lNota:=u,lNota) }
oChk:bChange := {|| .t. }

oTOk := TBUTTON():Create(oDlg)
oTOk:cName := "oTOk"
oTOk:cCaption := "OK"
oTOk:nLeft := 2
oTOk:nTop := 400
oTOk:nWidth := 65
oTOk:nHeight := 22
oTOk:lShowHint := .F.
oTOk:lReadOnly := .F.
oTOk:Align := 0
oTOk:lVisibleControl := .T.
oTOk:bAction := {|| .T.,AcGetScrol(.T.),jc2->( dbgoto(nRecnoFim) ),oDlg:End() }

oCancela := TBUTTON():Create(oDlg)
oCancela:cName := "oCancela"
oCancela:cCaption := "Cancelar"
oCancela:nLeft := oTOk:nLeft+oTOk:nWidth+2
oCancela:nTop := 400
oCancela:nWidth := 65
oCancela:nHeight := 22
oCancela:lShowHint := .F.
oCancela:lReadOnly := .F.
oCancela:Align := 0
oCancela:lVisibleControl := .T.
oCancela:bAction := {|| oDlg:End() }

oGrp12 := TGROUP():Create(oDlg)
oGrp12:cName := "oGrp12"
oGrp12:nLeft := 1
oGrp12:nTop := 353
oGrp12:nWidth := 530
oGrp12:nHeight := 41
oGrp12:lShowHint := .F.
oGrp12:lReadOnly := .F.
oGrp12:Align := 0
oGrp12:lVisibleControl := .T.

SX3->( dbSetOrder(1) )
SX3->( dbSeek("JC2") )

do while SX3->( !eof() .and. X3_ARQUIVO == "JC2" )
	if SX3->( X3Uso(X3_USADO) ) .and. cNivel >= SX3->X3_NIVEL .and. alltrim(SX3->X3_CAMPO) $ "JC2_CEP/JC2_LOGRAD"
        nUsado++
        Aadd(aHeader, {	Trim( SX3->( X3Titulo() ) ),;
	                  	SX3->X3_CAMPO,;
						SX3->X3_PICTURE,;
						SX3->X3_TAMANHO,;
						SX3->X3_DECIMAL,;
						SX3->X3_VALID,;
						SX3->X3_USADO,;
						SX3->X3_TIPO,;
						SX3->X3_ARQUIVO,;
						SX3->X3_CONTEXT })
	endif
	SX3->( dbSkip()	)
enddo

if lMSSQL
	cValTop   := " top 3000 "
	cLimit    := " "
	cTopWhere := " " 
elseif lMySQL
	cValTop   := " "
	cLimit    := " LIMIT 0,3000 "
	cTopWhere := " " 
elseif lOracle
	cValTop   := " "
	cLimit    := " "
	cTopWhere := " and RowNum < 3000 "
else //DB2
	cValTop   := " "
	cLimit    := " "
	cTopWhere := " Fetch First 3000 Row Only "	 	
endif

cQuery := " select "+cValTop+" "  
cQuery += " 	  JC2_CEP, "
cQuery += " 	  JC2_LOGRAD,R_E_C_N_O_ "
cQuery += "  from "+retsqlname("JC2")+" "+cLimit+" "
cQuery += " WHERE JC2_FILIAL='"+xFilial("JC2")+"' "
cQuery += "   AND D_E_L_E_T_=' ' "                     
if lOracle
	cQuery += " "+cTopWhere+" "
endif
cQuery += " group by "
cQuery += " 	  JC2_CEP, "
cQuery += " 	  JC2_LOGRAD,R_E_C_N_O_ "
cQuery += " order by "
cQuery += " 	  R_E_C_N_O_,JC2_CEP,JC2_LOGRAD "+iif(!lOracle,cTopWhere," ")+" "   
cQuery := ChangeQuery(cQuery)
if Select("TRBJC2") > 0
	TRBJC2->( dbCloseArea() )
	DbSelectArea("JC2")
endif
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TRBJC2", .F., .F. )

TRBJC2->( dbgotop() )
while TRBJC2->( !eof() )
	Aadd( aCols, Array( nUsado + 1 ) )
	Aadd( aColsTmp1, Array( nUsado + 2 ) )
	For nCont := 1 To nUsado 
		if Alltrim(aHeader[nCont][2]) == "JC2_CEP"
			aCols[Len(aCols)][nCont] := TRBJC2->jc2_cep
			aColsTmp1[Len(aColsTmp1)][nCont] := TRBJC2->jc2_cep
		elseif Alltrim(aHeader[nCont][2]) == "JC2_LOGRAD"
			aCols[Len(aCols)][nCont] := TRBJC2->jc2_lograd
			aColsTmp1[Len(aColsTmp1)][nCont] := TRBJC2->jc2_lograd 		     
		endif                                  
		if nCont == nUsado .and. nRecno != TRBJC2->r_e_c_n_o_ 
			aColsTmp1[Len(aColsTmp1)][nCont+1] := TRBJC2->r_e_c_n_o_ 
			nRecno := TRBJC2->r_e_c_n_o_		
		endif
	Next nCont	
	aCols[Len(aCols),nUsado+1] := .F.
	aColsTmp1[Len(aColsTmp1),nUsado+2] := .F.		
	TRBJC2->( dbskip() )
end
lFirstLoad := .t.
if len(aCols) > 0
	nRecIncic  := aColsTmp1[1,3] //Recno incial conforme parêmtros
endif                              
oGet:= MsNewGetDados():New(40,1,180,273,Nil,"Allwaystrue","Allwaystrue",,,,120,,,,oDlg,aHeader,aCols)
oGet:oBrowse:bChange := {|| AcGetScrol() }
oGet:oBrowse:bldBlClick := {|| .T.,AcGetScrol(.T.),jc2->( dbgoto(nRecnoFim) ),oDlg:End() }

oSay14 := TSAY():Create(oDlg)
oSay14:cName := "oSay14"
oSay14:cCaption := "SEM FILTRO"
oSay14:nLeft := 6
oSay14:nTop := 360
oSay14:nWidth := 65
oSay14:nHeight := 17
oSay14:lShowHint := .F.
oSay14:lReadOnly := .F.
oSay14:Align := 0
oSay14:lVisibleControl := .T.
oSay14:lWordWrap := .F.
oSay14:lTransparent := .F.

oDlg:Activate()

return .t.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AcColsPos ºAutor  ³Denis D. Almeida    º Data ³  01/04/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica posição relativa ao filtro das colunas conforme    º±±
±±º          ³alterações no combo de filtros                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß  
*/
Function AcColsPos() 

local lRet    	 := .t.
local aHeaderTmp := {}
local nPosAtu    := 0
local aColsTmp   := {}
local nItem      := 0 
local i,nCont 	 := 0
local nPosCol    := 0

nItem := oFiltrCep:nAt
nPosAtu := 1

if nItem == 1
	cGetFiltro := Space(9)
	oGetFiltro:cVariable := "cGetFiltro"
	oGetFiltro:bSetGet := {|u| If(PCount()>0,cGetFiltro:=u,cGetFiltro) }
	oGetFiltro:Picture := "@R 99999-999"
	oGet:oBrowse:SetFocus()
	oGetFiltro:SetFocus()
	oGetFiltro:Refresh()
else 
	cGetFiltro := Space(150)                                   
	oGetFiltro:cVariable := "cGetFiltro"
	oGetFiltro:bSetGet := {|u| If(PCount()>0,cGetFiltro:=u,cGetFiltro) }
	oGetFiltro:Picture := "@!"
	oGet:oBrowse:SetFocus()
	oGetFiltro:SetFocus()
	oGetFiltro:Refresh()	
endif

aHeaderAnt := aClone(aHeader)

if nPosAtu > 0                                              
	aadd( aHeaderTmp, aHeader[nPosAtu] ) //Posição para posterior restruturação do Array	
endif
aDel(aHeader, nPosAtu)
aSize(aHeader,len(aHeader)-1) 

if len(aHeaderTmp) > 0
	Aadd( aHeader, aHeaderTmp[nPosAtu] )	
endif

aColsTmp := aClone(aCols)
aCols    := {}

For i := 1 to len(aColsTmp)
	Aadd( aCols, Array( nUsado + 1 ) )
	For nCont := 1 To nUsado
		nPosCol := GDFieldPos(Alltrim(aHeaderAnt[nCont][2]))
		aCols[Len(aCols)][nCont] := aColsTmp[i,nPosCol]		
	Next nCont
	aCols[Len(aCols),nUsado+1] := .F.
Next i

oGet := Nil
oGet:= MsNewGetDados():New(40,1,180,273,Nil,"Allwaystrue","Allwaystrue",,,,120,,,,oDlg,aHeader,aCols)
oGet:oBrowse:bChange := {|| AcGetScrol() }
oGet:oBrowse:bldBlClick := {|| .T.,AcGetScrol(.t.),jc2->( dbgoto(nRecnoFim) ),oDlg:End() }
oGet:oBrowse:Refresh()

if nItem == 2 
	lRet := .f.
endif

return      


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AcGetScrolºAutor  ³Denis D. Almeida    º Data ³  04/04/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Montagem dinamica de paginação da GetDados                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AcGetScrol(lDblClick)

local cCep 	  	:= oGet:aCols[oGet:nAt, aScan( oGet:aHeader, {|x| Upper(Alltrim(x[2])) == "JC2_CEP" })]
local cLograd 	:= alltrim(oGet:aCols[oGet:nAt, aScan( oGet:aHeader, {|x| Upper(Alltrim(x[2])) == "JC2_LOGRAD" })])
local nPosRec 	:= 0
local lRet    	:= .t.
local nPrmRec 	:= nRecIncic
local nUltRec 	:= Iif ( Len(aColsTmp1) > 0, aColsTmp1[Len(aColsTmp1),3], 0 )
local lUltRecOK := .f.
local cWhere    := ""
local nCont     := 0      
local nRecno    := 0                      
Local cArqTrb	:= CriaTrab( nil, .f. )
Local nCountjc2 := 0

default lDblClick := .f.                                       
                                         
if !lFirstLoad
	if !empty(cCep) .and. !empty(cLograd)                                        		
		nPosRec := Ascan( aColsTmp1, { |x| x[1]+alltrim(x[2]) == cCep+cLograd } )		
	endif
	if nPosRec == 0
		nPosRec := Ascan( aColsTmp1, { |x| x[2]+alltrim(x[1]) == cCep+cLograd } )		
	endif
	if nPosRec > 0  
		cQuery := "Select Count(*) QUANT "
		cQuery += "  from "
		cQuery += RetSQLName("JC2") + " JC2 "
		cQuery += " where JC2_FILIAL  = '"+xFilial("JC2")+"' "
		cQuery += "   and D_E_L_E_T_ = ' ' "		
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
		TCSetField( cArqTrb, "QUANT", "N", 10, 0 )		
		nCountjc2 := ( cArqTrb )->QUANT
		( cArqTrb )->( dbCloseArea() )            
		
		if oGet:nAt >= len(aCols)//Click no ultimo item do aCols
			if nCountjc2 <> oGet:nAt			
				lUltRecOK := .t.
				cWhere    := "and R_E_C_N_O_ > "+alltrim(str(aColsTmp1[nPosRec,3]))+" "
			endif
        elseif oGet:nAt == 1
			lUltRecOK := .t.
			cWhere    := "xxx"
		endif                                 
		if !lDblClick
			if !empty(cWhere) .or. cWhere == "xxx" 
				cQuery := " select "+cValTop+" "
				cQuery += " 	  JC2_CEP, "
				cQuery += " 	  JC2_LOGRAD,R_E_C_N_O_ "
				cQuery += "  from "+retsqlname("JC2")+" "+cLimit+" "
				cQuery += " WHERE JC2_FILIAL='"+xFilial("JC2")+"' "
				cQuery += "   AND D_E_L_E_T_=' ' "			
				cQuery += iif(cWhere!="xxx",cWhere,"")
				if lOracle
					cQuery += " "+cTopWhere+" "
				endif
				cQuery += " group by "
				cQuery += " 	  JC2_CEP, "
				cQuery += " 	  JC2_LOGRAD,R_E_C_N_O_ "
				cQuery += " order by "
				cQuery += " 	  R_E_C_N_O_,JC2_CEP,JC2_LOGRAD "+iif(!lOracle,cTopWhere," ")+" "
				cQuery := ChangeQuery(cQuery)
				if Select("TRBJC2") > 0
					TRBJC2->( dbCloseArea() )
					DbSelectArea("JC2")
				endif
				dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TRBJC2", .F., .F. )
				
				if oGet:nAt > len(aColsTmp1) 
					nPosRec := nPosRec-1
				endif
				nRecnoFim := aColsTmp1[nPosRec,3]
				jc2->( dbgoto(aColsTmp1[nPosRec,3]) )//Posicionando no registro 							
				
				if TRBJC2->( !eof() )
					aCols 	  := {}
					aColsTmp1 := {}      
				endif
				
				TRBJC2->( dbgotop() )
				while TRBJC2->( !eof() )
					Aadd( aCols, Array( nUsado + 1 ) )
					Aadd( aColsTmp1, Array( nUsado + 2 ) )
					For nCont := 1 To nUsado
						if Alltrim(aHeader[nCont][2]) == "JC2_CEP"
							aCols[Len(aCols)][nCont] := TRBJC2->jc2_cep
							aColsTmp1[Len(aColsTmp1)][nCont] := TRBJC2->jc2_cep
						elseif Alltrim(aHeader[nCont][2]) == "JC2_LOGRAD"
							aCols[Len(aCols)][nCont] := TRBJC2->jc2_lograd
							aColsTmp1[Len(aColsTmp1)][nCont] := TRBJC2->jc2_lograd
						endif
						if nCont == nUsado .and. nRecno != TRBJC2->r_e_c_n_o_
							aColsTmp1[Len(aColsTmp1)][nCont+1] := TRBJC2->r_e_c_n_o_
							nRecno := TRBJC2->r_e_c_n_o_
						endif
					Next nCont
					aCols[Len(aCols),nUsado+1] := .F.
					aColsTmp1[Len(aColsTmp1),nUsado+2] := .F.
					TRBJC2->( dbskip() )
				end
				
				oGet := Nil
				oGet:= MsNewGetDados():New(40,1,180,273,Nil,"Allwaystrue","Allwaystrue",,,,120,,,,oDlg,aHeader,aCols)
				oGet:oBrowse:bChange := {|| AcGetScrol() }
				oGet:oBrowse:bldBlClick := {|| .T.,AcGetScrol(.t.),jc2->( dbgoto(nRecnoFim) ),oDlg:End() }
				oGet:oBrowse:Refresh()
			else 
				if lDblClick
			    	nRecnoFim := aColsTmp1[nPosRec,3]
					jc2->( dbgoto(aColsTmp1[nPosRec,3]) )//Posicionando no registro 
				endif
			endif
		else                
			if lDblClick
				nRecnoFim := aColsTmp1[nPosRec,3]
				jc2->( dbgoto(aColsTmp1[nPosRec,3]) )//Posicionando no registro 					
			endif
		endif	
	endif 
endif
lFirstLoad := .f.

return lRet 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AcSxbCons ºAutor  ³Denis D. Almeida    º Data ³  07/04/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Filtrando registros após filtro pelo campo Get              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                              
Function AcSxbCons(cGet)

local cQuery  	 := ""
local nPosaCols  := 0
local i 		 := 0 
local aColsaFill := {}
local nPosDel    := 0 
local lExistreg  := .t. 

if empty(alltrim(upper(cGet)))
	return .t.
endif

if valtype(oGet) == "O" .and. oFiltrCep:nAt == 1  
	if Ascan( oGet:aCols, {|x| alltrim(x[1]) == alltrim(cGet) } ) > 0  		  		  		  
		  if Ascan( oGet:aCols, {|x| x[3] == .T. } ) > 0
		  	  oGet:aCols[Ascan( oGet:aCols, {|x| x[3] == .T. } ),3] := .f.	
		  endif 		  		  
		  oGet:aCols[Ascan( oGet:aCols, {|x| alltrim(x[1]) == alltrim(cGet) } ),3] := .T.		  		  		  
		  oGet:oBrowse:SetFocus()		  		  		  
		  oGet:oBrowse:Refresh()                                                                      
		  if alltrim(cGetFilAnt) <> alltrim(cGet)
		  	  lExistreg  := .t.		
			  oGet:aCols 	:= aSize(oGet:aCols,Len(oGet:aCols)+1)
		      oGet:aCols 	:= aIns(oGet:aCols,1)
		      oGet:aCols[1] := {"","",.f.}      	      
		      cGetFilAnt 	:= cGet                                               
		      aColsaFill    := aClone(oGet:aCols[Ascan( oGet:aCols, {|x| alltrim(x[1]) == alltrim(cGet) } )])
		      nPosDel := Ascan( oGet:aCols, {|x| alltrim(x[1]) == alltrim(cGet) } )
		      aFill( oGet:aCols[1], aColsaFill[1],1,1)
		      aFill( oGet:aCols[1], aColsaFill[2],2,1)
		      aFill( oGet:aCols[1], aColsaFill[3],3,1)		      
		      aDel(oGet:aCols, nPosDel)
	      	  aSize(oGet:aCols,len(oGet:aCols)-1)	      	  
		      oGet:oBrowse:SetFocus()		  		  		  
			  oGet:oBrowse:Refresh() 
		      
			  cGetFiltro := Space(9)
		      oGetFiltro:cVariable := "cGetFiltro"
		      oGetFiltro:bSetGet := {|u| If(PCount()>0,cGetFiltro:=u,cGetFiltro) }
		      oGetFiltro:Picture := "@R 99999-999" 		  
		      oGetFiltro:Refresh()		  		      		      
	      endif
	else
		lExistreg := .f.		      
	endif
else	
	for i := 1 to len(oGet:aCols)
		if At(alltrim(upper(cGet)), alltrim(upper(oGet:aCols[i,1]))) > 0
			nPosaCols := i
			exit
		endif
	next i
	if nPosaCols > 0
          if Ascan( oGet:aCols, {|x| x[3] == .T. } ) > 0
		  	  oGet:aCols[Ascan( oGet:aCols, {|x| x[3] == .T. } ),3] := .f.	
		  endif
		  oGet:aCols[nPosaCols,3] := .T.		  		  		  
		  oGet:oBrowse:SetFocus()		  		  		  
		  oGet:oBrowse:Refresh()
		  
		  if alltrim(cGetFilAnt) <> alltrim(cGet)
		  	  lExistreg  := .t.	
			  oGet:aCols 	:= aSize(oGet:aCols,Len(oGet:aCols)+1)
		      oGet:aCols 	:= aIns(oGet:aCols,1)
		      oGet:aCols[1] := {"","",.f.}      	      
		      cGetFilAnt 	:= cGet                                               
		      aColsaFill    := aClone(oGet:aCols[nPosaCols+1])
		      nPosDel := nPosaCols+1
		      aFill( oGet:aCols[1], aColsaFill[1],1,1)
		      aFill( oGet:aCols[1], aColsaFill[2],2,1)
		      aFill( oGet:aCols[1], aColsaFill[3],3,1)		      
		      aDel(oGet:aCols, nPosDel)
	      	  aSize(oGet:aCols,len(oGet:aCols)-1)	      	  		   
			  oGet:oBrowse:SetFocus()	  		  
			  oGet:oBrowse:Refresh()
			  
			  cGetFiltro := Space(150)
		      oGetFiltro:cVariable := "cGetFiltro"
		      oGetFiltro:bSetGet := {|u| If(PCount()>0,cGetFiltro:=u,cGetFiltro) }
		      oGetFiltro:Picture := "@!"	  
		      oGetFiltro:Refresh()		 	      
	      endif
	else
		lExistreg := .f.			  		  
	endif            	
endif
//Busca diretamente na Base de Dados
if !lExistreg .and. valtype(oGet) == "O" 
	if oFiltrCep:nAt == 2 		
		for i := 1 to len(oGet:aCols)
			if i > len(oGet:aCols)			
				loop
			endif
			if At(alltrim(upper(cGet)), alltrim(upper(oGet:aCols[1,1]))) > 0			
				aDel(oGet:aCols, At(alltrim(upper(cGet)), alltrim(upper(oGet:aCols[1,1]))))
  				aSize(oGet:aCols,len(oGet:aCols)-1) 
  			else
  				exit               				
			endif                   				
		next i
			    		       
		for i := 1 to len(oGet:aCols)
			if Ascan( oGet:aCols, {|x| x[3] == .T. } ) > 0
				oGet:aCols[Ascan( oGet:aCols, {|x| x[3] == .T. }) ,3] := .f. 
			else
				exit                    
			endif
		next i             		
	endif 
	cQuery := " select "+cValTop+" "
	cQuery += " 	  JC2_CEP, "
	cQuery += " 	  JC2_LOGRAD,R_E_C_N_O_ "
	cQuery += "  from "+retsqlname("JC2")+" "+cLimit+" "
	cQuery += " WHERE JC2_FILIAL='"+xFilial("JC2")+"' "
	cQuery += "   AND D_E_L_E_T_=' ' "			
	if oFiltrCep:nAt == 1   
		cQuery += "   AND JC2_CEP like '"+alltrim(cGet)+"%' "
	else
		cQuery += "   AND JC2_LOGRAD like '"+alltrim(upper(cGet))+"%' "
	endif
	if lOracle
		cQuery += " "+cTopWhere+" "
	endif
	cQuery += " group by "
	cQuery += " 	  JC2_CEP, "
	cQuery += " 	  JC2_LOGRAD,R_E_C_N_O_ "
	cQuery += " order by "
	cQuery += " 	  R_E_C_N_O_,JC2_CEP,JC2_LOGRAD "+iif(!lOracle,cTopWhere," ")+" "
	cQuery := ChangeQuery(cQuery)
	if Select("TRBJC2") > 0
		TRBJC2->( dbCloseArea() )
		DbSelectArea("JC2")
	endif
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TRBJC2", .F., .F. )  
	
	TRBJC2->( dbgotop() )
	while TRBJC2->( !eof() )
		nPosDel := Ascan( oGet:aCols, {|x| alltrim(x[1]) == alltrim(cGet) } )
		if oFiltrCep:nAt == 1 .and. nPosDel > 0
			aDel(oGet:aCols, nPosDel)
	    	aSize(oGet:aCols,len(oGet:aCols)-1)
	    endif
		oGet:aCols 	:= aSize(oGet:aCols,Len(oGet:aCols)+1)
      	oGet:aCols 	:= aIns(oGet:aCols,1)
      	if oFiltrCep:nAt == 1 
      		oGet:aCols[1] := {TRBJC2->jc2_cep,TRBJC2->jc2_lograd,.t.}      		
      	else      		
      		oGet:aCols[1] := {TRBJC2->jc2_lograd,TRBJC2->jc2_cep,.t.}      	     
      	endif
      	aColsTmp1	:= aSize(aColsTmp1,Len(aColsTmp1)+1)
      	aColsTmp1 	:= aIns(aColsTmp1,1)
      	aColsTmp1[1] := {TRBJC2->jc2_cep,TRBJC2->jc2_lograd,TRBJC2->r_e_c_n_o_}      		     	                                                        	
		TRBJC2->( dbskip() )
	end                                                          
	oGet:oBrowse:SetFocus()
	oGet:oBrowse:Refresh()  
	
	if oFiltrCep:nAt == 1 
		cGetFiltro := Space(9)
		oGetFiltro:Picture := "@R 99999-999" 
	else                      
		cGetFiltro := Space(150)             
		oGetFiltro:Picture := "@!" 
    endif
    oGetFiltro:cVariable := "cGetFiltro"
    oGetFiltro:bSetGet := {|u| If(PCount()>0,cGetFiltro:=u,cGetFiltro) }    		  
    oGetFiltro:Refresh()  
    lExistreg  := .f.
endif

return .t.



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACJC7SIT   ºAutor  ³Luis Gustavo       º Data ³  08/11/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Função que retonar a situação da disciplina para JC7 de     º±±
±±º          ³acordo com JCT.                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


Function AcJc7Sit(cSit,cCodcur,cPerlet ,cHabilit,nMedFim,nSerie,nJctserie)  

Local cRet := ''

if cSit $ "003/011"
	cRet :=  "8"
elseif cSit $ "001/002"
	cRet:= "A"
elseif cSit == '010'
    if nJctserie < nSerie
	   	nMedApr   := Posicione( "JAR", 1, xFilial("JAH") + cCodcur + cPerlet + cHabilit , "JAR_MEDAPR" )
		if nMedFim >= nMedApr
			cRet := "2"
		else
			cRet := "3"
		Endif
	else
			cRet:= "1"		
	endif
endif


Return (cRet)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACUPD32   ºAutor  ³Cesar A. Bianchi    º Data ³  19/09/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao de alimentacao da variavel estatica lAgenda, para conº±±
±±º          ³trolar se o ambiente possui ou nao a UPDGE32 aplicada. (PS Cº±±
±±º          ³agendamento). Esta variavel esta em contexo "static" pois ehº±±
±±º          ³utilizada em funcoes do PORTAL WEB e em funcoes do REMOTE.  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP811 - Cadastro de Candidatos - SIGAGE                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACUPD32()
Local aArea := getArea()
Local lRet  := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿      
//³Verifica se possui a melhoria de PS agendado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('JAV')
lRet := iif(JAV->(FieldPos('JAV_HIFASE'))>0,.T.,.F.)

RestArea(aArea)
Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FILJDA  ºAutor  ³Luis Gustavo          º Data ³  10/08/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Filtra atividades por subtumar quando o conceito existir   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACFILJDA() 
Local lRet := .F.
Local aArea := getArea()

lRet :=  xFilial("JDA")+M->JDB_CODCUR+M->JDB_PERLET+M->JDB_HABILI+M->JDB_TURMA+M->JDB_CODDIS+M->JDB_CODAVA+iif(lSubturma,M->JDB_SUBTUR,"") ==;
	JDA->( JDA_FILIAL+JDA_CODCUR+JDA_PERLET+JDA_HABILI+JDA_TURMA+JDA_CODDIS+JDA_CODAVA+iif(lSubturma,JDA_SUBTUR,"") )
	
RestArea(aArea)                              

Return( lRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AcFinCanc1ºAutor  ³Karen Honda         º Data ³  14/08/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retirada a verificação se pode cancelar a baixa do título   º±±
±±º          ³no GE do fonte Fina070 para poder ser chamado de outros     º±±
±±º          ³fontes que realizam e estornam a baixa, como Fina330.       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºObs       ³Ao chamar esta funcao deve estar posicionado no titulo que  º±±
±±º          ³esta sendo cancelado na SE1                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FINA070,FINA330                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AcFinCanc1() 
Local aPrefixo := {}
Local aCodCli	:= {}		//Retorna o codigo do cliente a ser utilizado, caso o modulo GE esteja ativo
Local cOutPref := ""
Local lACCANVC := GetNewPar("MV_ACCANVC", .T.) // Permite cancelar a baixa de Mat após vencimento de titulo
aPrefixo := ACPrefixo()
//-- Ponto de Entrada para verificar prefixo especifico de matricula
//-- Fabiana Leal Pereira - 19/07/06
If ExistBlock("FI070PRE")
	cOutPref := ExecBlock("FI070PRE")
EndIf

IF SE1->E1_PREFIXO == aPrefixo[__REQ] .and. ! Empty( SE1->E1_NRDOC )
	// Verifica se existe o requerimento gravado no titulo
	JBH->(dbSetOrder( 1 ))		// JBH_FILIAL + JBH_NUM
	If JBH->(dbSeek( xFilial( "JBH" ) + SE1->E1_NRDOC )) .and. JBH->JBH_STATUS <> "6" //6=Cancelado
		//Verifica se alguma etapa do Fluxo do Requerimento ja foi Manipulada
		JBI->( dbSetOrder( 1 ) ) //JBI_FILIAL+JBI_NUM+JBI_ORDEM
		JBI->( dbSeek(xFilial("JBI")+JBH->JBH_NUM) )
		while JBI->( !EoF() ) .and. JBI->JBI_FILIAL+JBI->JBI_NUM == xFilial("JBI")+JBH->JBH_NUM
			if JBI->JBI_STATUS <> "3" //3=Pendente
				MsgStop(STR0216) //"Somente é possível cancelar a baixa de um título de requerimento se todas as etapas do fluxo do requerimento ainda estiverem pendentes ou se o requerimento estiver cancelado."
				Return .F.
			endif
			JBI->( dbSkip() )
		end
	EndIF
EndIf

IF Upper(Trim(SE1->E1_ORIGEM)) = "ACAA070"
	JA1->(dbSetOrder(8))
	JA1->(MsSeek(xFilial("JA1")+SE1->E1_PREFIXO+SE1->E1_NUM))
	If ! JA1->(Eof()) .and. ! JA1->JA1_STATUS == "03"
		MsgStop( STR0217 ) //"Para cancelar a baixa de um título de processo seletivo é necessário que o status do candidato seja: Inscrição paga."
		Return .F.
	EndIf
ENDIF

aCodCli := AcCodCliBx(SE1->E1_CLIENTE, SE1->E1_LOJA, SE1->E1_NUMRA)

JA2->( DBSetOrder(5) ) //JA2_FILIAL, JA2_CLIENT, JA2_LOJA, R_E_C_N_O_, D_E_L_E_T_
JBE->( DBSetOrder(1) ) //JBE_FILIAL, JBE_NUMRA, JBE_CODCUR, JBE_PERLET, JBE_HABILI, JBE_TURMA, JBE_SEQ, R_E_C_N_O_, D_E_L_E_T_
IF (SE1->E1_PREFIXO == aPrefixo[__MAT] .OR. IIf(!Empty(cOutPref), SE1->E1_PREFIXO == cOutPref, .F. ) ) .and. ! ('*'$SE1->E1_NRDOC) .and. ;
	JA2->(MsSeek(xFilial("JA2")+aCodCli[1,1]+aCodCli[1,2])) .and.;
	JBE->(MsSeek(xFilial("JBE")+JA2->JA2_NUMRA+Substr(SE1->E1_NRDOC,1,TamSX3("JBE_CODCUR")[1])+Substr(SE1->E1_NRDOC,TamSX3("JBE_CODCUR")[1] + 1,2))) .and. ;
	JBE->JBE_SITUAC == "2"
	JCH->(dbSetOrder(1))
	JBS->(dbSetORder(2))
	JDC->(dbSetORder(2))
	If iif(lACCANVC, .F., SE1->E1_VENCREA < dDataBase) .or.;
		JCH->(MsSeek(xFilial("JCH")+JA2->JA2_NUMRA+Substr(SE1->E1_NRDOC,1,TamSX3("JBE_CODCUR")[1])+Substr(SE1->E1_NRDOC,TamSX3("JBE_CODCUR")[1] + 1,2))) .or.;
		JBS->(MsSeek(xFilial("JBS")+JA2->JA2_NUMRA+Substr(SE1->E1_NRDOC,1,TamSX3("JBE_CODCUR")[1])+Substr(SE1->E1_NRDOC,TamSX3("JBE_CODCUR")[1] + 1,2))) .or.;
		JDC->(MsSeek(xFilial("JDC")+JA2->JA2_NUMRA+Substr(SE1->E1_NRDOC,1,TamSX3("JBE_CODCUR")[1])+Substr(SE1->E1_NRDOC,TamSX3("JBE_CODCUR")[1] + 1,2)))
		if lACCANVC
			MsgStop( STR0219 ) //"O cancelamento da baixa de um título de matrícula não pode ser efetuado, pois existem notas ou faltas lançadas para o aluno no curso/período/turma a que se refere o título."
		Else
			MsgStop( STR0218 ) //"O cancelamento da baixa de um título de matrícula deve ser efetuado antes do vencimento do mesmo e não podem haver notas ou faltas lançadas para o aluno no curso/período/turma a que se refere o título."
		EndIf	
		Return .F.
	EndIf
EndIf

Return .T.  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AcFinCanc2ºAutor  ³Karen Honda         º Data ³  14/08/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retirado a realização das consequencias do cancelamento da  º±±
±±º          ³baixa do titulo no GE do fonte Fina070 para ser utilizado   º±±
±±º          ³por outros fontes que realizam o cancelamento tambem        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºObs       ³Ao chamar esta funcao deve estar posicionado no titulo que  º±±
±±º          ³esta sendo cancelado na SE1                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FINA070, FINA330                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function AcFinCanc2()
Local aPrefixo := {}
Local aCodCli	:= {}		//Retorna o codigo do cliente a ser utilizado, caso o modulo GE esteja ativo

Local aPeriod   := {}
Local cAnoAnt   := ""
Local cPerAnt   := ""
Local cQuery2   := ""

Local lVincMat 	:= .F.
Local cPerlet	:= ""
Local cTurma	:= " "  
Local lSoDP		:= .F.

Local lAtuSitAlu:= .F.
Local nRegJBE	:= 0
Local cUltPerLet:= ""
Local lMudasta 	:= .T.     // valida se deve ser mudado o status do aluno no cancelamento do titulo
Local aDiscip := {}
Local cTipoMat := ""
Local cOutPref  := ""
Local cAlias2	:= GetNextAlias()    
Local cSQLUpd	:= ""
Local nSaveSx8Len := GetSx8Len()
Local nElemJC7 := 0
Local cFiltro	:= ""
Local bWhile
Local nRecJBE := 0

aPrefixo := ACPrefixo()
//-- Ponto de Entrada para verificar prefixo especifico de matricula
//-- Fabiana Leal Pereira - 19/07/06
If ExistBlock("FI070PRE")
	cOutPref := ExecBlock("FI070PRE")
EndIf
//Já deve estar posicionado na SE1
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para Titulo de Requerimento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if SE1->E1_SALDO <> 0 .and. SE1->E1_PREFIXO == aPrefixo[__REQ] .and. !Empty(SE1->E1_NRDOC)
	dbSelectArea("JBH")
	JBH->(dbSetOrder( 1 ))		// JBH_FILIAL + JBH_NUM
	If JBH->(dbSeek( xFilial( "JBH" ) + SE1->E1_NRDOC ))
		if !(JBH->JBH_STATUS $ "6|7") //6=Cancelado; 7=Pagamento Pendente
			//Atualiza o Status do Requerimento para "7=Pagamento Pendente" e limpa data e hora de entrada e saida de processamento do Fluxo do Requerimento
			RecLock("JBH", .F.)
			JBH->JBH_STATUS := "7" //7=Pagamento Pendente
			JBH->JBH_DTINIC := Ctod("  /  /  ")
			JBH->JBH_HRINIC := ""
			JBH->( MsUnLock() )
			
			// Limpa data e hora de Entrada e Saida do Fluxo do Requerimento
			// Antes deste ponto, ja foi verificado que todos o passos do Fluxo do requerimento estao pendetes ainda, por isso limpa a data e hora
			dbSelectArea("JBI")
			JBI->( dbSetOrder( 1 ) )
			if JBI->( dbSeek( xFilial("JBI")+JBH->JBH_NUM ) )
				while JBI->( !EoF() ) .and. JBI->JBI_FILIAL+JBI->JBI_NUM == xFilial("JBI")+JBH->JBH_NUM
					RecLock("JBI", .F.)
					JBI->JBI_DTENT := Ctod("  /  /  ")
					JBI->JBI_HRENT := ""
					JBI->JBI_DTSAI := Ctod("  /  /  ")
					JBI->JBI_HRSAI := ""
					JBI->( MsUnlock() )
			   		JBI->( dbSkip() )
				end
			endif
		endif
	EndIf
endif

JBE->( dbSetOrder(1) ) //JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA
JBE->( dbSeek(xFilial("JBE")+SE1->E1_NUMRA+Substr(SE1->E1_NRDOC,1,TamSX3("JBE_CODCUR")[1]) + Substr(SE1->E1_NRDOC,TamSX3("JBE_CODCUR")[1] + 1,2) ) )
lVincMat := ACVincMat(SE1->E1_NUMRA,JBE->JBE_CODCUR,JBE->JBE_PERLET,JBE->JBE_HABILI)
If SE1->E1_SALDO <> 0  .AND. (lVincMat .OR. AllTrim( SE1->E1_ORIGEM ) == "ACAA070" )

	// Garante que as tabelas do GE estejam abertas
	dbSelectArea("JA1")
	dbSelectArea("JA2")
	dbSelectArea("JBE")
	dbSelectArea("JC7")
	dbSelectArea("JB5")
	dbSelectArea("JA9")
	dbSelectArea("JAR")
	dbSelectArea("JBO")
	dbSelectArea("JBM")
            
	aCodCli := AcCodCliBx(SE1->E1_CLIENTE, SE1->E1_LOJA, SE1->E1_NUMRA)
	JA1->(dbSetOrder(1))
	JA2->(dbSetOrder(1))
	JBE->(dbSetOrder(3))
	JC7->(dbSetOrder(1))
	If !Empty(SE1->E1_INSCRIC)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Filtrar Dados da Fase Atual do Candidato para Desalocar Vagas		     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JAV->(dbSetOrder(1))				
		If JAV->(dbSeek(xFilial("JAV")+JA1->JA1_CODINS+JA1->JA1_PROSEL+JA1->JA1_FASATU)) 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Caso tenha a melhoria de Multi-Fases (Varios Horarios para o mesmo Dia)     ³
			//³pesquisar inclusive Data e Horario DE/ATE da Prova seleciona pelo Candidato ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If JA9->( FieldPos( "JA9_HRNDE" )) > 0				                         
				JA9->(dbSetOrder(6)) // JA9_FILIAL+JA9_CODIGO+JA9_FASE+JA9_DTFASE+JA9_HRNDE+JA9_HRNATE+JA9_CODLOC+JA9_CODPRE+JA9_ANDAR+JA9_CODSAL				
				cFiltro := xFilial("JA9")+JA1->JA1_PROSEL+JA1->JA1_FASATU+DtoS(JAV->JAV_DTFASE)+JAV->JAV_HIFASE+JAV->JAV_HFFASE+JA1->JA1_LOCAL+JA1->JA1_CODPRE+JA1->JA1_CODAND+JA1->JA1_CODSAL
				bWhile := {|| JA9->( JA9_FILIAL+JA9_CODIGO+JA9_FASE+DtoS(JA9_DTNOR)+JA9_HRNDE+JA9_HRNATE+JA9_CODLOC+JA9_CODPRE+JA9_ANDAR+JA9_CODSAL == cFiltro )}
			Else
				JA9->(dbSetOrder(1)) // JA9_FILIAL+JA9_CODIGO+JA9_FASE+JA9_DTFASE+JA9_CODLOC+JA9_CODPRE+JA9_ANDAR+JA9_CODSAL				
				cFiltro := xFilial("JA9")+JA1->JA1_PROSEL+JA1->JA1_FASATU+DtoS(JAV->JAV_DTFASE)+JA1->JA1_LOCAL+JA1->JA1_CODPRE+JA1->JA1_CODAND+JA1->JA1_CODSAL
				bWhile := {|| JA9->( JA9_FILIAL+JA9_CODIGO+JA9_FASE+DtoS(JA9_DTNOR)+JA9_CODLOC+JA9_CODPRE+JA9_ANDAR+JA9_CODSAL == cFiltro )}
			Endif
			If JA9->(dbSeek( cFiltro ) )
				While  JA9->(!Eof()) .AND. Eval( bWhile )
					If JA9->JA9_LUGOCU > 0
						JA9->(RecLock("JA9",.F.)) 
						JA9->JA9_LUGOCU := JA9->JA9_LUGOCU - 1
						JA9->(MsUnlock())
					    JA9->( DbSkip() ) 
					Endif
					   
				End
			
				If JA1->(MsSeek(xFilial("JA1")+SE1->E1_INSCRIC))
					JA1->(RecLock("JA1",.F.))
					JA1->JA1_STATUS := "05" // Inscricao não paga
					JA1->JA1_CODPRE := Space(TamSX3("JA1_CODPRE")[1])
					JA1->JA1_CODAND := Space(TamSX3("JA1_CODAND")[1])
					JA1->JA1_CODSAL := Space(TamSX3("JA1_CODSAL")[1])
					JA1->(MsUnLock())
				Endif 
				
				while JAV->(JAV_FILIAL + JAV_CODCAN + JAV_CODPRO + JAV_CODFAS )== xFilial("JAV")+JA1->JA1_CODINS+JA1->JA1_PROSEL+JA1->JA1_FASATU						
					JAV->(RecLock("JAV",.F.))
					JAV->JAV_CODPRE := Space(TamSX3("JAV_CODPRE")[1])
					JAV->JAV_ANDAR  := Space(TamSX3("JAV_ANDAR")[1])
					JAV->JAV_CODSAL := Space(TamSX3("JAV_CODSAL")[1])
					JAV->(MsUnLock())
					
					JAV->(DBSkip())
				Enddo
			Endif
		Endif 
		If JA1->(MsSeek(xFilial("JA1")+SE1->E1_INSCRIC))
			JA1->(RecLock("JA1",.F.))
			JA1->JA1_STATUS := "05" // Inscricao não paga 
			JA1->(MsUnLock())   
		Endif 
		
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Implementacao de Formas de Pagamento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if JAH->( FieldPos("JAH_TPPARC") ) > 0 .and. Posicione("JAH",1,xFilial("JAH")+Substr(SE1->E1_NRDOC,1,TamSX3("JBE_CODCUR")[1]), "JAH_TPPARC") == "2"
		dbSelectArea("JIE")
		dbSelectArea("JIG")
		JIE->( dbSetOrder(1) ) //Ordem: JIE_FILIAL+JIE_NUMRA+JIE_CLIENT+JIE_LOJA
		JIG->( dbSetOrder(2) ) //Ordem: JIG_FILIAL+JIG_CODPLA+JIG_CODCUR+JIG_PERLET+JIG_HABILI+JIG_CODSER+JIG_CHAVE
		if JIE->( dbSeek( xFilial("JIE")+SE1->E1_NUMRA ) )
			while JIE->( !Eof() .and. xFilial("JIE")+SE1->E1_NUMRA == JIE->JIE_FILIAL+JIE->JIE_NUMRA )
				if JIG->( dbSeek( xFilial("JIG")+JIG->JIG_CODPLA+Substr(SE1->E1_NRDOC,1,TamSX3("JBE_CODCUR")[1])+Substr(SE1->E1_NRDOC,TamSX3("JBE_CODCUR")[1] + 1,2) ) )
					Exit
				endif
				JIE->( dbSkip() )
			end
		endif
		If (SE1->E1_PREFIXO == aPrefixo[__MAT] .OR. IIf(!Empty(cOutPref), SE1->E1_PREFIXO == cOutPref, .F. ) ) .and. JBE->( MsSeek( xFilial("JBE")+"1"+JA2->JA2_NUMRA+Substr(SE1->E1_NRDOC,1,TamSX3("JBE_CODCUR")[1])+Substr(SE1->E1_NRDOC,TamSX3("JBE_CODCUR")[1] + 1,2))) .and. JBE->JBE_SITUAC == "2" .and. Posicione("JF6",1,xFilial("JF6")+JIG->JIG_CODFOR, "JF6_COBMAT") == "1"
			lAtuSitAlu := .T.
		endif
	endif
	
	IF ((SE1->E1_PREFIXO == aPrefixo[__MAT] .OR. IIf(!Empty(cOutPref), SE1->E1_PREFIXO == cOutPref, .F. ) ) .and. ( JA2->( MsSeek( xFilial("JA2")+SE1->E1_NUMRA ) ) .and. JBE->( MsSeek( xFilial("JBE")+"1"+ SE1->E1_NUMRA +Substr(SE1->E1_NRDOC,1,TamSX3("JBE_CODCUR")[1])+Substr(SE1->E1_NRDOC,TamSX3("JBE_CODCUR")[1] + 1,2))) .and. JBE->JBE_SITUAC == "2" .and. Posicione("JB5",1,xFilial("JB5")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+"01", "JB5_MATPAG") == "1") .or. ;
	   (JAH->( FieldPos("JAH_TPPARC") ) > 0 .and. lAtuSitAlu) ) .and. Iif( GetNewPar( "MV_ACMATBX", .F. ), .T., ACMatBx(SE1->E1_NUMRA,SE1->E1_PREFIXO,SE1->E1_NRDOC,aPrefixo[__MAT],.F.) )
		
		If ExistBlock("ACAtAlu1")
			U_ACAtAlu1("JBE")
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Podem ser os tipos 1=Regular ou 3=Regular-Acao Judicial ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cTipoMat := JBE->JBE_TIPO
		cPerlet	 := JBE->JBE_PERLET
		cTurma	 := JBE->JBE_TURMA
		nRecJBE	 := JBE->( Recno() )
		
		RecLock("JBE", .F.)
		JBE->JBE_ATIVO 	:= "2"  // Não Ativo
		JBE->JBE_SITUAC := "1"  // Pré-Matricula
		JBE->JBE_TIPO 	:= Iif( cTipoMat $ "1346", cTipoMat, Iif( cTipoMat == "5", "4", cTipoMat ) )
		JBE->( MsUnLock() )
		
		JAR->( dbSeek(xFilial("JAR")+JBE->(JBE_CODCUR+JBE_PERLET+JBE_HABILI ) )) 
		if JBE->( JBE_ANOLET+JBE_PERIOD > JAR->JAR_ANOLET+JAR->JAR_PERIOD )
			lSoDp := .T.
		Endif
		If cTipoMat == "2"  .And. !lSoDp
			RecLock("JBE", .F.)
			JBE->JBE_TIPO 	:= "1"
			JBE->( MsUnLock() )
	
			nRegJBE:= 0
			JBE->( dbSetOrder(1) ) //JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA
			JBE->( dbSeek(xFilial("JBE")+SE1->E1_NUMRA+Substr(SE1->E1_NRDOC,1,TamSX3("JBE_CODCUR")[1]) ) )
			while JBE->( !EoF() .and. xFilial("JBE")+SE1->E1_NUMRA+Substr(SE1->E1_NRDOC,1,TamSX3("JBE_CODCUR")[1]) ==;
				JBE_FILIAL+JBE_NUMRA+JBE_CODCUR )
				If JBE->JBE_ATIVO == "1"
				   nRegJBE++
				EndIf
				JBE->( dbSkip() )
			end
			
			JBE->( dbSetOrder(3) ) //JBE_FILIAL+JBE_ATIVO+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA
			if nRegJBE == 0
				if JBE->( MsSeek(xFilial("JBE")+"2"+JA2->JA2_NUMRA+Substr(SE1->E1_NRDOC,1,TamSX3("JBE_CODCUR")[1])+Substr(SE1->E1_NRDOC,TamSX3("JBE_CODCUR")[1] + 1,2))) 
					If cPerlet <> JBE->JBE_PERLET 
						JBE->(RecLock("JBE", .F.))
						JBE->JBE_ATIVO := "1"  // Ativo
						JBE->(MsUnLock())
					Endif
				Endif
			endif
		
		EndIf 
		
		If TCCanOpen(RetSqlName("JJ2"))
			JJ2->( dbSetOrder( 1 ) )
   			If JJ2->( dbSeek( xFilial( "JJ2" ) + JBE->JBE_NUMRA + JBE->JBE_CODCUR ) )
   				While xFilial( "JJ2" )+ JBE->JBE_NUMRA + JBE->JBE_CODCUR  == AllTrim(JJ2->JJ2_FILIAL + JJ2->JJ2_NUMRA + JJ2->JJ2_CURSO ) .and. !JJ2->(Eof())
					RecLock( "JJ2", .F. )	
					JJ2->JJ2_STATUS  := "2"	
	   				JJ2->( MsUnlock() )
	   			   
	   				JJ2->(dbSkip())
	   			End
		    Endif
		Endif
		  
		JBE->(DBGOTO(nRecJBE))
		
		JAR->( dbSetOrder(1) ) //JAR_FILIAL, JAR_CODCUR, JAR_PERLET, JAR_HABILI, R_E_C_N_O_, D_E_L_E_T_
		JAR->( dbSeek(xFilial("JAR")+ JBE->JBE_CODCUR + JBE->JBE_PERLET + JBE->JBE_HABILI ) )

		If JAR->( !Eof() ) .and. JAR->JAR_ANOLET + JAR->JAR_PERIOD = JBE->JBE_ANOLET + JBE->JBE_PERIOD // verifica se JBE eh "SoDP"
		                                                  
			// volta status da JC7 do perlet e curso que se refere o titulo cancelado baixa     
			//JC7_FILIAL, JC7_NUMRA, JC7_CODCUR, JC7_PERLET, JC7_HABILI, JC7_TURMA, JC7_DISCIP, JC7_CODLOC, JC7_CODPRE, JC7_ANDAR, JC7_CODSAL, JC7_DIASEM, JC7_HORA1, JC7_SEQ, R_E_C_N_O_, D_E_L_E_T_

			If JC7->(DBseek(xFilial("JC7") + JBE->JBE_NUMRA + JBE->JBE_CODCUR + JBE->JBE_PERLET + JBE->JBE_HABILI + JBE->JBE_TURMA ))
				While JC7->( !Eof() ) .and. JC7->(JC7_FILIAL + JC7_NUMRA + JC7_CODCUR + JC7_PERLET + JC7_HABILI + JC7_TURMA ) == xFilial("JC7") + JBE->JBE_NUMRA + JBE->JBE_CODCUR + JBE->JBE_PERLET + JBE->JBE_HABILI + JBE->JBE_TURMA
					Reclock("JC7",.F.)
					JC7->JC7_SITUAC := Iif( cTipoMat == "2", "1", JC7->JC7_SITUAC ) // Se for periodo de dependencia, retorna de "A" para "1" 
		        	JC7->(MsUnlock()) 
		    		JC7->( DBSkip() )
				EndDo
			EndIf
   		EndIf
		
	
		If ExistBlock("ACAtAlu2")
			U_ACAtAlu2("JBE")
		EndIf
		//Verifica se e o primeiro periodo letivo do aluno.
		If Alltrim(Substr(SE1->E1_NRDOC,TamSX3("JBE_CODCUR")[1] + 1,3)) == "01" .or. Posicione("JBE",1,xFilial("JBE")+JA2->JA2_NUMRA+Substr(SE1->E1_NRDOC,1,TamSX3("JBE_CODCUR")[1]), "JBE_PERLET") == AllTrim(Substr(SE1->E1_NRDOC,TamSX3("JBE_CODCUR")[1] + 1,3))
			// Muda a situacao da grade do aluno
			
			If ExistBlock("ACAtAlu1")
				U_ACAtAlu1("JA2")
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Varre a Tabela JBE para verificar se não há outro curso em que o aluno esteja matriculado.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

			JBE->( dbSetOrder(1) ) 
		    If JBE->( dbSeek(xFilial("JBE")+ SE1->E1_NUMRA ))
				While JBE->( !EoF() .AND. SE1->E1_NUMRA == JBE->JBE_NUMRA )
														
				 	If JBE->JBE_SITUAC == "2"  //Matriculado
				 		lMudasta := .F.
				 	Endif
				 	JBE->( dbSkip() )
				End
			Endif
			JBE->(DBGOTO(nRecJBE))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Altera o status do aluno, transformando-o de Efetivo em Provisório³
			//³quando o aluno não está matriculado em nenhum outro curso.        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

			If JA2->JA2_STATUS <> "2"   .AND. lMudasta
				JA2->(RecLock("JA2", .F.))
				JA2->JA2_STATUS := "2"  // 2=Provisorio
				JA2->(MsUnLock())
				
			EndIf
			
			If ExistBlock("ACAtAlu2")
				U_ACAtAlu2("JA2")
			EndIf
			
			// Desmatricula e refaz a reserva para o aluno.
			AcaVerJAR(JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, 7)
			
			// Desmatricula e refaz a reserva no Arquivo JBO (Itens de Curso x Salas).
			AcaVerJBO(JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI, JBE->JBE_TURMA, 7)
			
			// Desmatricula e refaz a reserva da disciplina na sala de aula.
			JC7->(MsSeek(xFilial("JC7")+JBE->JBE_NUMRA+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+JBE->JBE_TURMA))
			
			aDiscip := {}
			WHILE JC7->JC7_FILIAL+JC7->JC7_NUMRA+JC7->JC7_CODCUR+JC7->JC7_PERLET+JC7->JC7_HABILI+JC7->JC7_TURMA == xFilial("JC7")+JBE->JBE_NUMRA+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+JBE->JBE_TURMA .and. ! JC7->(Eof())
				If Posicione("JAS",2,xFilial("JAS") + JC7->JC7_CODCUR + JC7->JC7_PERLET + JC7->JC7_HABILI + JC7->JC7_DISCIP,"JAS_ESCDIA") == "1"
					nElemJC7 := Ascan(aDiscip, { |x| x[1] + x[2] + x[3] + x[4] + x[5] + x[6] + x[7] + x[8] == JC7->JC7_DISCIP + JC7->JC7_CODLOC + JC7->JC7_CODPRE + JC7->JC7_ANDAR + JC7->JC7_CODSAL + JC7->JC7_DIASEM + JC7->JC7_HORA1 + JC7->JC7_HORA2 })
				Else
					nElemJC7 := Ascan(aDiscip, { |x| x[1] + x[2] + x[3] + x[4] + x[5] == JC7->JC7_DISCIP + JC7->JC7_CODLOC + JC7->JC7_CODPRE + JC7->JC7_ANDAR + JC7->JC7_CODSAL })
				EndIf
				
				if Empty(nElemJC7)
					AcaVerJCE( JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_HABILI, JC7->JC7_TURMA, JC7->JC7_DISCIP, JC7->JC7_CODLOC, JC7->JC7_CODPRE, JC7->JC7_ANDAR, JC7->JC7_CODSAL, JC7->JC7_DIASEM, JC7->JC7_HORA1, JC7->JC7_HORA2, 7 )
					aadd(aDiscip, { JC7->JC7_DISCIP, JC7->JC7_CODLOC, JC7->JC7_CODPRE, JC7->JC7_ANDAR, JC7->JC7_CODSAL, JC7->JC7_DIASEM, JC7->JC7_HORA1, JC7->JC7_HORA2 })
				EndIf
				JC7->(dbSkip())
			END
			
			//Recria a reserva
			JBM->(RecLock("JBM", .T.))
			JBM->JBM_FILIAL := xFilial("JBM")
			JBM->JBM_NUM    := GetSXENum("JBM", "JBM_NUM")
			JBM->JBM_TIPO   := "2"
			JBM->JBM_CODIDE := JBE->JBE_NUMRA
			JBM->JBM_DATA   := dDataBase
			JBM->JBM_CURSO  := JBE->JBE_CODCUR
			JBM->JBM_PERLET := JBE->JBE_PERLET
			JBM->JBM_HABILI := JBE->JBE_HABILI
			JBM->JBM_TURMA  := JBE->JBE_TURMA
			JBM->(MsUnLock())
			While GetSx8Len() > nSaveSx8Len
				ConfirmSX8()
			End
			
		Else
			
			nRegJBE		:= 0
			cUltPerLet	:= ""
			
			JAR->( dbSetOrder(1) ) //JAR_FILIAL+JAR_CODCUR+JAR_PERLET+JAR_HABILI
			JAR->( dbSeek(xFilial("JAR")+Substr(SE1->E1_NRDOC,1,TamSX3("JBE_CODCUR")[1])+Substr(SE1->E1_NRDOC,TamSX3("JBE_CODCUR")[1] + 1,2)) )
			//Busca o ultimo periodo letivo do curso
			while JAR->( !EoF() .and. xFilial("JAR")+Substr(SE1->E1_NRDOC,1,TamSX3("JBE_CODCUR")[1])+Substr(SE1->E1_NRDOC,TamSX3("JBE_CODCUR")[1] + 1,2) ==;
				JAR_FILIAL+JAR_CODCUR+JAR_PERLET )
				cUltPerLet := JAR->JAR_PERLET
				JAR->( dbSkip() )
			end
			
			JBE->( dbSetOrder(1) ) //JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA
			JBE->( dbSeek(xFilial("JBE")+SE1->E1_NUMRA+Substr(SE1->E1_NRDOC,1,TamSX3("JBE_CODCUR")[1])+Substr(SE1->E1_NRDOC,TamSX3("JBE_CODCUR")[1] + 1,2)) )
			while JBE->( !EoF() .and. xFilial("JBE")+SE1->E1_NUMRA+Substr(SE1->E1_NRDOC,1,TamSX3("JBE_CODCUR")[1])+Substr(SE1->E1_NRDOC,TamSX3("JBE_CODCUR")[1] + 1,2) ==;
				JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET .and. JBE_PERLET == cUltPerLet )
				if JBE->JBE_TURMA == cTurma
					nRegJBE++   
				endif	
				JBE->( dbSkip() )
			end
			
			JBE->( dbSetOrder(3) ) //JBE_FILIAL+JBE_ATIVO+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA
			if nRegJBE > 1
				if JBE->( MsSeek(xFilial("JBE")+"2"+JA2->JA2_NUMRA+Substr(SE1->E1_NRDOC,1,TamSX3("JBE_CODCUR")[1])+Substr(SE1->E1_NRDOC,TamSX3("JBE_CODCUR")[1] + 1,2)))
				    If JBE->JBE_TIPO <> "2" 
						JBE->(RecLock("JBE", .F.))
						JBE->JBE_ATIVO := "1"  // Ativo
						JBE->(MsUnLock())
					EndIf
				Endif
			else
				If JAH->( FieldPos("JAH_MANCIC") ) > 0 .AND. Posicione("JAH", 1, xFilial("JAH")+Substr(SE1->E1_NRDOC,1,TamSX3("JBE_CODCUR")[1]), "JAH_MANCIC") == "1"
					JBE->( MsSeek(xFilial("JBE")+"2"+JA2->JA2_NUMRA+Substr(SE1->E1_NRDOC,1,TamSX3("JBE_CODCUR")[1])+StrZero(Val(Substr(SE1->E1_NRDOC,TamSX3("JBE_CODCUR")[1] + 1,2)),2)))
					aPeriod := AC682PerAnt( Substr(SE1->E1_NRDOC,1,TamSX3("JBE_CODCUR")[1]), JBE->JBE_ANOLET, JBE->JBE_PERIOD )
					cAnoAnt := aPeriod[1]
					cPerAnt := aPeriod[2]
						
					JAR->( dbSetOrder(2) ) //JAR_FILIAL, JAR_ANOLET, JAR_PERIOD, JAR_CODCUR, R_E_C_N_O_, D_E_L_E_T_
					JAR->( dbSeek(xFilial("JAR")+cAnoAnt+cPerAnt+Substr(SE1->E1_NRDOC,1,TamSX3("JBE_CODCUR")[1]) ) )
					If JBE->( MsSeek(xFilial("JBE")+"2"+JA2->JA2_NUMRA+Substr(SE1->E1_NRDOC,1,TamSX3("JBE_CODCUR")[1])+JAR->JAR_PERLET ) )
					    If JBE->JBE_TIPO <> "2"
							RecLock("JBE", .F.)
							JBE->JBE_ATIVO := "1"  // Ativo
							JBE->(MsUnLock())
						EndIf
					EndIf
					
				Else 
					if JBE->( FieldPos("JBE_SEQ") ) > 0	 
						//Pegando a última Sequencia relativa a JBE
						cQuery2 := " SELECT   MAX(JBE.JBE_SEQ) SEQ "
						cQuery2 += "     FROM "+retsqlname("JBE")+" JBE "
						cQuery2 += "    WHERE JBE.JBE_FILIAL = '"+xfilial("JBE")+"' "
						cQuery2 += "      AND JBE.D_E_L_E_T_ = ' ' "
						cQuery2 += "      AND JBE.JBE_CODCUR = '"+Substr(SE1->E1_NRDOC,1,TamSX3("JBE_CODCUR")[1])+"' "
						cQuery2 += "      AND JBE.JBE_PERLET = '"+StrZero(Val(Substr(SE1->E1_NRDOC,TamSX3("JBE_CODCUR")[1] + 1,2))-1,2)+"' "	
						cQuery2 += "      AND JBE.JBE_NUMRA  = '"+padr(SE1->E1_NUMRA,TamSX3("JBE_NUMRA")[1] ) + "' "
						cQuery2 := ChangeQuery(cQuery2)  
						if select(cAlias2) > 0
							(cAlias2)->( dbCloseArea() )
							DbSelectArea("JBE") 	
						endif
						dbUseArea( .T., "TopConn", TCGenQry(,,cQuery2), cAlias2, .f., .f. )  
						(cAlias2)->( dBGoTop() )
						if (cAlias2)->( !eof() )
							cSQLUpd := "UPDATE "+retsqlname("JBE")+" SET JBE_ATIVO = '1' "
							cSQLUpd += "    WHERE JBE_FILIAL = '"+xfilial("JBE")+"' "
							cSQLUpd += "      AND D_E_L_E_T_ = ' ' "
							cSQLUpd += "      AND JBE_CODCUR = '"+Substr(SE1->E1_NRDOC,1,TamSX3("JBE_CODCUR")[1])+"' "
							cSQLUpd += "      AND JBE_PERLET = '"+StrZero(Val(Substr(SE1->E1_NRDOC,TamSX3("JBE_CODCUR")[1] + 1,2))-1,2)+"' "			
							cSQLUpd += "      AND JBE_SEQ 	 = '"+(cAlias2)->SEQ+"' "
							cSQLUpd += "      AND JBE_NUMRA  = '"+padr(SE1->E1_NUMRA,TamSX3("JBE_NUMRA")[1] ) + "' "									
							cSQLUpd += "      AND JBE_ATIVO	 = '2'"
							cSQLUpd += "      AND JBE_TIPO NOT IN ('2') "
							cSQLUpd += "      AND R_E_C_N_O_ = "
							cSQLUpd += "      (SELECT MAX(R_E_C_N_O_) FROM "  + retsqlname("JBE")
							cSQLUpd += "    WHERE JBE_FILIAL = '"+xfilial("JBE")+"' "
							cSQLUpd += "      AND D_E_L_E_T_ = ' ' "
							cSQLUpd += "      AND JBE_CODCUR = '"+Substr(SE1->E1_NRDOC,1,TamSX3("JBE_CODCUR")[1])+"' "
							cSQLUpd += "      AND JBE_PERLET = '"+StrZero(Val(Substr(SE1->E1_NRDOC,TamSX3("JBE_CODCUR")[1] + 1,2))-1,2)+"' "			
							cSQLUpd += "      AND JBE_SEQ 	 = '"+(cAlias2)->SEQ+"' "
							cSQLUpd += "      AND JBE_NUMRA  = '"+padr(SE1->E1_NUMRA,TamSX3("JBE_NUMRA")[1] ) + "' "									
							cSQLUpd += "      AND JBE_ATIVO	 = '2'"
							cSQLUpd += "      AND JBE_TIPO NOT IN ('2') )"
							
							TcSqlExec( cSQLUpd )
							TcSqlExec( "COMMIT" )
						endif 
						(cAlias2)->( dbCloseArea() )
					else    
						If JBE->( MsSeek(xFilial("JBE")+"2"+JA2->JA2_NUMRA+Substr(SE1->E1_NRDOC,1,TamSX3("JBE_CODCUR")[1])+StrZero(Val(Substr(SE1->E1_NRDOC,TamSX3("JBE_CODCUR")[1] + 1,2))-1,2)))
						    If JBE->JBE_TIPO <> "2"  
								RecLock("JBE", .F.)
								JBE->JBE_ATIVO := "1"  // Ativo
								JBE->(MsUnLock())
							EndIf
						EndIf
					endif 
				EndIf
			endif
			
			//Pesquisa o curso e periodo letivo a qual se refere o tiulo para reservar a vaga novamente para o aluno e Recalcular as vagas do curso, periodo letivo e turma
			JBE->( dbSetOrder(1) ) //JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA
			JBE->( dbSeek(xFilial("JBE")+JA2->JA2_NUMRA+Substr(SE1->E1_NRDOC,1,TamSX3("JBE_CODCUR")[1])+StrZero(Val(Substr(SE1->E1_NRDOC,TamSX3("JBE_CODCUR")[1] + 1,2)),2)))
			 
			JBM->( dbSetOrder(2) ) //JBM_FILIAL+JBM_CODIDE+JBM_TIPO+JBM_CURSO+JBM_PERLET+JBM_HABILI+JBM_TURMA
			if !JBM->( dbSeek( xFilial("JBM")+PadR(JA2->JA2_NUMRA, TamSx3("JBM_CODIDE")[1])+"2"+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+JBE->JBE_TURMA ) )
				//Recria a reserva
				JBM->(RecLock("JBM", .T.))
				JBM->JBM_FILIAL := xFilial("JBM")
				JBM->JBM_NUM    := GetSXENum("JBM", "JBM_NUM")
				JBM->JBM_TIPO   := "2"
				JBM->JBM_CODIDE := JBE->JBE_NUMRA
				JBM->JBM_DATA   := dDataBase
				JBM->JBM_CURSO  := JBE->JBE_CODCUR
				JBM->JBM_PERLET := JBE->JBE_PERLET
				JBM->JBM_HABILI := JBE->JBE_HABILI
				JBM->JBM_TURMA  := JBE->JBE_TURMA
				JBM->(MsUnLock())
				While GetSx8Len() > nSaveSx8Len
					ConfirmSX8()
				End
			endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Recalcula as vagas do curso, periodo letivo e turma³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ACM010Rec( JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_TURMA, JBE->JBE_HABILI, , , , )
		EndIf
	Endif
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AcMsmCuPadºAutor  ³Alberto Deviciente  º Data ³ 31/Ago/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se o Curso Vigente de Origem e de Destino pertencemº±±
±±º          ³ao mesmo curso padrao                                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AcMsmCuPad(cCodCurOri, cCodCurDes)
Local lRet 		:= .F.
Local cCurPad1	:= ""
Local cCurPad2	:= ""

dbSelectArea("JAH")
JAH->( dbSetOrder(1) ) //JAH_FILIAL+JAH_CODIGO
cCurPad1 := Posicione("JAH", 1, xFilial("JAH")+cCodCurOri, "JAH_CURSO")
cCurPad2 := Posicione("JAH", 1, xFilial("JAH")+cCodCurDes, "JAH_CURSO")

lRet := cCurPad1 == cCurPad2

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AcAtJC7OutºAutor  ³Alberto Deviciente  º Data ³ 01/Set/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza registros da JC7 cursado em outro curso em periodosº±±
±±º          ³anteriores ao da transferencia.                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AcAtJC7Out(cNumRa, cCodCurOri, cPerLetOri, cHabiliOri, cTurmaOri, cCodCurDes, cPerLetDes, cHabiliDes, cTurmaDes, aJBECurDes)
Local aArea 	:= GetArea()
Local cAlias 	:= GetNextAlias()
Local cQuery 	:= ""
Local nInd 		:= 0
Local nUltPer  	:= (val(cPerLetOri)-1)
Local cPer 	 	:= ""
Local cHabPer 	:= ""
Local cTurPer 	:= ""
Local nPos 		:= 0
Local lSequence := JC7->(FieldPos("JC7_SEQ")) > 0

JBE->( dbSetOrder( 1 ) )	// JBE_FILIAL + JBE_NUMRA + JBE_CODCUR + JBE_PERLET + JBE_HABILI +JBE_TURMA

for nInd:=1 to nUltPer

	cPer := StrZero(nInd,2)
	
	cHabPer := ""
	cTurPer := ""
	
	//Busca na tabela JBE a Habilitacao e a Turma correta do periodo letivo em questao
	JBE->( dbSeek(xFilial("JBE")+cNumRa+cCodCurOri+cPer) )
	
	While !JBE->(Eof()) .and. xFilial("JBE")+cNumRa+cCodCurOri+cPer == JBE->JBE_FILIAL+JBE->JBE_NUMRA+JBE->JBE_CODCUR+JBE->JBE_PERLET
		
		if JBE->JBE_ATIVO == "3" .and. JBE->JBE_DTSITU == dDataBase
			cHabPer := JBE->JBE_HABILI
			cTurPer := JBE->JBE_TURMA
			Exit
		endif
		JBE->( dbSkip() )
	end
	
	if !empty(cHabPer+cTurPer)
		cQuery := "SELECT R_E_C_N_O_ RECJC7 "
		cQuery += "  FROM "+RetSQLName("JC7")
		cQuery += " WHERE JC7_FILIAL = '"+xFilial("JC7")+"'"
		cQuery += "   AND JC7_NUMRA  = '"+cNumRa+"'"
		cQuery += "   AND JC7_CODCUR = '"+cCodCurOri+"'"
		cQuery += "   AND JC7_PERLET = '"+cPer+"'"
		cQuery += "   AND JC7_HABILI = '"+cHabPer+"'"
		cQuery += "   AND JC7_TURMA  = '"+cTurPer+"'"
		cQuery += "   AND JC7_OUTCUR <> '      ' "
		cQuery += "   AND D_E_L_E_T_ =  ' '"
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )
		
		while (cAlias)->( !EoF() )
			JC7->( dbGoTo((cAlias)->RECJC7) )
			
			nPos := Ascan(aJBECurDes, { |x| x[1]+x[2] == cCodCurDes+cPer })
			
			if nPos > 0
				RecLock("JC7", .F.)
				JC7->JC7_CODCUR := cCodCurDes
				JC7->JC7_PERLET := cPer
				JC7->JC7_HABILI := aJBECurDes[nPos,3]
				JC7->JC7_TURMA  := aJBECurDes[nPos,4]
				if JC7->JC7_CURORI == cCodCurOri
					JC7->JC7_CURORI := cCodCurDes
				endif
				if lSequence
					JC7->JC7_SEQ := aJBECurDes[nPos,5]
				endif
				JC7->( MsUnLock() )
			endif
			
			(cAlias)->( dbSkip() )
		end
		
		(cAlias)->( dbCloseArea() )
		
		dbSelectArea("JC7")
			
    endif

next nInd

RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACDifer   ºAutor  ³Fernando Amorim     º Data ³  08/04/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Responsavel de criar o processo de diferimento do aluno    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACDifer(cNumra, cCurso, cPerlet, cHabilitacao, lMatricula, lAltera, dData, lExcluiJJ6)
Local nVlrParc    	:= 0
Local nDia     		:= 0
Local nMes     		:= 0
Local nAno     		:= 0
Local nDiferim		:= 0 
Local nCont			:= 0   
Local nVlBol		:= 0
Local nVlBPro		:= 0 
Local nVlBFies		:= 0
Local nInd			:= 0
Local cQuery		:= "" 
Local nValTotCur	:= 0
Local nValDesc		:= 0 
Local nDesconto		:= 0

Default lExcluiJJ6 := .F.

if !TCCanOpen(RetSqlName("JJ6")) //Abandona a funcao caso nao existir a Implementacao de NF-e com Diferimento
	Return
endif

JBE->( DbSetorder(1) ) 

If !lExcluiJJ6 .and. JBE->(DBSeek(xFilial("JBE")+cNumra+cCurso+cPerlet+cHabilitacao)) .and. JBE->JBE_ATIVO == "1" .AND. JBE->JBE_SITUAC == "2"

	If lMatricula .or. lAltera
		JAH->( DbSetorder(1) ) 
		JAH->( DBSeek(xFilial("JAH")+cCurso ))
		If JAH->JAH_DIFER == "1"  .AND. (Val(JAH->JAH_PERDIF) > 0 .AND. !Empty(JAH->JAH_PERDIF))

	    	JB5->( DbSetorder(1) ) 
	   		JB5->( DBSeek(xFilial("JB5")+cCurso+cPerlet+cHabilitacao ))  
	   		JCC->( DbSetorder(4) ) 
	   		JCC->( DBSeek(xFilial("JCC")+JB5->JB5_CODFIN ))	
	   		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³PE para definir o dia de vencimento das parcelas de diferimento   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   		if ExistBlock( "ACDiaPDi" )
				nDia := ExecBlock( "ACDiaPDi", .F., .F., {cCurso,cPerlet,cHabilitacao}  )
   			else
		   		nDia := Day(JCC->JCC_DATA)
	   		endif
	   		 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³PE para pegar o valor de desconto global customizado do IBTA³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   		If ExistBlock( "ACValDesc" )
				nValDesc := ExecBlock( "ACValDesc", .f., .f., {cCurso,cPerlet,cHabilitacao}  )
   			Endif
   			
	   		JAR->( DbSetorder(1) ) 
	   		JAR->( DBSeek(xFilial("JAR")+cCurso+cPerlet+cHabilitacao ))
	   		
	   		JBE->( DbSetorder(1) ) 
			JBE->( DBSeek(xFilial("JBE")+cNumra+cCurso+cPerlet+cHabilitacao ))

	   		If !isInCallStack("ACAA240")
				If JBE->JBE_DTMATR > JAR->JAR_DATA1
					nMes	:= Month(JBE->JBE_DTMATR)	
					nAno	:= Year(JBE->JBE_DTMATR)
				Else
					nMes	:= Month(JAR->JAR_DATA1)	
					nAno	:= Year(JAR->JAR_DATA1)
				Endif 
			Else
				If dData > JAR->JAR_DATA1
					If dData >= JBE->JBE_DTMATR
						nMes	:= Month(dData)	
						nAno	:= Year(dData) 
					Else
						nMes	:= Month(JBE->JBE_DTMATR)	
						nAno	:= Year(JBE->JBE_DTMATR) 
					Endif
				Else
					nMes	:= Month(JAR->JAR_DATA1)	
					nAno	:= Year(JAR->JAR_DATA1)
				Endif 
			Endif
			
	   		
	   		JJ6->( DbSetorder(1) ) 
			If JJ6->( DBSeek(xFilial("JJ6")+cNumra+cCurso+cPerlet ))
		   		While JJ6->(!EOF() ) .AND. JJ6->JJ6_FILIAL + JJ6->JJ6_NUMRA + JJ6->JJ6_CURSO +JJ6->JJ6_PERLET == xFilial("JJ6")+cNumra+cCurso+cPerlet 	
			   		If !Empty(JJ6->JJ6_NOTA) .And. !Empty(JJ6->JJ6_SERIE) .And. !Empty(JJ6->JJ6_DTFAT) .And. !Empty(JJ6->JJ6_NUMPRO) 
			   			nCont++ 
				    Endif
			   		JJ6->(DbSkip())
		   		End
			Endif                                                                            
			
	   		If !isInCallStack("ACAA240")
	   			If JBE->JBE_DTMATR > JAR->JAR_DATA1 
		   		   	nDiferim := (month(JAR->JAR_DATA2) - Month(JAR->JAR_DATA1)) - (Month(JAR->JAR_DATA2) - month(JBE->JBE_DTMATR) ) - nCont
	   		 	Else
	   		 		nDiferim := 0 
	   		 	Endif	
	   		Else
	   			If dData > JAR->JAR_DATA1
		   			If dData > JBE->JBE_DTMATR
		   		   		nDiferim := (month(JAR->JAR_DATA2) - Month(JAR->JAR_DATA1)) - (Month(JAR->JAR_DATA2) - month(dData) ) - nCont
		   		 	Else
		   		 		nDiferim := (month(JAR->JAR_DATA2) - Month(JAR->JAR_DATA1)) - (Month(JAR->JAR_DATA2) - month(JBE->JBE_DTMATR) ) - nCont
		   		 	Endif 
		   		 Else
		   		 	nDiferim := 0 
	   		     Endif	
	   		Endif

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³PE para pegar o valor do curso na tabela customizada de Plano de pagamento do IBTA³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If ExistBlock( "ACValZ1" )
				nValTotCur := ExecBlock( "ACValZ1", .f., .f., {JBE->JBE_CODPLA,cCurso,cPerlet}  ) 
			Else
				//Pega o Valor total do Curso no Periodo Letivo
		        cQUERY := " SELECT SUM(VALOR) VALOR,CURSO, PERLET FROM(  "
		    	cQuery += " SELECT distinct JB5_PARCEL PARCELA, JB5_VALOR VALOR, JB5_CODCUR CURSO, JB5_PERLET PERLET " 
			    cQuery += " FROM "+RetSQLName("JB5")+" "
			    cQuery += " WHERE "
			    cQuery += "	JB5_FILIAL = '"+xFilial("JB5")+" ' "
			    cQuery += " AND JB5_CODCUR = '"+cCurso+"'"
				cQuery += " AND JB5_PERLET = '"+cPerLet+"'" 
			    cQuery += " AND D_E_L_E_T_ <> '*'  ) JB5_TOTAL "
			 	cQuery += " GROUP BY  CURSO , PERLET  "
				cQuery := ChangeQuery( cQuery )
				dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRYJB5", .F., .F. ) 
				
				nValTotCur := QRYJB5->VALOR
				
				QRYJB5->(dbCloseArea())
			Endif

	   		nVlrParc := nValTotCur / (Val(JAH->JAH_PERDIF) - nDiferim)
		   	
		   	nDesconto := (nVlrParc  * nValDesc) / 100
		   	
		    For nInd := 1 To Val(JAH->JAH_PERDIF)-nDiferim 
			   
				if nMes > 12
			   		nMes := 1
			   		nAno++
				endif
				JJ6->( DbSetorder(2) ) 
				If JJ6->( !DBSeek(xFilial("JJ6")+cNumra+cCurso+cPerlet+ AllTrim(Str(nAno))+StrZero(nMes,2)+(StrZero(nDia,2)) ))
					Reclock("JJ6",.T.)
					JJ6->JJ6_FILIAL := xFilial("JJ6")
					JJ6->JJ6_NUMRA	:= cNumra
					JJ6->JJ6_CURSO	:= cCurso
					JJ6->JJ6_PERLET	:= cPerlet
				Else
					If Empty(JJ6->JJ6_NOTA) .And. Empty(JJ6->JJ6_SERIE) .And. Empty(JJ6->JJ6_DTFAT) .And. Empty(JJ6->JJ6_NUMPRO) 
						Reclock("JJ6",.F.)
					Else
						nMes++
					    Loop
					Endif
				Endif
				
				JJ6->JJ6_VALOR	:= nVlrParc
				
		   		if nMes > 12
			   		nMes := 1
			   		nAno++
				endif
				If (nDia == 30 .Or. nDia == 29 .Or. nDia == 31) .And. nMes == 2  
					If (  mod(nAno,4) == 0 .And. mod(nAno,100) <> 0 ) .Or.  mod(nAno,400) == 0
						nDia := 29
					Else
						nDia := 28
					Endif
				Endif    
				
				If nDia == 31   
					nDia := 30
				Endif    
				
				JJ6->JJ6_VENCTO	:= cTod((StrZero(nDia,2)+"/"+StrZero(nMes,2)+"/"+AllTrim(Str(nAno))))
				nMes++ 
				
				nVlBPro :=0
			    nVlBol  :=0
				
				cQuery := " SELECT JC5_FILIAL FILIAL,JC5_NUMRA NUMRA, JC5_TIPBOL TIPBOL, JC5_DTVAl1 DTVAl1, JC5_DTVAl2 DTVAl2, JC5_VLRBOL VLRBOL, JC5_PERBOL PERBOL" 
			    cQuery += " FROM "+RetSQLName("JC5")+" JC5, "
			    cQuery += RetSQLName("JBE")+ " JBE "
			    cQuery += " WHERE    "
			    cQuery += "	JC5.JC5_FILIAL = '"+xFilial("JC5")+" ' " 
			   	cQuery += " AND	JBE.JBE_FILIAL = '"+xFilial("JBE")+" ' "
			    cQuery += " AND JC5.JC5_CURSO = JBE.JBE_CODCUR "
			    cQuery += "	AND JC5.JC5_NUMRA = '"+cNumra+" ' "  
			    cQuery += "	AND JBE.JBE_NUMRA = '"+cNumra+" ' "
			    cQuery += " AND JBE.JBE_ATIVO = '1' " 
			    cQuery += " AND JBE.JBE_SITUAC = '2' " 
			    cQuery += " AND JBE.JBE_CODCUR = '"+cCurso+" ' " 
			    cQuery += " AND JBE.JBE_PERLET = '"+cPerlet+" ' " 
			    cQuery += " AND JC5.D_E_L_E_T_ <> '*'   " 
			    cQuery += " AND JBE.D_E_L_E_T_ <> '*'   "
				cQuery := ChangeQuery( cQuery )
				dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRYJC5", .F., .F. )  
				
				While QRYJC5->( !EOF() )
			   		JC4->( DbSetorder(1) ) 
		   			JC4->( DBSeek(xFilial("JC4")+QRYJC5->TIPBOL)) 
			   		If JC4->JC4_TPCONV == "5" 
			   			If JJ6->JJ6_VENCTO > STOD(QRYJC5->DTVAl1)  .And. JJ6->JJ6_VENCTO < STOD(QRYJC5->DTVAl2) 
				   			If Empty(QRYJC5->VLRBOL)
				   				nVlBPro	+= ((nVlrParc - nVlBPro - nVlBFies - nVlBol) * QRYJC5->PERBOL)/100
				   			Else
				   				nVlBPro	+= QRYJC5->VLRBOL
				   			Endif 
				   		Endif
			   		ElseIf JC4->JC4_TPCONV == "3"  
			   			If JJ6->JJ6_VENCTO > STOD(QRYJC5->DTVAl1)  .And. JJ6->JJ6_VENCTO < STOD(QRYJC5->DTVAl2) 
				   			If Empty(QRYJC5->VLRBOL)
				   				nVlBFies	+= ((nVlrParc - nVlBPro - nVlBFies - nVlBol) * QRYJC5->PERBOL)/100
				   			Else
				   				nVlBFies	+= QRYJC5->VLRBOL
				   			Endif 
				   		Endif
			   		Else
			   			If JJ6->JJ6_VENCTO > STOD(QRYJC5->DTVAl1)  .And. JJ6->JJ6_VENCTO < STOD(QRYJC5->DTVAl2) 
				   			If Empty(QRYJC5->VLRBOL)
				   				nVlBol	+= ((nVlrParc - nVlBPro - nVlBFies - nVlBol) * QRYJC5->PERBOL)/100
				   			Else 
				   				nVlBol	+= QRYJC5->VLRBOL
				   			Endif
				   		Endif
			   		Endif	
	   
			   		QRYJC5->(DbSkip())
		   		End
		 	
		    	QRYJC5->(dbCloseArea())
		    	
				JJ6->JJ6_VLPROU	:= nVlBPro
				JJ6->JJ6_VLFIES	:= nVlBFies
			    JJ6->JJ6_VLBOL	:= nVlBol
			    JJ6->JJ6_DESCON	:= nDesconto
			
				JJ6->( msUnlock() )	
			
			Next nInd		
			
	    Endif
	
	Endif 
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Exclui registros da JJ6³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JJ6->( DbSetorder(1) ) 
	If JJ6->( DBSeek(xFilial("JJ6")+cNumra+cCurso+cPerlet ))
		While JJ6->(!EOF() ) .AND. JJ6->JJ6_FILIAL + JJ6->JJ6_NUMRA + JJ6->JJ6_CURSO +JJ6->JJ6_PERLET == xFilial("JJ6")+cNumra+cCurso+cPerlet 	
	   	    If Empty(JJ6->JJ6_NOTA) .And. Empty(JJ6->JJ6_SERIE) .And. Empty(JJ6->JJ6_DTFAT) .And. Empty(JJ6->JJ6_NUMPRO)
	   	    	RecLock( "JJ6", .F. )
				JJ6->( dbDelete() )
				JJ6->( MsUnLock() )	
		    Endif
	   		JJ6->(DbSkip())
   		End
	Endif
Endif

Return
                      

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACFuncionarioºAutor  ³Paulo Henrique  º Data ³  07/Julho/12 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Utilizado para Inicializacao da Variavel de Memoria         º±±
±±º          ³RA_ADMISSA e chamada de rotina para cadastro de funcionariosº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³  Gestao Educacional                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function ACFuncion()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()


If Type("M->RA_ADMISSA") == "U"

	M->RA_ADMISSA := CRIAVAR("RA_ADMISSA")      
	
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chamada da rotina padrao para cadastro de funcionarios³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
GPEA010()

Return 



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACNATUREZAºAutor  ³Paulo Henrique 	 º Data ³  27/07/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Utilizado para chamada da funcao FINA010                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function ACNATUREZA ()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chamada da Funcao FINA010 -  Naturazas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FINA010()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACBANCOS  ºAutor  ³Paulo Henrique 	 º Data ³  27/07/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Utilizado para chamada da funcao MATA070                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function ACBANCOS()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chamada da Funcao MATA070 -  Bancos   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MATA070()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACTRF     ºAutor  ³Paulo Henrique 	 º Data ³  27/07/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Utilizado para chamada da funcao FINA060                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function ACTRF()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()
         
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chamada da Funcao FINA060 - Transferencias³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FINA060()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACBAIXARECºAutor  ³Paulo Henrique 	 º Data ³  27/07/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Utilizado para chamada da funcao FINA070                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function ACBAIXAREC()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()
         
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chamada da Funcao FINA070 - Baixas a Receber³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FINA070()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACPLAEXCELºAutor  ³Paulo Henrique 	 º Data ³  27/07/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Utilizado para chamada da funcao APEXCEL                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function ACPLAEXCEL()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chamada da Funcao APEXCEL - Planilhas Excel ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
APEXCEL()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAXFUN   ºAutor  ³Claudinei Soares    º Data ³  02/07/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica a existencia do campo JAE_DISMES.                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAA090                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fValSx3JAE()
Local aArea		:= GetArea()
Local aSX3Area  := SX3->(GetArea())
Local lRet		:= .T.

SX3->(DbSetOrder(2))

If SX3->( dbSeek("JAE_DESCME")) .AND. !SX3->( dbSeek("JAE_DISMES"))
	lRet := .F.
EndIf

RestArea(aSX3Area)
RestArea(aArea)

Return (lRet)
