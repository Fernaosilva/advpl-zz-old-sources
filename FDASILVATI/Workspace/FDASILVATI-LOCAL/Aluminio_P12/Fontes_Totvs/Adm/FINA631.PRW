#INCLUDE "FINA631.CH"
#INCLUDE "PROTHEUS.CH"
                             
Static _lCpoEnt05 //Entidade 05
Static _lCpoEnt06 //Entidade 06
Static _lCpoEnt07 //Entidade 07
Static _lCpoEnt08 //Entidade 08
Static _lCpoEnt09 //Entidade 09
Static _cFilLog   //Filial a qual a tela foi aberta

/*
Versão MP11.
Ambos de 24/02/11 – 09:38                                                           
FINA620 – Versão 2
FINA630 – Versão 3
*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Fina631  ³ Autor ³ Claudio D. de Souza   ³ Data ³ 09/03/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetuar a transferencia/distribuição a partir das 		  ³±±
±±³          ³ solicitacoes incluidas									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Fina631()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMS                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION Fina631(aAuto,nPosArotina)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa      ³
//³ ----------- Elementos contidos por dimensao ------------     ³
//³ 1. Nome a aparecer no cabecalho                              ³
//³ 2. Nome da Rotina associada                                  ³
//³ 3. Usado pela rotina                                         ³
//³ 4. Tipo de Transa‡„o a ser efetuada                          ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
//³    2 - Simplesmente Mostra os Campos                         ³
//³    3 - Inclui registros no Bancos de Dados                   ³
//³    4 - Altera o registro corrente                            ³
//³    5 - Remove o registro corrente do Banco de Dados          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local lPanelFin := If (FindFunction("IsPanelFin"),IsPanelFin(),.F.)       
Local lRet		:= .T.
Local lDefTop := .F.


Private aRotina := MenuDef()
Private aRotAuto:= aAuto

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Vari veis para filtro do browse ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aIndexFil		:= {}	
Private bFiltraBrw
Private cFilPad		:= "E6_TIPOSOL='P'"
Private lImp  := (SuperGetMv("MV_IMPTRAN",.F.,"1") == "2" )

#IFDEF TOP
	lDefTop := !(TcSrvType() == "AS/400" .Or. TcSrvType() == "iSeries")
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de atualizacoes                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cCadastro := STR0001//"Transferência/Distribuição de Crédito"

_cFilLog := cFilAnt

lMsErroAuto := .F. // variavel interna da rotina automatica	   	

AjustaSx3("E6_FILDEB", 	{ { "X3_F3"			, "SM0" } }, { }, { },"" )
AjustaSx3("E6_HISTSOL",	{ { "X3_RELACAO"	, 'If(!INCLUI,MSMM(SE6->E6_CDHSOL),"")' } }, { }, { },"" )
AjustaSx3("E6_SITSOL", 	{ { "X3_CBOX"		, "1=Em aberto;2=Aprovada;3=Rejeitada;4=Estornada" } }, { }, { },"" )
AjustaSx3("E6_SITSOL", 	{ { "X3_CBOXSPA"	, "1=Pendiente;2=Aprobada;3=Rechazada;4=Anulada" } }, { }, { },"" )
AjustaSx3("E6_SITSOL", 	{ { "X3_CBOXENG"	, "1=Pending;2=Approved;3=Rejected;4=Reversed" } }, { }, { },"" )
 
Ctb161IniVar()

MV_PAR01 := 2
If lPanelFin
	PergInPanel("AFI631",.T.)
Else
   pergunte("AFI631",.T.)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If !lDefTop	
	bFiltraBrw := { || FilBrowse("SE6",@aIndexFil,@cFilPad) }
	dbSelectArea("SE6")
	Eval(bFiltraBrw)
Endif



DEFAULT nPosArotina := 0
If nPosArotina > 0 // Sera executada uma opcao diretamento de aRotina, sem passar pela mBrowse	
	dbSelectArea("SE6")
	bBlock := &( "{ |a,b,c,d,e| " + aRotina[ nPosArotina,2 ] + "(a,b,c,d,e) }" )
	lRet := Eval( bBlock, Alias(), (Alias())->(Recno()),nPosArotina)
Else	
	If MV_PAR01 == 1 // Apenas solicitacoes em aberto
		dbSelectArea("SE6")
		DbSetOrder(2)
		MsSeek(xFilial("SE6")+"1") // Posiciona na primeira solicitacao em aberto
		// Browse com filtro
		mBrowse(6,1,22,75,"SE6",,,,,,Fa631Leg(),"IniFimTrans","IniFimTrans",,,,,,Iif(lDefTop,cFilPad,Nil))
	Else
		// Browse sem filtro
		mBrowse(6,1,22,75,"SE6",,,,,,Fa631Leg(),,,,,,,,Iif(lDefTop,cFilPad,Nil))
	Endif	
Endif	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza o filtro MBROWSE                              		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SE6")
dbSetOrder(1) 

If !lDefTop
	EndFilBrw(cAlias,aIndexFil)
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Fa631Apv ³ Autor ³ Claudio D. de Souza   ³ Data ³ 14/03/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Aprovar solicitacoes de transferencia de debito            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Fa631Apv(cAlias,nReg,nOpc)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMS                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Fa631Apv(cAlias,nReg,nOpc)
Local lPanelFin := If (FindFunction("IsPanelFin"),IsPanelFin(),.F.)       
Local nOpcA                                                                
Local aTit := {}
Local nX
Local nAux1	:= 0
Local nAux2	:= 0
Local nSaldo
Local aAcho := {}
Local cFilSe2 := xFilial("SE2")
Local cFilOld 	:= cFilAnt // Guarda filial atual
Local cEmpOld	:= cEmpAnt		//danilo
Local cChave
Local cChave1
Local aRecno := {}
Local nY := 0
Local lParcDes	:= SE6->(FieldPos("E6_PARCDES")) > 0
Local cParcela	:= Space(TamSx3("E2_PARCELA")[1])
Local lSolicAb	:= (mv_par01==1)	// Apenas solicitacoes em aberto
Local lDtMovFin := .T.
Local lRet		:= .F.
Local cTipo 	:= ""
Local nValBx	:= 0
Local nRecFRZ	:= 0
Local cParcRec	:= Space(TamSx3("E2_PARCELA")[1])
Local cDebito	:= ""
Local cCredit	:= ""
Local cCCD		:= ""
Local cCCC		:= ""
Local cItemD	:= ""
Local cItemC	:= ""
Local cCLVLDB	:= ""
Local cCLVLCR	:= ""
Local _cEnt05D	:= "" //Entidade 05
Local _cEnt05C	:= "" //Entidade 05
Local _cEnt06D	:= "" //Entidade 06
Local _cEnt06C	:= "" //Entidade 06
Local _cEnt07D	:= "" //Entidade 07
Local _cEnt07C	:= "" //Entidade 07
Local _cEnt08D	:= "" //Entidade 08
Local _cEnt08C	:= "" //Entidade 08
Local _cEnt09D	:= "" //Entidade 09
Local _cEnt09C	:= "" //Entidade 09
Local  cQrySe6  := ""
Local  cTabTmp   := "SE6TMP"
Local aBkpSM0	:= {}
Local cQuery := ""
Local aTitBxI := {}
Local nTitBxI := 0
Local lComp    := .T.
Private lF631Auto := aRotAuto<>nil

if lF631Auto

	DbSelectArea("SE6")
	DbSetorder(3)
	If (nT := ascan(aRotAuto,{|x| x[1]='E6_NUMSOL'}) ) > 0
                                                                        
       cQrySe6 := "SELECT SE6.* FROM " + RetSqlName( "SE6" ) + " SE6 "           
		cQrySe6 += "WHERE SE6.D_E_L_E_T_<> '*' AND SE6.E6_FILORIG = '" + SE2->E2_FILORIG  
		cQrySe6 += "' AND SE6.E6_NUMSOL = '" + Padr(aRotAuto[nT,2],TamSx3('E6_NUMSOL')[1 ])  + "'  AND  SE6.E6_FILDEB = '" +  cFilAnt   + "'  " 
		
		cQrySe6 := ChangeQuery( cQrySe6 ) 
		dbUseArea( .T., "TOPCONN", Tcgenqry( , , cQrySe6 ), cTabTmp, .F., .T. )        
			
		If  (cTabTmp)->(!Eof()) 
       
        	DbSelectArea("SE6")       
			DbSetorder(3)                       
			DbSeek( (cTabTmp)->E6_FILIAL + Padr(aRotAuto[nT,2],TamSx3('E6_NUMSOL')[1]) )
                   
            while   ( (cTabTmp)->E6_FILIAL == SE6->E6_FILIAL   .And.  (cTabTmp)->E6_NUMSOL == SE6->E6_NUMSOL  )

	            if SE6->E6_FILDEB == cFilAnt   //Posiciona SE6 no registro correto
	            	Exit
	            EndIf
            	
            	SE6->(dbSkip())
            End 
            
			(cTabTmp)->(dbCloseArea())       
		Else                        
		
		    (cTabTmp)->(dbCloseArea()) 
		EndIf
			
	EndIf
Endif

// Apenas solicitacoes em aberto podem ser aprovadas.
If SE6->E6_SITSOL != "1"
	Help( ,, 'HELP',, STR0003 , 1, 0) 
	Return .F.
Endif

// Nao eh permitido aprovar transferencias de titulos solicitados para
// outra filial.
If _cFilLog <> SE6->E6_FILDEB
	Help( ,,"HELP",, STR0006 + SE6->E6_FILDEB + CHR(13)+; //"Transferência solicitada para filial: "
									STR0007 + _cFilLog, 1 , 0 )//"Filial atual: " 
	Return .F.
Endif

 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 //³ Ponto de Entrada ³
 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 If ExistBlock( "FA631APV" )

    lDtMovFin := Execblock( "FA631APV", .f., .f. )

    If !lDtMovFin
       Return .F.
    EndIf

 EndIf

DbSelectArea("SX3")
dbSetOrder(1)
MsSeek("SE6")
While ! SX3->(EOF()) .And. (SX3->X3_Arquivo == "SE6")
	If X3USO(SX3->X3_Usado) .And. cNivel >= SX3->X3_NIVEL
		// Na aprovacao, o historico da rejeicao nao deve ser apresentado
		If AllTrim(SX3->X3_CAMPO) != "E6_HISREJ"
			Aadd(aAcho, X3_CAMPO)
		Endif	
	Endif
	SX3->(dbSkip())
End

If lPanelFin
	RegToMemory(cAlias,.T.,,,FunName())                                       
   oPanelDados := FinWindow:GetVisPanel()
	oPanelDados:FreeChildren()		
   aDim := DLGinPANEL(oPanelDados)		
   nOpca := AxVisual(cAlias,nReg,nOpc,aAcho,,,,,,,.T.,,.T.,.T.,aDim)
Else
	If !lF631Auto
		nOpca := AxVisual(cAlias,nReg,nOpc,aAcho,,,,,,,,,.T.)
	Else
		If ascan(aRotAuto,{|x| x[1]='E6_NUMSOL'})>0 .and. SE6->(DbSeek(xFilial("SE6")+ Padr(aRotAuto[nT,2],TamSx3('E6_NUMSOL')[1]) ))
			RegToMemory(cAlias,.T.,,,FunName())
			nOpca := 1
		EndIf
	EndIf
Endif	

If nOpcA == 1
	
	// Filial a ser utilizada para localizar o titulo, FILIAL ORIGEM do SE6 caso o SE2
	// seja exclusivo ou xFilial se o SE2 for compartilhado
	cFilSe2 := If(!Empty(cFilSe2), SE6->E6_FILORIG,cFilSe2) 
	cChave := cFilSe2 + SE6->(E6_PREFIXO+E6_NUM+E6_PARCELA+E6_TIPO)
	SE2->(MsSeek(cChave))
	While SE2->(!Eof()) .And. SE2->(E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO) == cChave
		If SE2->E2_NUMSOL <> SE6->E6_NUMSOL	
			SE2->(DbSkip())
			Loop
		Else
			nRecNoSe2 := SE2->(Recno())
			Exit
		EndIf
	EndDo
			
	lMsErroAuto := .F. // variavel interna da rotina automatica	   	-

	If SE2->(!Eof())
		BEGIN TRANSACTION
			If RecLock("SE6",.F.)
			
				SE6->E6_SITSOL := "2" // Solicitacao aprovada
				SE6->E6_USRAPV :=	RetCodUsr() // Aprovador
				SE6->(MsUnlock())
			   
				// Baixa o titulo na filial de origem
				aTit := {}
				nAbatim := SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA, cFilSe2)
				nSaldo := (SE2->E2_SALDO - nAbatim)
				nSaldo += SE2->E2_SDACRES
				nSaldo -= SE2->E2_SDDECRE
				SE2->(MsGoTo(nRecNoSe2))
				// Primeiro adiciona os registros a serem transferidos, pois os primeiro
				// deve-se transferir o titulo principal, depois os agragados. Como os agragados podem
				// vir primeiro, entao utiliza-se uma matriz de recnos para transferir os titulos na ordem
				// em que foram incluidos, pois um abatimento nunca eh incluido primeiro que um titulo
				// principal
				// Os titulos de impostos nao se incluem nesta lista visto que os mesmos serao incluidos junto com
				// o titulo principal
				While SE2->(!Eof()) .And. SE2->(E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO) == cChave
					If SE2->E2_NUMSOL <> SE6->E6_NUMSOL	
						SE2->(DbSkip())
						Loop
					EndIf
				  	If !(SE2->E2_TIPO $ MVABATIM) .OR. ;
				  		((SE2->E2_TIPO $ MVABATIM) .AND. !(SE2->E2_TIPO $ MVIRABT+"/"+MVINABT+"/"+MVCSABT+"/"+MVCFABT+"/"+MVPIABT+"/"+MVISABT+"/"+MVFUABT))
						Aadd(aRecno, SE2->(Recno()))
					Endif
					SE2->(DbSkip())
				EndDo
				aSort(aRecno)
				//Zera valor da baixa
				nValBx := 0
				// Transfere todos os titulos agregados
				nY := 1
				
				While !lMsErroAuto .And. nY <= Len(aRecno)
					SE2->(MsGoto(aRecno[nY]))
					If SE2->E2_TIPO == SE6->E6_TIPO      // Só posiciona na filial original.
						cChave1 := "SE2"+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO+SE2->E2_FORNECE+SE2->E2_LOJA
						DbSelectArea("FRZ")
						FRZ->(dbSetOrder(1))
						FRZ->(dbSeek(cFilSe2+SubStr(cChave1+Space(TamSX3("FRZ_CHAVE")[1]),1,TamSX3("FRZ_CHAVE")[1])))
						While FRZ->(!eof()) .and. SubStr(cChave1+Space(TamSX3("FRZ_CHAVE")[1]),1,TamSX3("FRZ_CHAVE")[1]) == FRZ->FRZ_CHAVE
			                If FRZ->FRZ_TPENT == "2"
								IF SE6->E6_FILDEB+SE6->E6_CLIENTE+SE6->E6_LOJA == FRZ->FRZ_EMPDES+FRZ->FRZ_UNDDES+FRZ->FRZ_FILDES+FRZ->FRZ_CLIENT+FRZ->FRZ_LOJCLI
									Exit
								EndIf
							EndIf
							FRZ->(dbSkip())
						EndDo
					EndIf				
					aTit := {}
					For nX := 1 To SE2->(fCount())
						If !Empty(SE2->(FieldGet(nX)))
							AADD(aTit, { SE2->(FieldName(nX)), SE2->(FieldGet(nX)), NIL } )
						EndIf
					Next
					nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_FILIAL"})
					If nX > 0
						aTit[nX][2] := SE6->E6_FILDEB // Codigo da filial que recebera o titulo
					Endif

					nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_TIPO"})
					If nX > 0
						cTipo := aTit[nX][2]  //Tipo do titulo que sera incluido para verificar a parcela
					Endif 				

					nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_ORIGEM"})
					If nX > 0
						aTit[nX][2] := "FINA631"
					Endif

					If SE6->E6_TIPOPER == "D"  //Distribuição

						cDebito		:= ""
						cCredit		:= ""
						cCCD		:= ""
						cCCC		:= ""
						cItemD		:= ""
						cItemC		:= ""
						cCLVLDB		:= ""
						cCLVLCR		:= ""
						_cEnt05D	:= "" //Entidade 05
						_cEnt05C	:= "" //Entidade 05
						_cEnt06D	:= "" //Entidade 06
						_cEnt06C	:= "" //Entidade 06
						_cEnt07D	:= "" //Entidade 07
						_cEnt07C	:= "" //Entidade 07
						_cEnt08D	:= "" //Entidade 08
						_cEnt08C	:= "" //Entidade 08
						_cEnt09D	:= "" //Entidade 09
						_cEnt09C	:= "" //Entidade 09
						
						nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_FORNECE"})
						If nX > 0
							aTit[nX][2] := FRZ->FRZ_FORNEC // Codigo do cliente que recebera o titulo
						Endif
						nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_LOJA"})
						If nX > 0
							aTit[nX][2] := FRZ->FRZ_LOJFOR // Codigo da loja do cliente que recebera o titulo
						Endif

						nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_DEBITO"})
						If nX > 0
							cDebito := aTit[nX][2]
							aTit[nX][2] := FRZ->FRZ_DEBITO
						EndIf					
						nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_CREDIT"})
						If nX > 0
							cCredit := aTit[nX][2]
							aTit[nX][2] := FRZ->FRZ_CREDIT
						EndIf
						nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_CCD"})
						If nX > 0
							cCCD := aTit[nX][2]
							aTit[nX][2] := FRZ->FRZ_CCD
						EndIf					
						nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_CCC"})
						If nX > 0
							cCCC := aTit[nX][2]
							aTit[nX][2] := FRZ->FRZ_CCC
						EndIf					
						nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_ITEMD"})
						If nX > 0
							cItemD := aTit[nX][2]
							aTit[nX][2] := FRZ->FRZ_ITEMD
						EndIf					
						nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_ITEMC"})
						If nX > 0
							cItemC := aTit[nX][2]
							aTit[nX][2] := FRZ->FRZ_ITEMC
						EndIf					
						nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_CLVLDB"})
						If nX > 0
							cCLVLDB := aTit[nX][2]
							aTit[nX][2] := FRZ->FRZ_CLVLDB
						EndIf					
						nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_CLVLCR"})
						If nX > 0
							cCLVLCR := aTit[nX][2]
							aTit[nX][2] := FRZ->FRZ_CLVLCR
						EndIf						

						nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_EC05DB"})
						If nX > 0
							_cEnt05D := aTit[nX][2]
							aTit[nX][2] := FRZ->FRZ_EC05DB
						EndIf						
						nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_EC05CR"})
						If nX > 0
							_cEnt05C := aTit[nX][2]
							aTit[nX][2] := FRZ->FRZ_EC05CR
						EndIf						
						nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_EC06DB"})
						If nX > 0
							_cEnt06D := aTit[nX][2]
							aTit[nX][2] := FRZ->FRZ_EC06DB
						EndIf						
						nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_EC06CR"})
						If nX > 0
							_cEnt06C := aTit[nX][2]
							aTit[nX][2] := FRZ->FRZ_EC06CR
						EndIf						
						nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_EC07DB"})
						If nX > 0
							_cEnt07D := aTit[nX][2]
							aTit[nX][2] := FRZ->FRZ_EC07DB
						EndIf						
						nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_EC07CR"})
						If nX > 0
							_cEnt07C := aTit[nX][2]
							aTit[nX][2] := FRZ->FRZ_EC07CR
						EndIf						
						nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_EC08DB"})
						If nX > 0
							_cEnt08D := aTit[nX][2]
							aTit[nX][2] := FRZ->FRZ_EC08DB
						EndIf						
						nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_EC08CR"})
						If nX > 0
							_cEnt08C := aTit[nX][2]
							aTit[nX][2] := FRZ->FRZ_EC08CR
						EndIf						
						nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_EC09DB"})
						If nX > 0
							_cEnt09D := aTit[nX][2]
							aTit[nX][2] := FRZ->FRZ_EC09DB
						EndIf						
						nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_EC09CR"})
						If nX > 0
							_cEnt09C := aTit[nX][2]
							aTit[nX][2] := FRZ->FRZ_EC09CR
						EndIf						

					EndIf

					If SE6->E6_TIPOPER <> "D"  //Distribuição
						nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_FORNECE"})
						If nX > 0
							aTit[nX][2] := SE6->E6_CLIENTE // Codigo do fornecedor que recebera o titulo
						Endif
						nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_LOJA"})
						If nX > 0
							aTit[nX][2] := SE6->E6_LOJA // Codigo da loja do fornecedor que recebera o titulo
						Endif
						nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_NATUREZ"})
						If nX > 0
							If !(AllTrim(cTipo) $ MVTAXA+"/"+MVINSS+"/"+MVISS+"/"+MVTXA+"/"+"SES"+"/"+"INA") .And. !lImp
								aTit[nX][2] := fNatTrf( SE6->E6_FILDEB )
							Else
								aTit[nX][2] := SE2->E2_NATUREZ
							EndIf
						Endif
						nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_CODRET"})
						If nX > 0
							aTit[nX][2] := SE2->E2_CODRET
						Endif
						
						// Se a retenção do ISS: 
						// na ORIGEM for na EMISSÃO e 
						// no DESTINO for na BAIXA
						If	(SuperGetMv('MV_MRETISS',.F.,'1',SE6->E6_FILORIG) == '1') .and. ;
							(SuperGetMv('MV_MRETISS',.F.,'1',SE6->E6_FILDEB) == '2')
							
							nX		:= Ascan(aTit, {|e| AllTrim(e[1]) == "E2_ISS"})
							nAux1	:= Ascan(aTit, {|e| AllTrim(e[1]) == "E2_VALOR"})
							nAux2	:= Ascan(aTit, {|e| AllTrim(e[1]) == "E2_SALDO"})
							
							// RESTAURA o Valor do ISS ao Campo E2_VALOR  
							If (nX > 0) .and. (nAux1 > 0) .and. (nAux2 > 0) 
								aTit[nAux1][2] += aTit[nX][2]
								aTit[nAux2][2] := aTit[nAux1][2] // Atualiza o Saldo
							Endif
						EndIf

						nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_PARCIR"})
						If nX > 0
							aTit[nX][2] := ''
						Endif
						nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_PARCINS"})
						If nX > 0
							aTit[nX][2] := ''
						Endif
						nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_PARCCOF"})
						If nX > 0
							aTit[nX][2] := ''
						Endif
						nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_PARCPIS"})
						If nX > 0
							aTit[nX][2] := ''
						Endif
						nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_PARCSLL"})
						If nX > 0
							aTit[nX][2] := ''
						Endif
						nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_TITPAI"})
						If nX > 0
							aTit[nX][2] := ''
						Endif
					EndIf
					nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_MDRTISS"})
					If nX > 0
						IF Empty(aTit[nX][2])
							aTit[nX][2] := '1'
						EndIf
					Endif
					nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_TEMDOCS"})
					If nX > 0
						If(Empty(aTit[nX][2]),aTit[nX][2] := "2",aTit[nX][2]) // Forca o dirf se estiver em branco
					Endif
					nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_DIRF"})
					If nX > 0
						If(Empty(aTit[nX][2]),aTit[nX][2] := "2",aTit[nX][2]) // Forca o dirf se estiver em branco
					Endif
					nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_DESDOBR"})
					If nX > 0
						aTit[nX][2] := "N" // Forca o desdobramento como nao
					Endif
					nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_RATFIN"})
					If nX > 0
						aTit[nX][2] := "2" // Forca o rateio financeiro como nao
					Endif
					nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_NUMSOL"})
					If nX > 0
						aTit[nX][2] := "" // Limpa numero da solicitacao na filial destino (debito)
					Endif
					nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_VALOR"})
					If cTipo == SE6->E6_TIPO
						If nX > 0
							nValBx += aTit[nX][2]
						Endif
					Else // Abatimentos
						If nX > 0 .and. !FRZ->(eof())
							aTit[nX][2] := Round(aTit[nX][2]*(FRZ->FRZ_PERCEN/100),2) // Codigo da loja do cliente que recebera o titulo
							nValBx -= aTit[nX][2]
						Endif
					EndIf					
					nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_DECRESC"})
					If nX > 0
						nValBx -= aTit[nX][2]
					Endif
					nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_ACRESC"})
					If nX > 0
						nValBx += aTit[nX][2]
					Endif
					nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_MULTNAT"})
					If nX > 0 
						aTit[nX][2] := "2"
					Endif					
					nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_RATEIO"})
					If nX > 0 
						aTit[nX][2] := "N"
						IF !Empty(FRZ->FRZ_RATEIO)
							aTit[nX][2] := "S"						
						EndIf
					Endif					
					nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_ARQRAT"})
					If nX > 0
					
							aTit[nX][2] := ""						
					Endif					
					nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_MODSPB"})
					If nX > 0
						If(Empty(aTit[nX][2]),aTit[nX][2]:="1",.T.)						
					Endif					
					nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_APLVLMN"})
					If nX > 0
						If(Empty(aTit[nX][2]),aTit[nX][2]:="1",.T.)
					Endif										
					nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_PARCELA"})
					If nX > 0
						// Incrementa a parcela para que nao haja registro duplicado na filial Debito
						If cTipo $ MVABATIM
							aTit[nX][2] := cParcela
						Else
							aTit[nX][2] := SE6->E6_PARCELA
							cFilSe2 := If(!Empty(cFilSe2), SE6->E6_FILDEB ,cFilSe2) 
							cChave := cFilSe2 + SE6->(E6_PREFIXO+E6_NUM+aTit[nX][2]+cTipo)
							While SE2->(MsSeek(cChave))
								aTit[nX][2] := Soma1(aTit[nX][2])
								cChave := cFilSe2 + SE6->(E6_PREFIXO+E6_NUM+aTit[nX][2]+cTipo)
							Enddo
							cParcela := aTit[nX][2]  //Parcela do titulo Principal
						Endif
					Endif
   					SE2->(MsGoto(aRecno[nY]))//ponteiro pode ter sido desposicionado ao buscar pelas parcelas do Titulo	

					If SE6->E6_TIPOPER <> "D"  //Distribuição

						cFilSE2 := If(!Empty(cFilSE2), SE6->E6_FILORIG,cFilSE2) 
						aTitBx := {}
						// Altera para filial do titulo de origem para fazer a baixa

						//danilo
						aBkpSM0 := SM0->(GetArea())
						cFilAnt := cFilSE2
						If !Empty( cFilAnt )
 							SM0->(DbSetOrder(1))
							SM0->(DbSeek(cEmpAnt+cFilAnt))
						Else
 							SM0->(DbSetOrder(1))
							SM0->(DbSeek(cEmpAnt+SE6->E6_FILORIG))
						EndIf

						AADD(aTitBx , {"E2_PREFIXO"	, SE6->E6_PREFIXO	, NIL})
						AADD(aTitBx , {"E2_NUM"		, SE6->E6_NUM		, NIL})
						AADD(aTitBx , {"E2_PARCELA"	, SE6->E6_PARCELA	, NIL})
						AADD(aTitBx , {"E2_TIPO"		, SE6->E6_TIPO		, NIL})
						AADD(aTitBx , {"E2_FORNECE"	, SE2->E2_FORNECE	, NIL})
						AADD(aTitBx , {"E2_LOJA"		, SE2->E2_LOJA		, NIL})
						AADD(aTitBx , {"AUTMOTBX"		, "TRF"				, NIL})
						AADD(aTitBx , {"AUTDTBAIXA"	, dDataBase			, NIL})
						AADD(aTitBx , {"AUTHIST"		, STR0018 + SE6->E6_FILORIG + " p/" + SE6->E6_FILDEB,NIL}) 
						
						//Verificar titulos de impostos já gerados na filial de origem
						If lImp
							aGetRec := SE2->(getArea())
							cQuery := " SELECT E2_PREFIXO, E2_NUM, E2_PARCELA, E2_TIPO, E2_FORNECE, E2_LOJA, E2_VALOR "
							cQuery += " FROM "+RetSqlName("SE2")+" SE2 "
							cQuery += " WHERE E2_TITPAI = '"+SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA)+"' "
							cQuery += " AND E2_FILIAL = '"+SE2->E2_FILIAL+"' AND D_E_L_E_T_ <>'*'  AND E2_SALDO > 0"
							
							If Select("TSQL") > 0
								dbSelectArea("TSQL")
								DbCloseArea()
							EndIf
							dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TSQL",.F.,.T.)
							
							dbSelectArea("TSQL")
							dbGotop()
							Do While TSQL->(!Eof())
								aTitBxI := {}		
								TCSetField("TSQL", "E2_VALOR" ,"N",14,2)		
								nTitBxI += TSQL->E2_VALOR
								AADD(aTitBxI , {"E2_PREFIXO"	, TSQL->E2_PREFIXO, NIL})
								AADD(aTitBxI , {"E2_NUM"			, TSQL->E2_NUM	, NIL})
								AADD(aTitBxI , {"E2_PARCELA"	, TSQL->E2_PARCELA, NIL})
								AADD(aTitBxI , {"E2_TIPO"		, TSQL->E2_TIPO	, NIL})
								AADD(aTitBxI , {"E2_FORNECE"	, TSQL->E2_FORNECE, NIL})
								AADD(aTitBxI , {"E2_LOJA"		, TSQL->E2_LOJA	, NIL})
								AADD(aTitBxI , {"AUTMOTBX"		, "TRF"			, NIL})
								AADD(aTitBxI , {"AUTDTBAIXA"	, dDataBase		, NIL})
								AADD(aTitBxI , {"AUTHIST"		, STR0018 + SE6->E6_FILORIG + " p/" + SE6->E6_FILDEB,NIL}) 	
							
								MSExecAuto({|x, y| FINA080(x, y)}, aTitBxI, 3)			
								If lMsErroAuto
									MostraErro()
									DisarmTransaction()
									Break
								EndIf
								TSQL->(dbSkip())			
							EndDo
							dbSelectArea("TSQL")
							DbCloseArea()	
							RestArea(aGetRec)	
						EndIf
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Executa a Baixa do Titulo                                         ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

						MSExecAuto({|x, y| FINA080(x, y)}, aTitBx, 3)
						
						If lMsErroAuto
							MostraErro()
							DisarmTransaction()
							Break
						Else
							// Transfere SK1 tambem.
							If SK1->(MsSeek(xFilial("SK1")+SE6->(E6_PREFIXO+E6_NUM+E6_PARCELA+E6_TIPO)))
								RecLock("SK1")
								SK1->K1_FILIAL		:= SE6->E6_FILDEB
								SK1->K1_CLIENTE	:= SE6->E6_CLIENTE
								SK1->K1_LOJA		:= SE6->E6_LOJA
								MsUnlock()
							Endif
							//Danilo
							cFilAnt := cFilOld // Restaura filial atual	
							cEmpAnt	:= cEmpOld
							
							If Len(aBkpSM0) > 0
								RestArea(aBkpSM0)
							EndIf
							
							lRet	:= .T.
						EndIf
					EndIf
   					SE2->(MsGoto(aRecno[nY]))//ponteiro pode ter sido desposicionado ao buscar pelas parcelas do Titulo	

					//Evitar erro de registro já existente e altera a FILORIG
					cFilAnt := SE6->E6_FILDEB
					nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_FILORIG"})
					If nX > 0
						aTit[nX][2] := cFilAnt // Codigo da filial que recebera o titulo
					Endif
					
					nX := Ascan(aTit, {|e| AllTrim(e[1]) == "E2_NATUREZ"})
					If nX > 0 .And. !Empty( FWFilial("SED") )
						aTit[nX][2] := fNatNTrf( cFilAnt, aTit ) //SE2->E2_NATUREZ 
					ElseIf lImp
						aTit[nX][2] := SE2->E2_NATUREZ
					EndIf

					// Grava titulo na filial de debito destino
					MSExecAuto({|x, y, z| FINA050(x, y, z)}, aTit, 3, 3)
					
					cFilAnt := cFilOld	// Restaura filial atual

					SE2->(MsGoto(aRecno[nY]))
					If SE6->E6_TIPOPER == "D"  //Distribuição

						nRecFRZ	:= FRZ->(Recno())
						FRZ->(dbSetOrder(2))
						FRZ->(dbSeek(SE6->E6_FILORIG+SubStr(cChave1+Space(TamSX3("FRZ_CHAVE")[1]),1,TamSX3("FRZ_CHAVE")[1])))
						While FRZ->(!eof()) .and. SubStr(cChave1+Space(TamSX3("FRZ_CHAVE")[1]),1,TamSX3("FRZ_CHAVE")[1]) == FRZ->FRZ_CHAVE
			                If FRZ->FRZ_TPENT == "2"
								IF SE6->E6_FILDEB+SE6->E6_CLIENTE+SE6->E6_LOJA == FRZ->FRZ_EMPDES+FRZ->FRZ_UNDDES+FRZ->FRZ_FILDES+FRZ->FRZ_CLIENT+FRZ->FRZ_LOJCLI
									Exit
								EndIf
							EndIf
							FRZ->(dbSkip())
						EndDo

						cFilAnt := SE6->E6_FILORIG  // Altera Filial para Contas a Receber

						//Incrementa a parcela para nao existir duplicidade
						If cTipo $ MVABATIM
							cParcRec := SE1->E1_PARCELA
						Else
							cParcRec := SE6->E6_PARCELA
							cChave := SE6->E6_FILORIG+SE6->(E6_PREFIXO+E6_NUM+SE2->E2_PARCELA+cTipo)
							SE1->(dbSetOrder(1))
							While SE1->(MsSeek(cChave))
								cParcRec := Soma1(cParcRec)
								cChave := SE6->E6_FILORIG + SE6->(E6_PREFIXO+E6_NUM+cParcRec+cTipo)
							Enddo
						Endif

						aTit := {}
						AADD(aTit,  { 	"E1_FILIAL"		,xFilial("SE6")		, NIL } )
						AADD(aTit,  { 	"E1_PREFIXO"	,SE2->E2_PREFIXO	, NIL } )
						AADD(aTit,  { 	"E1_NUM"		,SE2->E2_NUM		, NIL } )
						AADD(aTit,  { 	"E1_PARCELA"	,cParcRec			, NIL } )
						AADD(aTit,  { 	"E1_TIPO"		,SE2->E2_TIPO		, NIL } )
						AADD(aTit,  { 	"E1_NATUREZ"	,SE2->E2_NATUREZ	, NIL } )
						AADD(aTit,  { 	"E1_CLIENTE"	,FRZ->FRZ_CLIENT	, NIL } )
						AADD(aTit,  { 	"E1_LOJA"		,FRZ->FRZ_LOJCLI	, NIL } )
						AADD(aTit,  { 	"E1_EMISSAO"	,SE2->E2_EMISSAO	, NIL } )
						AADD(aTit,  { 	"E1_VENCTO"		,SE2->E2_VENCTO		, NIL } )
						AADD(aTit,  { 	"E1_VALOR"		,SE2->E2_VALOR		, NIL } )
						AADD(aTit,  { 	"E1_CREDIT"		,cDebito			, NIL } )
						AADD(aTit,  { 	"E1_DEBITO"		,cCredit			, NIL } )
						AADD(aTit,  { 	"E1_CCC"		,cCCD				, NIL } )
						AADD(aTit,  { 	"E1_CCD"		,cCCC				, NIL } )
						AADD(aTit,  { 	"E1_ITEMC"		,cItemD				, NIL } )
						AADD(aTit,  { 	"E1_ITEMD"		,cItemC				, NIL } )
						AADD(aTit,  { 	"E1_CLVLCR"		,cCLVLDB			, NIL } )
						AADD(aTit,  { 	"E1_CLVLDB"		,cCLVLCR			, NIL } )
						If _lCpoEnt05
							AADD(aTit,  { 	"E1_EC05DB"		,_cEnt05D			, NIL } )
							AADD(aTit,  { 	"E1_EC05CR"		,_cEnt05C			, NIL } )
						EndIf
						If _lCpoEnt06
							AADD(aTit,  { 	"E1_EC06DB"		,_cEnt06D			, NIL } )
							AADD(aTit,  { 	"E1_EC06CR"		,_cEnt06C			, NIL } )
						EndIf
						If _lCpoEnt07
							AADD(aTit,  { 	"E1_EC07DB"		,_cEnt07D			, NIL } )
							AADD(aTit,  { 	"E1_EC07CR"		,_cEnt07C			, NIL } )
						EndIf
						If _lCpoEnt08
							AADD(aTit,  { 	"E1_EC08DB"		,_cEnt08D			, NIL } )
							AADD(aTit,  { 	"E1_EC08CR"		,_cEnt08C			, NIL } )
						EndIf
						If _lCpoEnt09
							AADD(aTit,  { 	"E1_EC09DB"		,_cEnt09D			, NIL } )
							AADD(aTit,  { 	"E1_EC09CR"		,_cEnt09C			, NIL } )
						EndIf

						// Grava titulo na filial de debito destino
						MSExecAuto({|x, y| FINA040(x, y)}, aTit, 3)
						
						cFilAnt := SE6->E6_FILDEB // Volta filial Contas a Pagar 
						FRZ->(dbGoTo(nRecFRZ))
					Else
						cParcRec := SE6->E6_PARCELA
					EndIf	
					nY ++
				End	
				
				If lMsErroAuto
					if !IsBlind()
						MostraErro()
					EndIf
					DisarmTransaction()
					Break
				Else	
					If lParcDes
						SE6->(RecLock("SE6"))
						SE6->E6_PARCDES := cParcRec						
						SE6->(MSUnlock())
					Endif						

				Endif	
			Endif
		END TRANSACTION	
	Endif	
Endif
//Danilo
cFilAnt := cFilOld	// Restaura filial atual
cEmpAnt := cEmpOld
If Len(aBkpSM0) > 0
	RestArea(aBkpSM0)
EndIf

If lSolicAb 		// Apenas solicitacoes em aberto
	SE6->(DbSetOrder(2))
	SE6->(MsSeek(xFilial("SE6")+"1")) // Posiciona na primeira solicitacao em aberto
EndIf
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Fa631Rej ³ Autor ³ Claudio D. de Souza   ³ Data ³ 26/03/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rejeitar solicitacoes de transferencia de debito           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Fa631Rej(cAlias,nReg,nOpc)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMS                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Fa631Rej(cAlias,nReg,nOpc)
Local nOpcA
Local aAcho := {}
Local aArea := GetArea()
Local cFilSE2 := xFilial("SE2")
Local lDtMovFin := .T.
PRIVATE aMemos // Campos memos virtuais, utilizada na AxAltera.

// Apenas solicitacoes em aberto podem ser rejeitadas.
If SE6->E6_SITSOL != "1"
	Help(,,"HELP",,STR0019,1,0) // Apenas solicitacoes em aberto podem ser rejeitadas.
	Return
Endif

// Nao eh permitido rejeitar transferencias de titulos solicitados para
// outra filial.
If _cFilLog <> SE6->E6_FILDEB
	Help(,,"HELP",,	STR0006 + SE6->E6_FILDEB + CHR(13)+; //"Transferência solicitada para filial: "
									STR0007 + _cFilLog, 1 , 0 ) //"Filial atual: "
	Return
Endif

 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 //³ Ponto de Entrada ³
 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 If ExistBlock( "FA631REJ" )

    lDtMovFin := Execblock( "FA631REJ", .f., .f. )

    If !lDtMovFin
       Return
    EndIf

 EndIf

DbSelectArea("SX3")
dbSetOrder(1)
MsSeek("SE6")
While ! SX3->(EOF()) .And. (SX3->X3_Arquivo == "SE6")
	If X3USO(SX3->X3_Usado) .And. cNivel >= SX3->X3_NIVEL
		// Na rejeicao, o historico da solicitacao nao deve ser apresentado
		If AllTrim(SX3->X3_CAMPO) != "E6_HISTSOL"
			Aadd(aAcho, X3_CAMPO)
		Endif	
	Endif
	SX3->(dbSkip())
End
aMemos := {{"E6_CDHREJ","E6_HISREJ"}}

If IsPanelFin() 
	dbSelectArea("SET")
	RegToMemory("SET",.T.,,,FunName())                                       
	oPanelDados := FinWindow:GetVisPanel()	
	oPanelDados:FreeChildren()
	aDim := DLGinPANEL(oPanelDados)
	Altera := .T.			
	nOpca := AxAltera(cAlias,nReg,nOpc,aAcho,{"E6_HISREJ"},,,,,,,,,,,,.T.,oPanelDados,aDim,FinWindow)		
Else
	nOpca := AxAltera(cAlias,nReg,nOpc,aAcho,{"E6_HISREJ"})
Endif	

If nOpcA == 1
	BEGIN TRANSACTION
		If RecLock("SE6",.F.)
			SE6->E6_SITSOL := "3" // Solicitacao rejeitada
			SE6->E6_USRAPV :=	RetCodUsr() // Rejeitado por
			// Filial a ser utilizada para localizar o titulo, FILIAL ORIGEM do SE6 caso o SE2
			// seja exclusivo ou xFilial se o SE2 for compartilhado
			cFilSE2 := If(!Empty(cFilSE2), SE6->E6_FILORIG,cFilSE2) 
			aGetRec := SE2->(getArea())
			cQuery:= " SELECT R_E_C_N_O_ FROM "+RetSqlName("SE2")+" SE2 " 
			cQuery+= " WHERE D_E_L_E_T_ <>'*' AND E2_FILIAL = '"+cFilSE2+"' "
			cQuery+= " AND E2_PREFIXO ='"+SE6->E6_PREFIXO+"' AND E2_NUM='"+SE6->E6_NUM+"' AND "
			cQuery+= " E2_NUMSOL='"+SE6->E6_NUMSOL+"'"
			
			If Select("TSQL") > 0
				dbSelectArea("TSQL")
				DbCloseArea()
			EndIf
			dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TSQL",.F.,.T.)
			dbSelectArea("SE2")			
			dbSelectArea("TSQL")
			dbGotop()
			Do While TSQL->(!Eof())
				TCSetField("TSQL", "R_E_C_N_O_" ,"N",14,0)
				SE2->(DbGoTo(TSQL->R_E_C_N_O_))
				Reclock("SE2", .F.)
				SE2->E2_NUMSOL		:= ""
				SE2->(MsUnlock())
				TSQL->(dbSkip())
			Enddo				
			SE6->(MsUnlock())
			If Select("TSQL") > 0
				dbSelectArea("TSQL")
				DbCloseArea()
			EndIf
			RestArea(aGetRec)
		Endif
	END TRANSACTION	
Endif
RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Fa631Exc ³ Autor ³ Claudio D. de Souza   ³ Data ³ 27/03/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Excluir solicitacoes de transferencia de debito em aberto  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Fa631Exc(cAlias,nReg,nOpc)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMS                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Fa631Exc(cAlias,nReg,nOpc)
Local lPanelFin := If (FindFunction("IsPanelFin"),IsPanelFin(),.F.)       
Local aAcho := {}
Local cFilSE2 := xFilial("SE2")
Local cFilSE1 := xFilial("SE1")
Local cFilSe5 := xFilial("SE5")
Local lParcDes := SE6->(FieldPos("E6_PARCDES")) > 0
Local nX := 0
Local lRet := .T.
Local cFilAtu := cFilAnt
Local lBaixaTRF := .F.
Local nOpca := 0              
Local nCampos := (cAlias)->(FCount())

PRIVATE aMemos // Campos memos virtuais, utilizada na AxDeleta para excluir campos
					// memo.
Private lF631Auto := aRotAuto<>nil

if lF631Auto

	DbSelectArea("SE6")
	DbSetorder(3)
	If (nT := ascan(aRotAuto,{|x| x[1]='E6_NUMSOL'}) ) > 0
		If !DbSeek(xFilial("SE6")+ Padr(aRotAuto[nT,2],TamSx3('E6_NUMSOL')[1 ]) )
			lRet := .F.
		EndIf
	EndIf

Endif


DbSelectArea("SX3")
dbSetOrder(1)
MsSeek("SE6")
While ! SX3->(EOF()) .And. (SX3->X3_Arquivo == "SE6")
	If X3USO(SX3->X3_Usado) .And. cNivel >= SX3->X3_NIVEL
		// Na aprovacao, o historico da rejeicao nao deve ser apresentado
		If AllTrim(SX3->X3_CAMPO) != "E6_HISREJ"
			Aadd(aAcho, X3_CAMPO)
		Endif	
	Endif
	SX3->(dbSkip())
End

lMsErroAuto := .F. // variavel interna da rotina automatica	   	

//So processa o estorno se houver o campo E6_PARCORI na base
If nOpc == 6 .and. !lParcDes
	MSGALERT(STR0008) 
   lRet := .F.
Endif

// Apenas solicitacoes em aberto podem ser excluidas.
If lRet .and. (nOpc == 5 .and. SE6->E6_SITSOL != "1") 
	Help( ,, 'HELP',, STR0009 , 1, 0)
   lRet := .F.
ElseIf lRet .and. (nOpc == 6 .and. SE6->E6_SITSOL != "2")
	Help( ,, 'HELP',, STR0010 , 1, 0)
   lRet := .F.
Endif

//Ponto de entrada para permitir ou nao que determinado usuario efetue esta operacao (estorno)
If lRet .and. nOpc == 6 .and. ExistBlock("FA631EST")
	lRet := ExecBlock("FA631EST",.F.,.F.)
Endif

If lRet
	aMemos := {	{"E6_CDHSOL","E6_HISTSOL"},;
					{"E6_CDHREJ","E6_HISREJ"}}
	
	If lF631Auto
		nOpca := 2
	ElseIf  lRet .and. nOpc == 5  //Exclusao
		If lPanelFin		
			RegToMemory(cAlias,.T.,,,FunName())                                       
		   oPanelDados := FinWindow:GetVisPanel()
			oPanelDados:FreeChildren()		
		   aDim := DLGinPANEL(oPanelDados)		
			nOpca := AxDeleta(cAlias,nReg,nOpc,,,,,,,,aAcho,.T.,oPanelDados,aDim)		
		Else		
			nOpca := AxDeleta(cAlias,nReg,nOpc)
		Endif			
		
	ElseIf  lRet          //Estorno
		bCampo := {|nCPO| (cAlias)->(Field(nCPO)) }
		FOR nX := 1 TO nCampos
			M->&(EVAL(bCampo,nX)) := (cAlias)->(FieldGet(nX))
		NEXT i
		DEFINE MSDIALOG oDlg TITLE STR0011 FROM 9,0 TO 28,80 OF oMainWnd 
		EnChoice( cAlias, nReg, nOpc, ,"AC", "Quanto ao Estorno") 
		ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nOpca := 2,oDlg:End()},{|| nOpca := 1,oDlg:End()}) CENTERED
	Endif
	
	If nOpca == 2
		BEGIN TRANSACTION

		If nOpc == 5
			SE2->(DbSetOrder(1))
		  	// Filial a ser utilizada para localizar o titulo, FILIAL ORIGEM do SE6 caso o SE2
			// seja exclusivo ou xFilial se o SE2 for compartilhado
			cFilSE2 := If(!Empty(cFilSE2), SE6->E6_FILORIG,cFilSE2) 
			aGetRec := getArea()
			cQuery:= " SELECT R_E_C_N_O_ FROM "+RetSqlName("SE2")+" SE2 " 
			cQuery+= " WHERE D_E_L_E_T_ <>'*' AND E2_FILIAL = '"+cFilSE2+"' "
			cQuery+= " AND E2_PREFIXO ='"+SE6->E6_PREFIXO+"' AND E2_NUM='"+SE6->E6_NUM+"' AND "
			cQuery+= " E2_NUMSOL='"+SE6->E6_NUMSOL+"'"
			
			If Select("TSQL") > 0
				dbSelectArea("TSQL")
				DbCloseArea()
			EndIf
			dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TSQL",.F.,.T.)
			dbSelectArea("SE2")			
			dbSelectArea("TSQL")
			dbGotop()
			Do While TSQL->(!Eof())
				TCSetField("TSQL", "R_E_C_N_O_" ,"N",14,0)
				SE2->(DbGoTo(TSQL->R_E_C_N_O_))
				RecLock("SE2",.F.)
				SE2->E2_NUMSOL := " " // Limpa o numero para que ele seja possivel nova solicitacao de transferencia
				If SE6->E6_TIPOPER == "D"
					SE2->E2_RATFIN := "2"
				EndIf 
				SE2->(MsUnlock())
				
				TSQL->(dbSkip())
			Enddo				
			SE6->(MsUnlock())
			If Select("TSQL") > 0
				dbSelectArea("TSQL")
				DbCloseArea()
			EndIf
			RestArea(aGetRec)

		ElseIf RecLock("SE6",.F.)

			SE2->(DbSetOrder(1))
		  	// Filial a ser utilizada para localizar o titulo, FILIAL ORIGEM do SE6 caso o SE2
			// seja exclusivo ou xFilial se o SE2 for compartilhado
			cQuery := "SELECT COUNT(E6_NUMSOL) CAPROV FROM " + RetSqlName( "SE6" ) + " "
			cQuery += "WHERE D_E_L_E_T_<>'*' AND E6_SITSOL = '2' "
			cQuery += "AND E6_NUMSOL='" + SE6->E6_NUMSOL + "' "
		
			cQuery := ChangeQuery( cQuery ) 
			dbUseArea( .t., "TOPCONN", Tcgenqry( , , cQuery ), "TMPSE6", .F., .T. )
			TMPSE6->(dbGoTop())
			If TMPSE6->CAPROV == 1
				cFilSE2 := If(!Empty(cFilSE2), SE6->E6_FILORIG,cFilSE2) 
				SE2->(MsSeek(cFilSE2+SE6->(E6_PREFIXO+E6_NUM+E6_PARCELA+E6_TIPO)))
				While SE2->(!Eof()) .And. SE2->(E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO) == (cFilSE2+SE6->(E6_PREFIXO+E6_NUM+E6_PARCELA+E6_TIPO))
					If SE2->E2_NUMSOL <> SE6->E6_NUMSOL	
						SE2->(DbSkip())
						Loop
					Else
						RecLock("SE2",.F.)
							SE2->E2_NUMSOL := " " // Limpa o numero para que ele seja possivel nova solicitacao de transferencia
							If SE6->E6_TIPOPER == "D"
								SE2->E2_RATFIN := "2"
							EndIf 
						SE2->(MsUnlock())
						Exit
					EndIf
				EndDo
			EndIf
			dbSelectArea("TMPSE6")
			dbCloseArea()
			//Cancela a baixa por TRF na filial origem
			If SE6->E6_TIPOPER == "T"
				SE5->(dbSelectArea("SE5"))
				SE5->(dbSetOrder(7)) //		E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA
				cFilSe5 := If(!Empty(cFilSe5), SE6->E6_FILORIG,cFilSe5) 
				cFilAtu := cFilAnt
				cFilAnt := cFilSe5

				lBaixaTRF := .F.
				
				If SE5->(MsSeek(cFilSe5+SE6->(E6_PREFIXO+E6_NUM+E6_PARCELA+E6_TIPO)))
					cKeySe5 := SE5->(E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO)
					While SE5->(!EOF()) .AND. cKeySe5 == SE5->(E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO)
						If SE5->(E5_CLIFOR+E5_LOJA) == SE2->(E2_FORNECE+E2_LOJA)
							If SE5->E5_MOTBX == "TRF" .AND. SE5->E5_SITUACA != 'C'
								lBaixaTRF := .T.
								Exit
				            Endif
				    	EndIf
		     			SE5->(dbSkip())
		     		Enddo
	
					If lBaixaTRF
						//Cancelo Baixa Titulos a Pagar
						cFilAnt := SE6->E6_FILORIG
						If lImp
							aGetImp := SE2->(GetArea())
							cQuery := " SELECT E2_PREFIXO, E2_NUM, E2_PARCELA, E2_TIPO, E2_FORNECE, E2_LOJA, E2_VALOR "
							cQuery += " FROM "+RetSqlName("SE2")+" SE2 "
							cQuery += " WHERE E2_TITPAI = '"+SE6->(E6_PREFIXO+E6_NUM+E6_PARCELA+E6_TIPO)+SE2->(E2_FORNECE+E2_LOJA)+"' "
							cQuery += " AND E2_FILIAL = '"+SE6->E6_FILORIG+"' AND D_E_L_E_T_ <>'*' AND E2_SALDO = 0"
						
							If Select("TSQL") > 0
								dbSelectArea("TSQL")
								DbCloseArea()
							EndIf
							dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TSQL",.F.,.T.)
							
							dbSelectArea("TSQL")
							dbGotop()
							Do While TSQL->(!Eof())
								aTitBxI := {}		
								AADD(aTitBxI , {"E2_PREFIXO"	, TSQL->E2_PREFIXO, NIL})
								AADD(aTitBxI , {"E2_NUM"			, TSQL->E2_NUM	, NIL})
								AADD(aTitBxI , {"E2_PARCELA"	, TSQL->E2_PARCELA, NIL})
								AADD(aTitBxI , {"E2_TIPO"		, TSQL->E2_TIPO	, NIL})
								AADD(aTitBxI , {"E2_FORNECE"	, TSQL->E2_FORNECE, NIL})
								AADD(aTitBxI , {"E2_LOJA"		, TSQL->E2_LOJA	, NIL})
								
								MSExecAuto({|x, y| FINA080(x, y)}, aTitBxI, 5)
								If lMsErroAuto
									MostraErro()
									DisarmTransaction()
									Break
								EndIf
								TSQL->(dbSkip())			
							EndDo
							dbSelectArea("TSQL")
							DbCloseArea()	
							RestArea(aGetImp)	
						EndIf
						
						_aTit := {}
						AADD(_aTit , {"E2_PREFIXO"	,SE6->E6_PREFIXO	,NIL})
						AADD(_aTit , {"E2_NUM"		,SE6->E6_NUM		,NIL})
						AADD(_aTit , {"E2_PARCELA"	,SE6->E6_PARCELA	,NIL})
						AADD(_aTit , {"E2_TIPO"  	,SE6->E6_TIPO		,NIL})
						AADD(_aTit , {"E2_FORNECE"	,SE2->E2_FORNECE	,NIL})
						AADD(_aTit , {"E2_LOJA"  	,SE2->E2_LOJA		,NIL})
		
						MSExecAuto({|x, y| FINA080(x, y)}, _aTit, 5)
						cFilAnt := cFilSe5
	
						If  lMsErroAuto
							lRet	:= .F.
							If !IsBlind()
								MOSTRAERRO() // Sempre que o micro comeca a apitar esta ocorrendo um erro desta forma
							EndIf
							DisarmTransaction()
							Break
						Else
		
							// Exclui o registro gerado pela transferencia original na filial destino (debito)
							cFilSE2 := If(!Empty(cFilSE2), SE6->E6_FILDEB,cFilSE2) 
							cFilAnt := cFilSE2
							
							SE2->(DbSetOrder(1))
							If SE2->(MsSeek(cFilSE2+SE6->(E6_PREFIXO+E6_NUM+E6_PARCDES+E6_TIPO)))
								_aTit := {}
								AADD(_aTit , {"E2_PREFIXO"	,SE6->E6_PREFIXO	,NIL})
								AADD(_aTit , {"E2_NUM"		,SE6->E6_NUM		,NIL})
								AADD(_aTit , {"E2_PARCELA"	,SE6->E6_PARCDES	,NIL})
								AADD(_aTit , {"E2_TIPO"  	,SE6->E6_TIPO		,NIL})
								AADD(_aTit , {"E2_FORNECE"	,SE6->E6_CLIENTE	,NIL})
								AADD(_aTit , {"E2_LOJA"  	,SE6->E6_LOJA		,NIL})
			
								cFilAnt := SE6->E6_FILDEB
								MSExecAuto({|x, y, z| FINA050(x, y, z)}, _aTit, 5, 5)
								cFilAnt := cFilSE2
	
								If  lMsErroAuto
									lRet := .F.
									If !IsBlind()
										MOSTRAERRO() // Sempre que o micro comeca a apitar esta ocorrendo um erro desta forma
									EndIf
									DisarmTransaction()
									Break
								Else
									Reclock("SE6",.f.)
									SE6->E6_SITSOL := "4" // Solicitacao estornada
									SE6->E6_USRAPV :=	RetCodUsr() // Rejeitado por
									SE6->(MSUNLOCK())
								EndiF
						   Endif
						Endif
					Endif					
				Endif
			Else
				dbSelectArea("SE1")
				dbSetOrder(1) 
				cFilSe1 := If(!Empty(cFilSe1), SE6->E6_FILORIG,cFilSe1) 
				cFilAtu := cFilAnt
				cFilAnt := cFilSe1
				lBaixaTRF := .F.

				If SE1->(MsSeek(cFilSe1+SE6->(E6_PREFIXO+E6_NUM+E6_PARCDES+E6_TIPO)))
					lBaixaTRF := .T.
	
					If lBaixaTRF
						//Cancelo O Titulo a Receber
						_aTit := {}
						AADD(_aTit , {"E1_PREFIXO"	,SE1->E1_PREFIXO	,NIL})
						AADD(_aTit , {"E1_NUM"		,SE1->E1_NUM		,NIL})
						AADD(_aTit , {"E1_PARCELA"	,SE1->E1_PARCELA	,NIL})
						AADD(_aTit , {"E1_TIPO"  	,SE1->E1_TIPO		,NIL})
						AADD(_aTit , {"E1_CLIENTE"	,SE1->E1_CLIENTE	,NIL})
						AADD(_aTit , {"E1_LOJA"  	,SE1->E1_LOJA		,NIL})
	
						cFilAnt := SE6->E6_FILORIG
						MSExecAuto({|x, y| FINA040(x, y)}, _aTit, 5)
						cFilAnt := cFilSe1

						If  lMsErroAuto
							lRet := .F.
							If !IsBlind()
								MOSTRAERRO() // Sempre que o micro comeca a apitar esta ocorrendo um erro desta forma
							EndIf
							DisarmTransaction()
							Break
						Else
							// Exclui o registro gerado pela transferencia original na filial destino (debito)
							cFilSE2 := If(!Empty(cFilSE2), SE6->E6_FILDEB,cFilSE2) 
							cFilAnt := cFilSE2
							
							SE2->(DbSetOrder(1))

							If SE2->(MsSeek(cFilSE2+SE6->(E6_PREFIXO+E6_NUM+E6_PARCELA+E6_TIPO)))
								_aTit := {}
								AADD(_aTit , {"E2_PREFIXO"	,SE2->E2_PREFIXO	,NIL})
								AADD(_aTit , {"E2_NUM"		,SE2->E2_NUM		,NIL})
								AADD(_aTit , {"E2_PARCELA"	,SE2->E2_PARCELA	,NIL})
								AADD(_aTit , {"E2_TIPO"  	,SE2->E2_TIPO		,NIL})
								AADD(_aTit , {"E2_FORNECE"	,SE2->E2_FORNECE	,NIL})
								AADD(_aTit , {"E2_LOJA"  	,SE2->E2_LOJA		,NIL})

								cFilAnt := SE6->E6_FILDEB
								MSExecAuto({|x, y, z| FINA050(x, y, Z)}, _aTit, 5 , 5)
								cFilAnt := cFilSE2 
	
								If  lMsErroAuto
									lRet := .F.
									If !IsBlind()
										MOSTRAERRO() // Sempre que o micro comeca a apitar esta ocorrendo um erro desta forma
									EndIf
									DisarmTransaction()
									Break
								Else
									Reclock("SE6",.f.)
									SE6->E6_SITSOL := "4" // Solicitacao estornada
									SE6->E6_USRAPV :=	RetCodUsr() // Rejeitado por
									SE6->(MSUNLOCK())
								EndiF
						   Endif
						Endif
					Endif					
                EndIf
			EndIf	
			cFilAnt := cFilAtu

		Endif
		
		END TRANSACTION
	Endif
Endif

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Fa631Pes ³ Autor ³ Claudio D. de Souza   ³ Data ³ 27/03/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Pesquisa com filtro                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Fa631Pes( )                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA631 / TMS                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Fa631Pes
Local nRecNo := RecNo()
AxPesqui()
DbSetOrder(2)
If Eof() // Se estiver fora do filtro, posiciona no registro anterior antes da pesquisa
	Help(" ",1,"CPOFILTER")
	DbGoto(nRecNo)
Endif
Return


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Fa631Leg    ³ Autor ³ Claudio D. de Souza ³ Data ³ 27.03.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria uma janela contendo a legenda da mBrowse ou retorna a ³±±
±±³          ³ para o BROWSE                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA631                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Fa631Leg(nReg)

Local aLegenda := { 	{"BR_VERDE", STR0013 },;  //"Solicitação em aberto"
							{"BR_AZUL",STR0014 },;  //"Solicitação aprovada"
							{"BR_VERMELHO", STR0015 },; //"Solicitação rejeitada"
							{"BR_PRETO", STR0016 } } //"Transferência estornada"
Local uRetorno := .T.

If nReg = Nil	// Chamada direta da funcao onde nao passa, via menu Recno eh passado
	uRetorno := {}
	Aadd(uRetorno, { "E6_SITSOL == '1'"	, aLegenda[1][1] } )
	Aadd(uRetorno, { "E6_SITSOL == '2'"	, aLegenda[2][1] } )
	Aadd(uRetorno, { "E6_SITSOL == '3'"	, aLegenda[3][1] } )
	Aadd(uRetorno, { "E6_SITSOL == '4'"	, aLegenda[4][1] } )	
Else
	BrwLegenda(cCadastro, STR0017 ,aLegenda) // "Legenda"
Endif

Return uRetorno


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AjustaSX3    ³ Autor ³ Wagner Mobile Costa	³ Data ³ 21/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajusta campos do SX3 caso a condicao seja estabelecida         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AjustaSx3( cCampo, cCombPor, cCombSpa, cCombEng, cCondicao )    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      	   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINA631                                                   	   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Campo para correcao do combo                       	   ³±±
±±³          ³ ExpA1 = Novo conteudo do combo em portugues                	   ³±±
±±³          ³ ExpA2 = Novo conteudo do combo em espanhol                 	   ³±±
±±³          ³ ExpA3 = Novo conteudo do combo em ingles                   	   ³±±
±±³          ³ ExpC2 = String que deve conter para atualizacao ser executada  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function AjustaSx3(cCampo, aCpoPor, aCpoSpa, aCpoEng, cCondicao)

Local aArea := GetArea(), nIndice

If ValType(aCpoPor) = "C"		// A variavel pode ser passada tambem como string
	aCpoPor := { { "X3_CBOX", aCpoPor } }		// Pois eh convertida para matriz
	aCpoSpa := { { "X3_CBOXSPA", aCpoSpa } }
	aCpoEng := { { "X3_CBOXENG", aCpoEng } }
Endif

DbSelectArea("SX3")
DbSetOrder(2)
MsSeek(cCampo)

If ! cCondicao $ AllTrim(&(aCpoPor[1][1]))
	RecLock("SX3", .F.)
	For nIndice := 1 To Len(aCpoPor)
		Replace &(aCpoPor[nIndice][1]) With aCpoPor[nIndice][2]
	Next
	For nIndice := 1 To Len(aCpoSpa)
		Replace &(aCpoSpa[nIndice][1]) With aCpoSpa[nIndice][2]
	Next
	For nIndice := 1 To Len(aCpoEng)
		Replace &(aCpoEng[nIndice][1]) With aCpoEng[nIndice][2]
	Next
	MsUnLock()
Endif

RestArea(aArea)

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Ana Paula N. Silva     ³ Data ³28/11/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados     ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()
Local aRotina	:=	{{STR0020	,"Fa631Pes", 0 , 1,,.F.},; //"Pesquisar"
                   	 {STR0021	,"AxVisual", 0 , 2},;      //"Visualizar"
                   	 {STR0022	,"Fa631Apv", 0 , 2},;      //"Aprovar"
                   	 {STR0023	,"Fa631Rej", 0 , 4},;  	   //"Rejeitar"
					 {STR0024	,"Fa631Exc", 0 , 5},;      //"Excluir"
					 {STR0025	,"Fa631Exc", 0 , 6},;      //"Estornar"
					 {STR0017	,"Fa631Leg", 0 , 5, ,.F.}} //"Legenda"
Return(aRotina)
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FinA631T   ³ Autor ³ Marcelo Celi Marques ³ Data ³ 04.04.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada semi-automatica utilizado pelo gestor financeiro   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA631                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FinA631T(aParam)
	cRotinaExec := "FINA631"
	ReCreateBrow("SE6",FinWindow)      		
	FinA631(aParam[1])         
	ReCreateBrow("SE6",FinWindow)      	

	dbSelectArea("SE6")
	
	INCLUI := .F.
	ALTERA := .F.
	
Return .T.
                                                               
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ctb161IniVar  ºAutor  ³Microsiga       º Data ³  18/05/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Analise da existência dos campos das novas entidades       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ctb161IniVar()

Local aSaveArea := GetArea()

dbSelectArea("SE2")

If _lCpoEnt05 == Nil
	_lCpoEnt05 := SE2->(FieldPos("E2_EC05DB")>0 .And. FieldPos("E2_EC05CR")>0)
EndIf
     
If _lCpoEnt06 == Nil
	_lCpoEnt06 := SE2->(FieldPos("E2_EC06DB")>0 .And. FieldPos("E2_EC06CR")>0)
EndIf

If _lCpoEnt07 == Nil
	_lCpoEnt07 := SE2->(FieldPos("E2_EC07DB")>0 .And. FieldPos("E2_EC07CR")>0)
EndIf

If _lCpoEnt08 == Nil
	_lCpoEnt08 := SE2->(FieldPos("E2_EC08DB")>0 .And. FieldPos("E2_EC08CR")>0)
EndIf

If _lCpoEnt09 == Nil
	_lCpoEnt09 := SE2->(FieldPos("E2_EC09DB")>0 .And. FieldPos("E2_EC09CR")>0)
EndIf

RestArea(aSaveArea)

Return
//--------------------------------------------------------------------------------------------------------
/*/ {Protheus.doc} fNatTrf
Compatibilizacao dos parametros MV_NATTRFF
            
