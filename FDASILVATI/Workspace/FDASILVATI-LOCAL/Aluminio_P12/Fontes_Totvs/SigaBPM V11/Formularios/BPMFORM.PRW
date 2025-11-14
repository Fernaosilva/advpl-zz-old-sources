#INCLUDE "PROTHEUS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ BPMFORM  ³ Autor ³ Aline Correa do Vale  ³ Data ³ 29.01.2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Classe de Formularios                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
function bpmform()
return

/*==============================================
Classe BpmForm
----------------------------------------------*/
class BPMForm
	Data oBrw
	Data aProps
	Data aItens
	Data aRodape
	Data oFtArial8
	Data oFtArial8b
	Data cAcao
	Data nCposIPB
	Data cCposNVis
	Data cCposNAlt

	Method New(oWindow,lProp)
	Method AdicProp(nG,nLin,oWnd,oFont,oFontVar,lRodape)
	Method GetProps(cCampo,nItem)
	Method SetProp(cCampo, xValor, nItem)
	Method ExecFunc(cFunc)
	Method GetFieldValue(cCampo,nItem)
End Class

Method New(oWindow,lProp) Class BPMForm
	Static nPosCol
	
	nPosCol := 999
	Default lProp := .T.
	
	::aProps := {}
	::aItens := {}
	::aRodape := {}
	::oFtArial8  := TFont():New("Arial",,,,.F.,,,8,.F.,,,,,,,)
	::oFtArial8b := TFont():New("Arial",,,,.F.,,,8,.F.,,,,,,,)
	::cAcao      := "0"
	::nCposIPB   := IPC->(FCount())
	::cCposNVis  := "R_E_C_N_O_,D_E_L_E_T_,IPC_FILIAL,IPC_CODIGO,IPC_ORDEM"
	::cCposNAlt  := ""

	//Propriedades
Return(::oBrw)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Metodo    ³ GetProp  ³ Autor ³ Aline Correa do Vale  ³ Data ³03.04.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Metodo que retorna as propriedades do formulario.		      ³±±
±±³          ³Todas se nao passar parametros, a do campo especifico		  ³±±
±±³          ³do cabecalho ou rodape caso passe so o campo 				  ³±±
±±³          ³ou o valor do item se informado o campo e o item desejado   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: nome da propriedade                                  ³±±
±±³          ³ExpX2: novo valor para a propriedade                        ³±±
±±³          ³ExpN3: numero do item do corpo do formulario (acols)        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Method GetProps(cCampo,nItem) Class BPMForm
	local xRetorno := ""
	local nPos := 0
	default cCampo := ""
	default nItem  := 0

	if(empty(cCampo))
		xRetorno := self
	else
		nPos := aScan(self:aProps, {|x| alltrim(x[2]) == cCampo})
		if nPos > 0
			xRetorno := xBIConvTo(::aProps[nPos][4],::aProps[nPos][3])
		else
			nPos := aScan(self:aRodape, {|x| alltrim(x[2]) == cCampo})
			if nPos > 0
				xRetorno := xBIConvTo(::aRodape[nPos][4],::aRodape[nPos][3])
			elseif(!empty(nItem))
				nPos := aScan(self:aItens, {|x| alltrim(x[2]) == cCampo})
				if(len(::aItens)>=nItem)
					xRetorno := xBIConvTo(::aItens[nItem][nPos][4],::aItens[nItem][nPos][2])
				endif
			endif
		endif
	endif
return(xRetorno)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Metodo    ³ SetProp  ³ Autor ³ Aline Correa do Vale  ³ Data ³03.04.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Metodo que seta as propriedades do formulario se for        ³±±
±±³          ³do cabecalho ou rodape passar somente o campo e o valor 	  ³±±
±±³          ³se for do item (aCols) passar campo, valor e item			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: nome da propriedade                                  ³±±
±±³          ³ExpX2: novo valor para a propriedade                        ³±±
±±³          ³ExpN3: numero do item do corpo do formulario (acols)        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Method SetProp(cCampo, xValor, nItem) Class BPMForm
	local nPos := 0
	default cCampo := ""
	default xValor := ""
	default nItem  := 0
	
	if(nItem > 0 .and. !empty(cCampo))
		if(len(::aItens)>=nItem)
			nPos := aScan(self:aItens, {|x| alltrim(x[2]) == cCampo})
			::aItens[nItem][nPos][2] := xValor
		endif
	elseif(!empty(cCampo))
		nPos := aScan(self:aProps, {|x| alltrim(x[2]) == cCampo})
		if(nPos > 0)
			if(nPos > 0)
				::aProps[nPos][8] := xValor
			endif
		else
			nPos := aScan(self:aRodape, {|x| alltrim(x[2]) == cCampo})
			if(nPos > 0)
				::aRodape[nPos][8] := xValor
			endif
		endif
	endif
return

/*
Conteúdo do array ::aProps
(1)IP?_ORDEM, 
(2)IP?_NOME, 
(3)IP?_TIPO, 
(4)IP?_TAM, 
(5)IP?_DEC, 
(6)IP?_OBJ, 
(7)IP?_CBOX, 
(8)IP?_VAR, 
(9)IP?_VALID, 
(10)IP?_VISIV, 
(11)IP?_KEY, 
(12)IP?_EDIT, 
(13)IP?_INIT, 
(14)IP?_PICT, 
(15)IP?_DESC}
*/

Method AdicProp(nG,nLin,oWnd,oFont,oFontVar,lRodape) Class BPMForm
	Local oCbx
	Local cTexto := ""
	Local cOpcoes:= ""
	Local cPict  := ""
	Local nPos   := 0
	Local aOpcoes:= {}
	Local aTamFts, aValidacoes
	Local nTam
	Local nTam2
	Local oSelf := self
	default lRodape := .f.

	if !lRodape
		cTexto := AllTrim(::aProps[nG,15]) //AllTrim(::aProps[nG,2])

		aTamFts := GETFONTPIXWIDTHS("Arial",8,.f.,.f.,.f.)
		nTam    := aTamFts[Asc('"')]
		nTam2   := aTamFts[Asc('i')]
		
		nTam 	:= nTam * if(::aProps[nG,6] == "C",15,if (::aProps[nG,3] == "5", 254 , ::aProps[nG,4]))
		nTam 	:= if(nTam>(oWnd:nClientWidth),(nTam2 * if(::aProps[nG,6] == "C",10, (if (::aProps[nG,3] == "5", 200 ,::aProps[nG,4])))),nTam)
		
		nPosCol := if(nG == 1, 999 , nPosCol)
	   
		if nPosCol+nTam > (oWnd:nClientWidth / 3 * 2 - 1) //if(nPosCol >= (oWnd:nClientWidth/2))
			if nG > 1
				nLin += 20
			endif
			nPosCol := 02
		elseif nPosCol+nTam > (oWnd:nClientWidth / 3 - 1)
			nPosCol := noRound((oWnd:nClientWidth / 3) * 2,0)
		else
			nPosCol := noRound((oWnd:nClientWidth / 3),0)
		endif

		If ::aProps[nG,3] <> "3"
			TSay():New(nLin,nPosCol,{|| cTexto},oWnd,,oFont,,,,.T.,,,200,10,,,,,,)
		endif

	    ::aProps[nG,8] = if(!empty(::aProps[nG,13]),&(::aProps[nG,13]),::aProps[nG,8])
		Do Case
			Case ::aProps[nG,3] == "1"		//caracter
				::aProps[nG,8] := PadR(::aProps[nG,8],::aProps[nG,4])
			Case ::aProps[nG,3] == "2"		//numerico
				If Empty(::aProps[nG,8])
					::aProps[nG,8] := 0
				Endif
				::aProps[nG,14] := if(empty(::aProps[nG,14]),repl("9",::aProps[nG,4]),::aProps[nG,14])
			Case ::aProps[nG,3] == "4"		//data
				If Empty(::aProps[nG,8])
					::aProps[nG,8] := dDatabase
				Endif
			Case ::aProps[nG,3] == "3"		//Logico
				If Empty(::aProps[nG,8])
					::aProps[nG,8] := .t.
				Endif
			//Case ::aProps[nG,3] == "5"		//Memo
				
		EndCase

		Do Case
			Case ::aProps[nG,6] == "G"		//get
				If ::aProps[nG,3] == "3"
					TCheckBox():New(nLin+8,nPosCol,cTexto,{|u| If(Pcount()>0,::aProps[nG,8]:=u,::aProps[nG,8])},oWnd,195,10,,,oFontVar,,,oWnd:nClrPane,,.T.,,,)
				Elseif ::aProps[nG,3] == "5" //campos Memos				
					cPict:= if(empty(::aProps[nG,14]),"",::aProps[nG,14])
					oGet := TMultiGet():New(nLin+08, 02 ,{|u| If(Pcount()>0, ::aProps[nG,8]:=u,::aProps[nG,8])},oWnd, ownd:nClientWidth ,50,::oFtArial8B,.F.,,,,.T.,,,{|| (::aProps[nG,12] = '1')},,,.F.,,,,,.T.)
					oGet:lWordWrap := .T.
					oGet:cVariable := ::aProps[nG,8]
					oGet:cReadVar  := ::aProps[nG,8]
					oGet:EnableHScroll(.F.)
					oGet:EnableVScroll(.T.)
				    nPosCol := nPosCol + nTam				   
			   		nLin := nLin + 40
				Else
					cPict:= if(empty(::aProps[nG,14]),"",::aProps[nG,14])
					@nLin+08,nPosCol MsGet oGet var ::aProps[nG,8] Picture cPict Size nTam,05 Pixel Of oWnd When (::aProps[nG,12]  = '1')
				endif
			Case ::aProps[nG,6] == "S"		//say
				@nLin+08,nPosCol MsGet ::aProps[nG,8] Size nTam,05 Font oFontVar Pixel Of oWnd When .F.
			Case ::aProps[nG,6] == "C"		//combobox
				//montando array com as opcoes
				cOpcoes := AllTrim(::aProps[nG,7])
				aOpcoes := {}
				nPos := At(";",cOpcoes)
				While !Empty(cOpcoes)
					If nPos == 0
						Aadd(aOpcoes, cOpcoes)
						cOpcoes := ""
					Else
						Aadd(aOpcoes, Substr(cOpcoes,1,nPos-1))
 						cOpcoes := Substr(cOpcoes,nPos+1)
						nPos := At(";",cOpcoes)
					Endif
				 Enddo
				//----------------------------
				oCbx := TComboBox():New(nLin+08,nPosCol,{|u| If( PCount()>0,::aProps[nG,8]:=u, DwStr(::aProps[nG,8]) )},aOpcoes,nTam,5,oWnd,,,,,,.T.,oFontVar,,,,,,,, DwStr(::aProps[nG,8]))
		EndCase
		if(nPosCol < 3)
			nPosCol := nPosCol + if (::aProps[nG,3] == "5", 254 , ::aProps[nG,4] * 1.2)
		endif
	else //rodapé
		cTexto := AllTrim(::aRodape[nG,15])

		aTamFts := GETFONTPIXWIDTHS("Arial",8,.f.,.f.,.f.)
		nTam    := aTamFts[Asc('"')]
		nTam2   := aTamFts[Asc('i')]
		nTam 	:= nTam * if(::aRodape[nG,6] == "C",10, if (::aRodape[nG,3] == '5', 254, ::aRodape[nG,4]) )
		nTam := if(nTam>(oWnd:nClientWidth),(nTam2 * if(::aRodape[nG,6] == "C",10,(if (::aRodape[nG,3] == '5', 254, ::aRodape[nG,4]) ) ) ),nTam)
	   
		nPosCol := if(nG==1,999,nPosCol)
		
		if nPosCol+nTam > (oWnd:nClientWidth / 3 * 2 - 1)
			if nG > 1
				nLin += 20
			endif
			nPosCol := 02
		elseif nPosCol+nTam > (oWnd:nClientWidth / 3 - 1)
			nPosCol := noRound((oWnd:nClientWidth / 3) * 2,0)
		else
			nPosCol := noRound((oWnd:nClientWidth / 3),0)
		endif

		If ::aRodape[nG,3] <> "3"
			TSay():New(nLin,nPosCol,{|| cTexto},oWnd,,oFont,,,,.T.,,,200,10,,,,,,)
		endif
	
	    ::aRodape[nG,8] = if(!empty(::aRodape[nG,13]),&(::aRodape[nG,13]),::aRodape[nG,8])
		Do Case
			Case ::aRodape[nG,3] == "1"		//caracter
				::aRodape[nG,8] := PadR(::aRodape[nG,8],::aRodape[nG,4])
			Case ::aRodape[nG,3] == "2"		//numerico
				If Empty(::aRodape[nG,8])
					::aRodape[nG,8] := 0
				Endif
				::aRodape[nG,14] := if(empty(::aRodape[nG,14]),repl("9",::aRodape[nG,4]),::aRodape[nG,14])
			Case ::aRodape[nG,3] == "4"		//data
				If Empty(::aRodape[nG,8])
					::aRodape[nG,8] := dDatabase
				Endif
			Case ::aRodape[nG,3] == "3"		//Logico
				If Empty(::aRodape[nG,8])
					::aRodape[nG,8] := .t.
				Endif
		EndCase
	
		Do Case
			Case ::aRodape[nG,6] == "G"		//get
				If ::aRodape[nG,3] == "3"
					TCheckBox():New(nLin+8,nPosCol,cTexto,{|u| If(Pcount()>0,::aRodape[nG,8]:=u,::aRodape[nG,8])},oWnd,195,10,,,oFontVar,,,oWnd:nClrPane,,.T.,,,)
				Elseif ::aRodape[nG,3] == "5" //campos Memos
					cPict:= if(empty(::aRodape[nG,14]),"",::aRodape[nG,14])
					oGet := TMultiGet():New(nLin+08, 02,{|u| If(Pcount()>0, ::aRodape[nG,8]:=u,::aRodape[nG,8])},oWnd,ownd:nClientWidth,50,::oFtArial8B,.F.,,,,.T.,,,{|| (::aRodape[nG,12] = '1')},,,.F.,,,,,.T.)
					oGet:lWordWrap := .T.
					oGet:cVariable := ::aRodape[nG,8]
					oGet:cReadVar  := ::aRodape[nG,8]
					oGet:EnableHScroll(.F.)
					oGet:EnableVScroll(.T.)							
					nPosCol := nPosCol + nTam		    
					nLin := nLin + 40
				Else
					cPict:= if(empty(::aRodape[nG,14]),"",::aRodape[nG,14])
					@nLin+08,nPosCol MsGet oGet var ::aRodape[nG,8] Picture cPict Size nTam,05 Font oFontVar Pixel Of oWnd When (::aRodape[nG,12] = '1')
					//oGet:bValid := &("{||"+oSelf:aRodape[nG,9]+"}" )
				endif
			Case ::aRodape[nG,6] == "S"		//say
				@nLin+08,nPosCol MsGet ::aRodape[nG,8] Size nTam,05 Font oFontVar Pixel Of oWnd When .F.
			Case ::aRodape[nG,6] == "C"		//combobox
				//montando array com as opcoes
				cOpcoes := AllTrim(::aRodape[nG,7])
				aOpcoes := {}
				nPos := At(";",cOpcoes)
				While !Empty(cOpcoes)
					If nPos == 0
						Aadd(aOpcoes,cOpcoes)
						cOpcoes := ""
					Else
						Aadd(aOpcoes,Substr(cOpcoes,1,nPos-1))
						cOpcoes := Substr(cOpcoes,nPos+1)
						nPos := At(";",cOpcoes)
					Endif
				Enddo
				//----------------------------
				oCbx := TComboBox():New(nLin+08,nPosCol,{|u| If(PCount()>0, ::aRodape[nG,8]:=u, DwStr(::aRodape[nG,8]))},aOpcoes,nTam,5,oWnd,,,,,,.T.,oFontVar,,,,,,,,DwStr(::aRodape[nG,8]))
		EndCase
		if(nPosCol < 3)
			nPosCol := nPosCol + if (::aRodape[nG,3] == '5', 254, ::aRodape[nG,4] * 1.2)
		endif
	endif