@author Andre Lago
@version P11
@since 14/11/2012
@return Nil
@obs.
@sample 
/*/

Static Function fNatTrf(cFilTransf)

Local aArea     := GetArea()
Local cContOrig := "TRF"
Local cVar		  := ""

Default cFilTransf := cFilAnt

dbSelectArea("SX6")
If !GetMV("MV_NATTRFF",.T.)
	RecLock( "SX6",.T. )
	SX6->X6_FIL     := xFilial( "SX6" , cFilTransf )
	SX6->X6_VAR     := "MV_NATTRFF"
	SX6->X6_TIPO    := "C"
	SX6->X6_DESCRIC := "Natureza para titulos gerados por transferen"
	SX6->X6_DESC1   := "cia. Padrao TRF"
	SX6->X6_DESC2   := ""
	SX6->X6_DSCSPA  := "Natureza para titulos gerados por transferen"
	SX6->X6_DSCSPA1 := "cia. Padrao TRF"
	SX6->X6_DSCSPA2 := ""
	SX6->X6_DSCENG  := "Natureza para titulos gerados por transferen"
	SX6->X6_DSCENG1 := "cia. Padrao TRF"
	SX6->X6_DSCENG2 := ""
	SX6->X6_CONTEUD := cContOrig
	SX6->X6_CONTSPA := cContOrig
	SX6->X6_CONTENG := cContOrig
	MsUnLock()
EndIf

dbSelectArea("SED")
cVar := Alltrim(GetMV("MV_NATTRFF"))
cVar := cVar + Space(Len(SED->ED_CODIGO)-Len(cVar))
If !(DbSeek(xFilial("SED",cFilTransf)+cVar))
	RecLock("SED",.T.)
	SED->ED_FILIAL  := xFilial( "SED" , cFilTransf )
	SED->ED_CODIGO  := cVar
	SED->ED_CALCIRF := "N"
	SED->ED_CALCISS := "N"
	SED->ED_CALCINS := "N"
	SED->ED_CALCCSL := "N"
	SED->ED_CALCCOF := "N"
	SED->ED_CALCPIS := "N"
	SED->ED_DESCRIC := "TITULOS TRANSFERIDOS"
	Msunlock()
	FKCommit()
Endif

RestArea(aArea)

Return(GetMV("MV_NATTRFF"))

/*/ {Protheus.doc} fNatNTrf
Informar natureza no momento da transferencia entre filiais.
            