Return nLin

Method ExecFunc( cFuncName ) Class BPMForm
	local nPos
	local cParams := ""
	local lResult := .t.

	default cFuncName := ""

	if empty( cFuncName := AllTrim( lower( cFuncName ) ) )
		return lResult
	endIf

	if ( nPos := At( "(", cFuncName ) ) > 0
		cParams := SubStr( cFuncName, nPos +1 )
		cFuncName := Left( cFuncName, nPos -1 )
	endIf
		
	if !( FindFunction( cFuncName ) )
		return lResult
	endIf
	
	if ( nPos := Rat( ")", cParams ) ) > 0
	
		if nPos > 1
			cParams := Left( cParams, nPos -1 )
		else
			cParams := ""
		endIf
		
	endIf			
	
	cParams := "(" + if( empty( cParams ), "", cParams + "," ) + "oForm )"
	
	cFuncName := "{| oForm | " + cFuncName + cParams + "}"
	cFuncName := &cFuncName
	
	BEGIN SEQUENCE
		lResult := eval( cFuncName, self )
	END SEQUENCE

Return ( if ( valtype( lResult ) <> "L", .f., lResult ) )

Method GetFieldValue(cCampo,nItem) Class BPMForm
	local xRetorno := Nil
	local nPos := 0
	
	default cCampo := ""
	default nItem  := 0
	
	if(empty(cCampo))
		xRetorno := Nil
	else
		nPos := aScan(self:aProps, {|x| alltrim(x[2]) == cCampo})
		if nPos > 0
			xRetorno := ::aProps[nPos][8]
		else
			nPos := aScan(self:aRodape, {|x| alltrim(x[2]) == cCampo})
			if nPos > 0
				xRetorno := ::aRodape[nPos][8]
			elseif(!empty(nItem))
				nPos := aScan(self:aItens, {|x| alltrim(x[2]) == cCampo})
				if(len(::aItens)>=nItem)
					xRetorno := ::aItens[nItem][nPos][2]
				endif
			endif
		endif
	endif
return(xRetorno)