@author Caique
@version P11
@since 12/01/2015
@return Nil
@obs.
@sample 
/*/

Static Function fNatNTrf(cFilTransf,aTit)

Local aArea     := GetArea()
Local cNewNatTr := ""
Local nVar		  := ""

Default cFilTransf := cFilAnt
Default aTit := {}
DbSelectArea("SED")

Private cCodNat := SPACE(LEN(SED->ED_CODIGO))
Private cNomNat:= SPACE(LEN(SED->ED_DESCRIC))
Private cObserv := "--------------------------------------"+CRLF

cObserv += "------> Impostos do Título <------"+CRLF
cObserv += "--------------------------------------"+CRLF

If (nVar := SE2->E2_IRRF ) > 0 
	cObserv += "IRRF =    "+ TransForm(nVar,PesqPict('SE2',"E2_VALOR"))+CRLF
EndIf
If (nVar := SE2->E2_COFINS) > 0 
	cObserv += "COFINS = "+ TransForm(nVar,PesqPict('SE2',"E2_VALOR"))+CRLF
EndIf
If (nVar := SE2->E2_CSLL) > 0 
	cObserv += "CSLL =    "+ TransForm(nVar,PesqPict('SE2',"E2_VALOR"))+CRLF
EndIF
If (nVar := SE2->E2_PIS ) > 0 
	cObserv += "PIS =    "+ TransForm(nVar,PesqPict('SE2',"E2_VALOR"))+CRLF
EndIf
If (nVar := SE2->(E2_ISS) ) > 0 
	cObserv += "ISS =    "+ TransForm(nVar,PesqPict('SE2',"E2_VALOR"))+CRLF
EndIf
If (nVar := SE2->(E2_PRISS) ) > 0 
	cObserv += "ISS PROV. =    "+ TransForm(nVar,PesqPict('SE2',"E2_VALOR"))+CRLF
EndIf
If (nVar := SE2->(E2_INSS) ) > 0 
	cObserv += "INSS =    "+ TransForm(nVar,PesqPict('SE2',"E2_VALOR"))+CRLF
EndIf
If (nVar := SE2->(E2_PRINSS) ) > 0 
	cObserv += "INSS PROV. =    "+ TransForm(nVar,PesqPict('SE2',"E2_VALOR"))+CRLF
EndIf

DEFINE MSDIALOG oDlg TITLE "Natureza - Filial Destino" FROM 100,250  TO 400,750 OF oMainWnd PIXEL
	@ 10, 10 TO 130,240 of oDlg PIXEL
	@ 20, 020 SAY " Natureza....: " SIZE 70,10 of oDlg PIXEL 	
	@ 20, 060 MSGET cCodNat F3 "SED"  VALID ValNat(aTit) SIZE 40,10 PIXEL
	@ 20, 110 MSGET cNomNat WHEN .F. SIZE 70,10 PIXEL

	@ 40, 020 SAY "Observações: " SIZE 70,10 of oDlg PIXEL 
	oTMultiget := tMultiget():new( 40, 60, {| u | if( pCount() > 0, cObserv := u, cObserv ) }, ;
    oDlg, 120, 60, , , , , , .T. )
    oTMultiget:EnableVScroll( .T. )
    oTMultiget:lReadOnly := .T.
  @ 20, 200 BUTTON "OK" VALID !Empty(cNomNat) SIZE 030, 020 PIXEL OF oDlg ACTION (cNewNatTr := cCodNat, oDlg:End())

ACTIVATE MSDIALOG oDlg 

RestArea(aArea)

Return(cNewNatTr)

/*/ {Protheus.doc} ValNat
Validar natureza digitada pela fNatNTrf
           
@author Caique
@version P11
@since 12/01/2015
@return Nil
@obs.
@sample 
/*/

Static Function ValNat(aTit)

Local lRet:= .F.  
Local cFornec := aTit[Ascan(aTit, {|e| AllTrim(e[1]) == "E2_FORNECE"}), 2 ]
Local cLoja := aTit[Ascan(aTit, {|e| AllTrim(e[1]) == "E2_LOJA"}), 2 ]
Local lIrrf := .F.
Local lPis := .F.
Local lCsll := .F.
Local lCofins := .F.
Local lIss		:= .F.
Local lInss	:= .F.
Local lPCCBxO := SuperGetMv("MV_BX10925",.T.,"2", SE6->E6_FILORIG) == "1" 
Local lPaPriO := SuperGetMv("MV_PAPRIME",.T.,"2", SE6->E6_FILORIG) == "2"

Local aTaxas	:=  {}

				//Valor 					Percentual		
aAdd(aTaxas, {SE2->E2_IRRF, 	SED->ED_PERCIRF })
aAdd(aTaxas, {SE2->E2_PIS,  	SED->ED_PERCPIS })
aAdd(aTaxas, {SE2->E2_CSLL, 	SED->ED_PERCCSL })
aAdd(aTaxas, {SE2->E2_COFINS, 	SED->ED_PERCCOF })
aAdd(aTaxas, {SE2->E2_ISS	, 	SuperGetMv("MV_ALIQISS",.F.,5, SE6->E6_FILORIG) })
aAdd(aTaxas, {SE2->E2_INSS	, 	SED->ED_PERCINS })

SED->(dbSetOrder(1))
IF !SED->(dbSeek(xFilial("SED")+cCodNat))
	MSGINFO(STR0027) //"Atenção! Natureza não localizada no cadastro!"
	lRet := .F.
Else 
	If aTaxas[1,1] > 0 .And. SED->ED_CALCIRF = 'S' .And. SED->ED_PERCIRF > 0 .And. SED->ED_PERCIRF == aTaxas[1,2] 
		lRet := .T.	
	ElseIf aTaxas[1,1] == 0 .And. SED->ED_CALCIRF = 'N' 
		lRet := .T.
	ElseIf aTaxas[1,1] > 0 .And. SED->ED_CALCIRF = 'N' 
		lRet := .F.
		MSGINFO(STR0028)//"Atenção! A Natureza não calcula IRRF, selecione outra natureza que calcule. "
	Else	
		MSGINFO(STR0029)//"Atenção! A Natureza calcula IRRF, selecione outra natureza que não calcule. "
		lRet :=.F.
	EndIf
	lIrrf := lRet
	If lRet
		If aTaxas[2,1] > 0 .And. SED->ED_CALCPIS = 'S' .And. SED->ED_PERCPIS > 0 .And. SED->ED_PERCPIS == aTaxas[2,2]
			lRet := .T.
		ElseIf aTaxas[2,1] == 0 .And. SED->ED_CALCPIS = 'N' 
			lRet := .T.
		ElseIf aTaxas[2,1] > 0 .And. SED->ED_CALCPIS = 'N' 
			lRet := .F.
			MSGINFO(STR0030)//"Atenção! A Natureza não calcula PIS, selecione outra natureza que calcule. "
		Else	
			lRet := .F.
			MSGINFO(STR0031)//"Atenção! A Natureza calcula PIS, selecione outra natureza que não calcule. "
		EndIf
		lPis := lRet
		If lRet 
			If aTaxas[3,1] > 0 .And. SED->ED_CALCCSL = 'S' .And. SED->ED_PERCCSL > 0 .And. SED->ED_PERCCSL == aTaxas[3,2]
				lRet := .T.
			ElseIf aTaxas[3,1] == 0 .And. SED->ED_CALCCSL = 'N' 
				lRet := .T.
			ElseIf aTaxas[3,1] > 0 .And. SED->ED_CALCCSL = 'N' 
				lRet := .F.
				MSGINFO(STR0032)//"Atenção! A Natureza não calcula CSLL, selecione outra natureza que calcule. "
			Else
				lRet := .F.
				MSGINFO(STR0033)//"Atenção! A Natureza calcula CSLL, selecione outra natureza que não calcule. "
			EndIf
			lCsll := lRet
			If lRet
				If aTaxas[4,1] > 0 .And. SED->ED_CALCCOF = 'S' .And. SED->ED_PERCCOF > 0 .And. SED->ED_PERCCOF == aTaxas[4,2]
					lRet := .T.
				ElseIf aTaxas[4,1] == 0 .And. SED->ED_CALCCOF = 'N' 
					lRet := .T.
				ElseIf aTaxas[4,1] > 0 .And. SED->ED_CALCCOF = 'N' 
					lRet := .F.
					MSGINFO(STR0034)//"Atenção! A Natureza não calcula COFINS, selecione outra natureza que calcule. "
				Else
					lRet := .F.
					MSGINFO(STR0035)//"Atenção! A Natureza calcula COFINS, selecione outra natureza que não calcule. "
				EndIf
				lCofins := lRet
				If lRet
					If aTaxas[5,1] > 0 .And. SED->ED_CALCISS = 'S' .And. SuperGetMv("MV_ALIQISS",.F.,5, SE6->E6_FILDEB) > 0
						lRet := .T.
					ElseIf aTaxas[5,1] == 0 .And. SED->ED_CALCISS = 'N' 
						lRet := .T.
					ElseIf aTaxas[5,1] > 0 .And. SED->ED_CALCISS = 'N' 
						lRet := .F.
						MSGINFO(STR0036)//"Atenção! A Natureza não calcula ISS, selecione outra natureza que calcule. "
					Else
						lRet := .F.
						MSGINFO(STR0037)//"Atenção! A Natureza calcula ISS, selecione outra natureza que não calcule. "
					EndIf
					lIss := lRet
					If lRet
						If aTaxas[6,1] > 0 .And. SED->ED_CALCINS = 'S' .And. SED->ED_PERCINS > 0 .And. SED->ED_PERCINS == aTaxas[6,2]
							lRet := .T.
						ElseIf aTaxas[6,1] == 0 .And. SED->ED_CALCINS = 'N' 
							lRet := .T.
						ElseIf aTaxas[6,1] > 0 .And. SED->ED_CALCINS = 'N' 
							lRet := .F.
							MSGINFO(STR0038)//"Atenção! A Natureza não calcula INSS, selecione outra natureza que calcule. "
						Else
							lRet := .F.
							MSGINFO(STR0039)//"Atenção! A Natureza calcula INSS, selecione outra natureza que não calcule. "
						EndIf
						lInss := lRet
					EndIf	
				EndIf
			EndIf
		EndIf
	EndIf
	
	lRet := lRet .And. lIrrf .And. lPis .And. lCsll .And. lCofins	.And. lInss .And. lIss
	If lRet 
		cNomNat := SED->ED_DESCRIC
	EndIF
ENDIF 
                  
Return lRet
