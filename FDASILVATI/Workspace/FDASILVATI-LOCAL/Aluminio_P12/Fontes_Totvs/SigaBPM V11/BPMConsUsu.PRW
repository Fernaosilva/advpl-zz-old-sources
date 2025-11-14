#include "protheus.ch"
#INCLUDE "BPMConsUsu.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BPMConsUsuºAutor  ³Aline Correa do Valeº Data ³ 09/04/2007  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotinas para consulta de execucao de processos por usuario  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ BPM                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function BPMConsUsu()
	Local oDlg
	Local oBtnExe
	Local oBtnFlx
	Local oBtnSai
	Local oPnlExb
	Local oPnlBtn
	Local oPnlTopo
	Local cComboAtv := ""
	Local nColBtn   := 2
	Local nPassoBtn := 40
	Local nG        := 0
	Local aScrRes   := {}
	Local lCbxPend  := .T.
	Local lCbxExec  := .F.
	
	Private oShBrw
	Private oBarBtn
	Private oCbxPend
	Private oCbxExec
	Private oComboAtv
	
	If BPMVerUPD()
		DbSelectArea("IPA")
		DbSetOrder(1)
		DbSelectArea("IP7")
		DbSetOrder(1)
		DbSelectArea("WF6")
		DbSetOrder(1)
		oFtArial8B := TFont():New("Arial",,,,.T.,,,8,.T.,,,,,,,)
		aScrRes := MsAdvSize(.F.,400)
		oDlg:=TDialog():New(aScrRes[7],0,aScrRes[6],aScrRes[5],STR0001,,,,,,,,,.T.,,,,,) //"BPM - Pendencias"
			oPnlTopo := TPanel():New(01,01,,oDlg,,,,,RGB(221,221,221),10,10,.F.,.F.)
				oPnlTopo:Align := CONTROL_ALIGN_TOP
				oPnlTopo:nHeight := 25
				oPnlBtn := TPanel():New(01,01,,oPnlTopo,,,,,RGB(221,221,221),10,10,.F.,.F.)
					oPnlBtn:Align := CONTROL_ALIGN_LEFT
					oBarBtn := BarraBotoes():New(oPnlBtn)
				oPnlExb := TPanel():New(01,01,STR0031 + ": ",oPnlTopo,oFtArial8B,,,,RGB(221,221,221),10,10,.F.,.F.)
					oPnlExb:Align  := CONTROL_ALIGN_RIGHT
					oComboAtv := TComboBox():New(00,00,{|u| If(Pcount()>0,cComboAtv:=u,cComboAtv)},{"1="+STR0012,"2="+STR0013,"3="+STR0012 + " / " + STR0013},100,10,oPnlExb,,{|| ExibeAtvs(cComboAtv)},,,,.t.,,,,,,,,,)
						oComboAtv:Align := CONTROL_ALIGN_RIGHT
			oShBrw := ConsUsuario():New(oDlg)
			oShBrw:lPendentes := .T.
			oShBrw:Load()
			oShBrw:oFldAtv:bTrocaPnl := {|cPnl| oBarBtn:VerBtn(cPnl)}
			oDlg:bInit := {|| oShBrw:oFldAtv:AtivaPnl(1)}
			oPnlBtn:nWidth := oDlg:nWidth
			oPnlExb:nWidth := oDlg:nWidth / 3
		oDlg:Activate()
	Endif
Return
/**/
Function ExibeAtvs(cAtv)
	Local lAux := .F.
	Local cPnl := ""
    
	//Desabilitas botões da barra de tarefas
	oBarBtn:TurnOffBtn(.T.)

	Do Case
		Case cAtv == "1"
			lAux := oShBrw:lPendentes
			oShBrw:lPendentes  := .T.
			oShBrw:lExecutadas := .F.
			If lAux
				oShBrw:Refresh()
			Else
				oShBrw:Load()
			Endif
		Case cAtv == "2"
			lAux := oShBrw:lExecutadas
			oShBrw:lPendentes  := .F.
			oShBrw:lExecutadas := .T.
			If lAux
				oShBrw:Refresh()
			Else
				oShBrw:Load()
			Endif
		Case cAtv == "3"
			cPnl := oShBrw:oFldAtv:RetNomePnl()
			If !oShBrw:lPendentes
				oShBrw:lPendentes  := .T.
				oShBrw:Load("PEND")
			Endif
			If !oShBrw:lExecutadas
				oShBrw:lExecutadas := .T.
				oShBrw:Load("EXEC")
			Endif
			If cPnl == "PENDENTES"
				oShBrw:oFldAtv:AtivaPnl(1)
			Else
				oShBrw:oFldAtv:AtivaPnl(2)
			Endif
	EndCase 
	
	oBarBtn:TurnOffBtn(.F.)
Return()
/*
==============================================
Classe da barra de botoes
----------------------------------------------*/
Class BarraBotoes
	Data oPnlPrin
	Data oBtnSai
	Data oBtnExe
	Data oBtnFlx
	Data oBtnCanc
	Data oBtnBlq
	Data oBtnDes
	Data oBtnAtu
	Data oSeparaFlx
	Data oSeparaExe
	Data oSeparaBlq
	Data oSeparaDes
	Data oSeparaCan
	Data oSeparaAtu
	Data oPermFlx
	Data oPermPend
	Data lAdmin
	
	
	Method New(oDlg)
	Method Free()
	Method VerBtn()
	Method TurnOffBtn(lOff) 
	
EndClass
/**/
Method New(oDlg) Class BarraBotoes
	::lAdmin     := .F.
	
	::lAdmin := (__cUserID == "000000")
	If !::lAdmin
		PswOrder(1)
		PswSeek(__cUserID,.T.)
		aGrps  := PswRet(1)[1,10]
		::lAdmin := (Ascan(aGrps,"000000") > 0)
	Endif

	//Verificacao das permissoes
	::oPermFlx  := BPMPermFluxo():New()
	::oPermPend := BPMPermCPend():New()
	::oPnlPrin := TPanel():New(01,01,,oDlg,,,,,RGB(221,221,221),5,15,.F.,.F.)
		::oPnlPrin:Align  := CONTROL_ALIGN_TOP
		::oPnlPrin:nHeight := 20
	
	If ::oPermFlx:PermVisualizacao()
		::oBtnFlx := TButton():New(00,00,STR0002 ,::oPnlPrin,{|| oShBrw:Executar(oShBrw:oBrwPend:lVisible,"1",oDlg)},30,10,,,,.T.,,STR0002,,,,) //"Fluxo"
			::oBtnFlx:Align := CONTROL_ALIGN_LEFT
		::oSeparaFlx := TPanel():New(00,00,,::oPnlPrin,,,,,RGB(221,221,221),12,100,.F.,.F.)
			::oSeparaFlx:Align    := CONTROL_ALIGN_LEFT
			::oSeparaFlx:nWidth  := 3
	Endif   	             
		
	::oBtnAtu :=TButton():New(00,00,STR0024,::oPnlPrin,{|| oShBrw:Executar(oShBrw:oBrwPend:lVisible,"6",oDlg)},35,10,,,,.T.,,STR0024,,,,) //"Atualizar
		::oBtnAtu:Align := CONTROL_ALIGN_LEFT	
  	::oSeparaAtu := TPanel():New(00,00,,::oPnlPrin,,,,,RGB(221,221,221),12,100,.F.,.F.)
		::oSeparaAtu:Align   := CONTROL_ALIGN_LEFT
		::oSeparaAtu:nWidth  := 3 

	::oBtnExe := TButton():New(00,00,STR0003 ,::oPnlPrin,{|| oShBrw:Executar(oShBrw:oBrwPend:lVisible,"2",oDlg)},30,10,,,,.T.,,STR0003,,,,) //"Executar"
		::oBtnExe:Align := CONTROL_ALIGN_LEFT
	::oSeparaExe := TPanel():New(00,00,,::oPnlPrin,,,,,RGB(221,221,221),12,100,.F.,.F.)
		::oSeparaExe:Align   := CONTROL_ALIGN_LEFT
		::oSeparaExe:nWidth  := 3 	

	If ::lAdmin
		::oBtnCanc := TButton():New(00,00,STR0015 ,::oPnlPrin,{|| oShBrw:Executar(oShBrw:oBrwPend:lVisible,"3",oDlg)},30,10,,,,.T.,,STR0015,,,,) //"Cancelar"
		::oBtnCanc:Align := CONTROL_ALIGN_LEFT
		::oSeparaCan := TPanel():New(00,00,,::oPnlPrin,,,,,RGB(221,221,221),12,100,.F.,.F.)
		::oSeparaCan:Align   := CONTROL_ALIGN_LEFT
		::oSeparaCan:nWidth  := 3
	Endif

	If ::lAdmin
		::oBtnBlq := TButton():New(00,00,STR0016 ,::oPnlPrin,{|| oShBrw:Executar(oShBrw:oBrwPend:lVisible,"4",oDlg)},35,10,,,,.T.,,STR0016,,,,) //"Bloquear"
		::oBtnBlq:Align := CONTROL_ALIGN_LEFT
		::oSeparaBlq := TPanel():New(00,00,,::oPnlPrin,,,,,RGB(221,221,221),12,100,.F.,.F.)
		::oSeparaBlq:Align   := CONTROL_ALIGN_LEFT
		::oSeparaBlq:nWidth  := 3
	Endif

	If ::lAdmin
		::oBtnDes := TButton():New(00,00,STR0017 ,::oPnlPrin,{|| oShBrw:Executar(oShBrw:oBrwPend:lVisible,"5",oDlg)},35,10,,,,.T.,,STR0017,,,,) //"Desbloquear"
		::oBtnDes:Align := CONTROL_ALIGN_LEFT
		::oSeparaDes := TPanel():New(00,00,,::oPnlPrin,,,,,RGB(221,221,221),12,100,.F.,.F.)
		::oSeparaDes:Align   := CONTROL_ALIGN_LEFT
		::oSeparaDes:nWidth  := 3
	Endif

	::oBtnSai := TButton():New(00,00,STR0004,::oPnlPrin,{|| oShBrw:Free(),::oPnlPrin:oParent:oParent:oParent:End()},30,10,,,,.T.,,STR0005,,,,) //"Sair"###"Sair da rotina de cadastro de Consulta Pendencias"
	::oBtnSai:Align := CONTROL_ALIGN_LEFT    		        

Return()


/**/
Method Free() Class BarraBotoes
	::oBtnSai:Free()
	::oBtnExe:Free()
	::oBtnFlx:Free()
	::oBtnCanc:Free()
	::oBtnBlq:Free()
	::oBtnDes:Free()
	::oBtnAtu:Free()
	::oSeparaFlx:Free()
	::oSeparaExe:Free()
	::oSeparaCan:Free()
	::oSeparaDes:Free()
	::oSeparaBlq:Free()
 	::oSeparaAtu:Free()
	::oPnlPrin:Free()
	::oPermFlx:Free()
	::oPermPend:Free()
Return()
                

/*
Rotina responsável por desabilitar os botões da barra superior quanto há algum tipo de processamento.
@Param lOff - .T. (para desabilitar botões) .F. - (Para reabilitar botões) 
@Return Nil
*/  
Method TurnOffBtn(lOff) Class BarraBotoes
	//Opcoes disponiveis de acordo com nivel de permissao.
	If ::oPermFlx:PermVisualizacao()
		::oBtnFlx:lActive   	:= !(lOff) //Fluxo 
	EndIf  
	
	::oBtnExe:lActive   	:= !(lOff) //Execução
	::oBtnAtu:lActive   	:= !(lOff) //Atualizar
	::oBtnSai:lActive		:= !(lOff) //Sair  
	
    //Opcao disponivel somente para administrador.
	If ::lAdmin
		::oBtnCanc:lActive  	:= !(lOff) //Cancelar
		::oBtnBlq:lActive   	:= !(lOff) //Bloquear
		::oBtnDes:lActive		:= !(lOff) //Desbloquear    
	EndIf
	
	oComboAtv:lActive 	 	:= !(lOff)	//Combo
Return 

/**/
Method VerBtn(cPnl) Class BarraBotoes
	Local lOk := .F.
	
	Default cPnl := oShBrw:oFldAtv:RetNomePnl()
	
	If ::oBtnFlx <> Nil
		::oBtnFlx:lVisible    := .F.
		::oSeparaFlx:lVisible := .F.
	Endif
	If ::oBtnExe <> Nil
		::oBtnExe:lVisible    := .F.
		::oSeparaExe:lVisible := .F.
	Endif
	If ::oBtnCanc <> Nil
		::oBtnCanc:lVisible    := .F.
		::oSeparaCan:lVisible := .F.
	Endif
	If ::oBtnBlq <> Nil
		::oBtnBlq:lVisible    := .F.
		::oSeparaBlq:lVisible := .F.
	Endif
	If ::oBtnDes <> Nil
		::oBtnDes:lVisible    := .F.
		::oSeparaDes:lVisible := .F.
	Endif
	If ::oBtnAtu <> Nil
		::oBtnAtu:lVisible    := .F.
		::oSeparaAtu:lVisible := .F.	
	EndIf
	
//	If oShBrw:lPendentes
	If cPnl == "PENDENTES"
		
		//Apresenta o botão atualizar havendo ou não tarefas pendentes.	
		If ::oBtnAtu <> Nil
			::oBtnAtu:lVisible    := .T.
			::oSeparaAtu:lVisible := .T.
   		Endif
	    
		//Apresenta dos demais botões apenas se houver tarefa pendente.
		If oShBrw:oBrwPend <> Nil .And. !Empty(oShBrw:oBrwPend:aArray)
			If ::oBtnFlx <> Nil
				//Exibe o botão de vizualização de fluxo apenas se existir tarefa pendente. 
				lOk := AllTrim(oShBrw:oBrwPend:aArray[oShBrw:oBrwPend:nAt,9]) != ""
				
				::oBtnFlx:lVisible    := lOk
				::oSeparaFlx:lVisible := lOk
			Endif 

			If ::oBtnExe <> Nil
				lOk := oShBrw:oBrwPend:aArray[oShBrw:oBrwPend:nAt,14] == "N" //Processo com status Normal
				lOk := lOk .And. oShBrw:oBrwPend:aArray[oShBrw:oBrwPend:nAt,15] == __cUserID
				::oBtnExe:lVisible    := lOk
				::oSeparaExe:lVisible := lOk
			Endif    
			
			If ::oBtnCanc <> Nil			    				
				lOk := oShBrw:oBrwPend:aArray[oShBrw:oBrwPend:nAt,14] $ "NB"  //Processo com status Normal ou bloqueado
				::oBtnCanc:lVisible   := lOk
				::oSeparaCan:lVisible := lOk			
			Endif
			If ::oBtnBlq <> Nil
				lOk := oShBrw:oBrwPend:aArray[oShBrw:oBrwPend:nAt,14] == "N" //Processo com status Normal
				::oBtnBlq:lVisible    := lOk
				::oSeparaBlq:lVisible := lOk
			Endif   
			
			If ::oBtnDes <> Nil
				lOk := oShBrw:oBrwPend:aArray[oShBrw:oBrwPend:nAt,14] == "B" //Processo com status Bloqueado
				::oBtnDes:lVisible    := lOk
				::oSeparaDes:lVisible := lOk
			Endif
		Endif
	Else 
		//Controla os botões que serão exibidos para tarefas finalizadas.
		If oShBrw:lExecutadas .And. !Empty(oShBrw:oBrwExec:aArray)
			If oShBrw:oBrwExec:lVisible
				If ::oBtnFlx <> Nil
					lOk := AllTrim(oShBrw:oBrwExec:aArray[oShBrw:oBrwExec:nAt,9]) != ""
					
					::oBtnFlx:lVisible    := lOk
					::oSeparaFlx:lVisible := lOk 
					
				Endif     
				
				If ::oBtnExe <> Nil
					
					::oBtnExe:lVisible    := .F.
					::oSeparaExe:lVisible := .F.  
					
				Endif                   
				
				If ::oBtnCanc <> Nil
					::oBtnCanc:lVisible   := .F.
					::oSeparaCan:lVisible := .F.
				Endif  
				
				If ::oBtnBlq <> Nil
					
					::oBtnBlq:lVisible    := .F.
					::oSeparaBlq:lVisible := .F.
				Endif   
				
				If ::oBtnDes <> Nil
				   
					::oBtnDes:lVisible    := .F.
					::oSeparaDes:lVisible := .F.  
					
				Endif   				
				
				//Exibe atualização para as tarefas finalizadas.           
				If ::oBtnAtu <> Nil 
				
			   		::oBtnAtu:lVisible    := .T.
			   		::oSeparaAtu:lVisible := .T. 
			   		
		   		Endif
				
			Endif
		Endif
	Endif
Return()
/*
==============================================
Classe ConsUsuario
----------------------------------------------*/
Class ConsUsuario
	Data oBrwPend
	Data oBrwExec
	Data oFldAtv
	Data oWindow
	Data cAcao			//1-Mostra fluxo, 2-Executa, 3-Cancela, 4-Bloqueia, 5-Desbloqueia, 6-Atualiza
	Data aPendente
	Data aExecutada
	Data lAdmin
	Data lPendentes
	Data lExecutadas

	Method New(oWindow)
	Method Free()
	Method Load()
	Method LoadPend()
	Method LoadExec()
	Method SetFocus()
	Method Refresh()
	Method Executar(nReg,cAcao,oWindow)
End Class

Method New(oWindow) Class ConsUsuario
	Local aGrps := {}
	
	::aPendente   := {}
	::aExecutada  := {}
	::cAcao       := "0"
	::lAdmin      := .F.
	::lPendentes  := .F.
	::lExecutadas := .F.
	::oWindow     := oWindow
	
	::lAdmin := (__cUserID == "000000")
	If !::lAdmin
		PswOrder(1)
		PswSeek(__cUserID,.T.)
		aGrps  := PswRet(1)[1,10]
		::lAdmin := (Ascan(aGrps,"000000") > 0)
	Endif
	/**/
	
	::oFldAtv := BPMMultPnl():New(oWindow)
	/**/	
	dbSelectArea("IPA")
	::oFldAtv:AdicPnl("PENDENTES",STR0012) 
	If ::lAdmin
		::oBrwPend := TWBrowse():New(0,0,100,100,,{STR0006,RetTitle("IPA_ATIVID"),RetTitle("IPA_PROC"),RetTitle("IPA_VRPROC"),RetTitle("IPK_CHAVE"),RetTitle("IPA_DATAI"),RetTitle("IPA_HORAI"),RetTitle("IPA_ID"),STR0019},{30,30,5,10,10,6,6,15,30},::oFldAtv:RetPnl("PENDENTES"),,,,,,,,,,,,,,.T.,,,,.T.,) //"Usuário  "
	Else
		::oBrwPend := TWBrowse():New(0,0,100,100,,{RetTitle("IPA_ATIVID"),RetTitle("IPA_PROC"),RetTitle("IPA_VRPROC"),RetTitle("IPK_CHAVE"),RetTitle("IPA_DATAI"),RetTitle("IPA_HORAI"),RetTitle("IPA_ID"),STR0019},{30,5,10,10,6,6,15,30},::oFldAtv:RetPnl("PENDENTES"),,,,,,,,,,,,,,.T.,,,,.T.,)
	Endif
	Aadd(::aPendente,Array(20))
	Afill(::aPendente[1],"  ")
	::oBrwPend:setArray(::aPendente)
	If ::lAdmin
		::oBrwPend:bLine := {|| {::aPendente[::oBrwPend:nAt,12],::aPendente[::oBrwPend:nAt,1],::aPendente[::oBrwPend:nAt,2],::aPendente[::oBrwPend:nAt,3],::aPendente[::oBrwPend:nAt,4],::aPendente[::oBrwPend:nAt,5],::aPendente[::oBrwPend:nAt,6],::aPendente[::oBrwPend:nAt,9],::aPendente[::oBrwPend:nAt,13] }}
	Else
		::oBrwPend:bLine := {|| {::aPendente[::oBrwPend:nAt,1],::aPendente[::oBrwPend:nAt,2],::aPendente[::oBrwPend:nAt,3],::aPendente[::oBrwPend:nAt,4],::aPendente[::oBrwPend:nAt,5],::aPendente[::oBrwPend:nAt,6], ::aPendente[::oBrwPend:nAt,9],::aPendente[::oBrwPend:nAt,13] }}
	Endif
	::oBrwPend:lAdjustcolsize := .t.
	::oBrwPend:bChange  := {|| oBarBtn:VerBtn("PENDENTES")}
	::oBrwPend:Align := CONTROL_ALIGN_ALLCLIENT
	::oBrwPend:lVisible := .T.
	::oBrwPend:lUseDefaultColors := .F.	
	/**/
	::oFldAtv:AdicPnl("EXECUTADAS",STR0013) 
	If ::lAdmin
		::oBrwExec := TWBrowse():New(0,0,100,100,,{STR0006,RetTitle("IPA_ATIVID"),RetTitle("IPA_PROC"),RetTitle("IPA_VRPROC"),RetTitle("IPK_CHAVE"),RetTitle("IPA_DATAF"),RetTitle("IPA_HORAF"),RetTitle("IPA_ID"),STR0019},{30,30,30,10,10,10,10,15,30},::oFldAtv:RetPnl("EXECUTADAS"),,,,,,,,,,,,,,.T.,,,,.T.,)	//"Usuário"
	Else
		::oBrwExec := TWBrowse():New(0,0,100,100,,{RetTitle("IPA_ATIVID"),RetTitle("IPA_PROC"),RetTitle("IPA_VRPROC"),RetTitle("IPK_CHAVE"),RetTitle("IPA_DATAF"),RetTitle("IPA_HORAF"),RetTitle("IPA_ID"),STR0019},{30,30,10,10,10,10,15,30},::oFldAtv:RetPnl("EXECUTADAS"),,,,,,,,,,,,,,.T.,,,,.T.,)
	Endif
	Aadd(::aExecutada,Array(20))
	Afill(::aExecutada[1],"  ")
	::oBrwExec:setArray(::aExecutada)
	If ::lAdmin
		::oBrwExec:bLine := {|| {::aExecutada[::oBrwExec:nAt,12],::aExecutada[::oBrwExec:nAt,1],::aExecutada[::oBrwExec:nAt,2],::aExecutada[::oBrwExec:nAt,3],::aExecutada[::oBrwExec:nAt,4],::aExecutada[::oBrwExec:nAt,5],::aExecutada[::oBrwExec:nAt,6], ::aExecutada[::oBrwExec:nAt,9],::aExecutada[::oBrwExec:nAt,13] }}
	Else
		::oBrwExec:bLine := {|| {::aExecutada[::oBrwExec:nAt,1],::aExecutada[::oBrwExec:nAt,2],::aExecutada[::oBrwExec:nAt,3],::aExecutada[::oBrwExec:nAt,4],::aExecutada[::oBrwExec:nAt,5],::aExecutada[::oBrwExec:nAt,6], ::aExecutada[::oBrwExec:nAt,9],::aExecutada[::oBrwExec:nAt,13] }}
	Endif
	::oBrwExec:lAdjustcolsize := .t.
	::oBrwExec:bChange  := {|| oBarBtn:VerBtn("EXECUTADAS")}
	::oBrwExec:Align := CONTROL_ALIGN_ALLCLIENT
	::oBrwExec:lVisible := .T.
  	::oBrwExec:lUseDefaultColors := .F.
  	/**/
	::oFldAtv:Hide(2)
Return(Self)

Method Load(cAtv) Class ConsUsuario
	Local nPnlAtivo := 0	 	
	Default cAtv := "TODAS" 	   
	
	nPnlAtivo := ::oFldAtv:nAtiva
	If cAtv $ "PEND|TODAS"
		If ::lPendentes
			::aPendente := {}
			::LoadPend()
			::oFldAtv:Show(1)
		Endif
	Endif
	If cAtv $ "EXEC|TODAS"
		If ::lExecutadas
			::aExecutada := {}
			::LoadExec()
			::oFldAtv:Show(2)
		Endif
	Endif
	If !::lPendentes
		::oFldAtv:Hide(1)
	Endif
	If !::lExecutadas
		::oFldAtv:Hide(2)
	Endif
	::oFldAtv:AtivaPnl(nPnlAtivo) 

Return

Method Refresh() Class ConsUsuario
	Local nPnlAtivo := 0   	
	
	nPnlAtivo := ::oFldAtv:nAtiva
	If ::lPendentes
		::LoadPend()
		::oFldAtv:Show(1)
	Endif
	If ::lExecutadas
		::LoadExec()
		::oFldAtv:Show(2)
	Endif
	If !::lPendentes
		::oFldAtv:Hide(1)
	Endif
	If !::lExecutadas
		::oFldAtv:Hide(2)
	Endif
	::oFldAtv:AtivaPnl(nPnlAtivo)              
                         
Return

Method LoadPend() Class ConsUsuario
	Local oMeter
	local cquery   := ""
	local cCodUser := ""
	Local cNome    := ""
	Local cStatus  := ""
	    
	oBarBtn:TurnOffBtn(.T.)

	cCodUser:= __cUserID	
	If Empty(::aPendente)
		cQuery := "SELECT COUNT(DISTINCT IPA.R_E_C_N_O_) as NTOTALREG"
		cQuery += " FROM "+retsqlname("IPA") + " IPA ,"+retsqlname("IP8") + " IP8, " +retsqlname("IP4") + " IP4, "+retsqlname("IPK") + " IPK "
		cQuery += " WHERE IPA_PROC = IP8_PROC AND IPA_VRPROC = IP8_VRPROC AND IPA_ATIVID = IP8_ATIVID " //AND IP8_ITEM ='002'"
		cQuery += " and IPA_HORAF = '' and IPA_DATAF = ''"
		cQuery += " and IPA_VRPROC = IP4_VRPROC and IPA_PROC = IP4_PROC "
	//	cQuery += " and IPA_VRPROC = IPK_VRPROC and IPA_PROC = IPK_PROC "
		cQuery += " and (IPK_STATUS = 'N' or IPK_STATUS = 'B')"
		cQuery += " and IPA_ID = IPK_ID "
		if ::lAdmin
			cQuery += " and IP8_ITEM = '002'"  //Titulo da atividade
		else
			cQuery += " and IPA_POSTO = '" + cCodUser +"' and IP8_ITEM = '002'"  //Titulo da atividade
		endif
		cQuery += " and IP8.D_E_L_E_T_ = '' AND IPA.D_E_L_E_T_ = '' AND IP4.D_E_L_E_T_ = '' AND IPK.D_E_L_E_T_ = ''"
		cAliasIPA := GetNextAlias()
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIPA,.F.,.T.)
		DbSelectArea(cAliasIPA)
		dbgotop()
		oMeter := BPMMeter():New(oMainWnd,1,STR0018) //"Verificando as atividades. Aguarde..."
		oMeter:DefTtl((cAliasIPA)->NTOTALREG + 1)
		(cAliasIPA)->(dbClosearea())	
		dbSelectArea("IPA") //colocar o IPL
		cQuery := "SELECT DISTINCT IPK_CHAVE,IPK_STATUS,IPA_ID,IPA_ATIVID,IPA_PROC,IPA_VRPROC,IPA_SEQ,IPA_DATAI,IPA_HORAI,IPA_DATAF,IPA_HORAF,IPA_POSTO,IPA_CODUSU,IP8_VALOR,IP4_NOME,IP4.R_E_C_N_O_"
		cQuery += " FROM "+retsqlname("IPA") + " IPA ,"+retsqlname("IP8") + " IP8, " +retsqlname("IP4") + " IP4, "+retsqlname("IPK") + " IPK "
		cQuery += " WHERE IPA_PROC = IP8_PROC AND IPA_VRPROC = IP8_VRPROC AND IPA_ATIVID = IP8_ATIVID " //AND IP8_ITEM ='002'"
		cQuery += " and IPA_HORAF = '' and IPA_DATAF = ''"
		cQuery += " and IPA_VRPROC = IP4_VRPROC and IPA_PROC = IP4_PROC "
	//	cQuery += " and IPA_VRPROC = IPK_VRPROC and IPA_PROC = IPK_PROC "
		cQuery += " and (IPK_STATUS = 'N' or IPK_STATUS = 'B')"
		cQuery += " and IPA_ID = IPK_ID "
		if ::lAdmin
			cQuery += " and IP8_ITEM = '002'"  //Titulo da atividade
		else
			cQuery += " and IPA_POSTO = '" + cCodUser +"' and IP8_ITEM = '002'"  //Titulo da atividade
		endif
		cQuery += " and IP8.D_E_L_E_T_ = '' AND IPA.D_E_L_E_T_ = '' AND IP4.D_E_L_E_T_ = '' AND IPK.D_E_L_E_T_ = ''"
		cQuery += " order by IPA_ID,IPA_DATAI,IPA_HORAI"
		cAliasIPA := GetNextAlias()
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIPA,.F.,.T.)
		DbSelectArea(cAliasIPA)
		dbgotop()
		::aPendente  := {}
		while !((cAliasIPA)->(eof()))
			cStatus := if(IPK_STATUS=='N',STR0020,STR0023) //Em execucao # Finalizada
			cStatus := if(IPK_STATUS=='C',STR0021,cStatus) //Cancelada
			cStatus := if(IPK_STATUS=='B',STR0022,cStatus) //Bloqueada
			If !Empty(IPA_POSTO)
				PswOrder(1)
				If PswSeek(IPA_POSTO,.T.)
					cNome := PswRet(1)[1,2]
				Else
					cNome := STR0007	//"Não encontrado"
				Endif
			Endif
			aadd(::aPendente,{Subs(IP8_VALOR,1,30),IP4_NOME,IPA_VRPROC,Subs(IPK_CHAVE,1,30),stod(IPA_DATAI),IPA_HORAI,R_E_C_N_O_,IPA_PROC, IPA_ID, IPA_ATIVID, IPA_SEQ ,cNome, cStatus, IPK_STATUS, IPA_POSTO})
			(cAliasIPA)->(dbskip())
			oMeter:Inc()
		enddo
		(cAliasIPA)->(dbClosearea())
		oMeter:Inc()
		oMeter:Free()
	Endif
	dbSelectArea("IPA")
	If Empty(::aPendente)
		Aadd(::aPendente,Array(20))
		Afill(::aPendente[1],"  ")
	Endif
	::oBrwPend:setArray(::aPendente)
	If ::lAdmin
		::oBrwPend:bLine := {|| {::aPendente[::oBrwPend:nAt,12],::aPendente[::oBrwPend:nAt,1],::aPendente[::oBrwPend:nAt,2],::aPendente[::oBrwPend:nAt,3],::aPendente[::oBrwPend:nAt,4],::aPendente[::oBrwPend:nAt,5],::aPendente[::oBrwPend:nAt,6],::aPendente[::oBrwPend:nAt,9],::aPendente[::oBrwPend:nAt,13] }}
	Else
		::oBrwPend:bLine := {|| {::aPendente[::oBrwPend:nAt,1],::aPendente[::oBrwPend:nAt,2],::aPendente[::oBrwPend:nAt,3],::aPendente[::oBrwPend:nAt,4],::aPendente[::oBrwPend:nAt,5],::aPendente[::oBrwPend:nAt,6], ::aPendente[::oBrwPend:nAt,9],::aPendente[::oBrwPend:nAt,13] }}
	Endif
	::oBrwPend:lVisible := .T.
	::oBrwPend:Refresh()
    
	
	oBarBtn:TurnOffBtn(.F.)
	
Return

Method LoadExec() Class ConsUsuario
	Local oMeter
	local cquery   := ""
	local cCodUser := ""
	Local cNome    := ""
  	
  	oBarBtn:TurnOffBtn(.T.)
  	
	cCodUser := __cUserID	
	If Empty(::aExecutada)
		cQuery := "SELECT COUNT(DISTINCT IPA.R_E_C_N_O_) as NTOTALREG"
		cQuery += " FROM "+retsqlname("IPA") + " IPA ,"+retsqlname("IP8") + " IP8, " +retsqlname("IP4") + " IP4, "+retsqlname("IPK") + " IPK "
		cQuery += " WHERE IPA_PROC = IP8_PROC AND IPA_VRPROC = IP8_VRPROC AND IPA_ATIVID = IP8_ATIVID " //AND IP8_ITEM ='002'"
		cQuery += " and ((IPA_HORAF <> '' and IPA_DATAF <> '') or (IPK_STATUS = 'F' or IPK_STATUS = 'C'))"
		cQuery += " and IPA_VRPROC = IP4_VRPROC and IPA_PROC = IP4_PROC "
		cQuery += " and IPA_ID = IPK_ID "
		if ::lAdmin
			cQuery += " and IP8_ITEM = '002'"  //Titulo da atividade
		else
			cQuery += " and IPA_POSTO = '" + cCodUser +"' and IP8_ITEM = '002'"  //Titulo da atividade
		endif
		cQuery += " and IP8.D_E_L_E_T_ = '' AND IPA.D_E_L_E_T_ = '' AND IP4.D_E_L_E_T_ = '' AND IPK.D_E_L_E_T_ = ''"
		cAliasIPA := GetNextAlias()
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIPA,.F.,.T.)
		DbSelectArea(cAliasIPA)
		dbgotop()
		oMeter := BPMMeter():New(oMainWnd,1,STR0018) //"Verificando as atividades. Aguarde..."
		oMeter:DefTtl((cAliasIPA)->NTOTALREG + 1)
		(cAliasIPA)->(dbClosearea())	
		dbSelectArea("IPA") //colocar o IPL
		cQuery := "SELECT DISTINCT IPK_CHAVE,IPK_STATUS,IPA_ID,IPA_ATIVID,IPA_PROC,IPA_VRPROC,IPA_SEQ,IPA_DATAI,IPA_HORAI,IPA_DATAF,IPA_HORAF,IPA_POSTO,IPA_CODUSU,IP8_VALOR,IP4_NOME,IP4.R_E_C_N_O_"
		cQuery += " FROM "+retsqlname("IPA") + " IPA ,"+retsqlname("IP8") + " IP8, " +retsqlname("IP4") + " IP4, "+retsqlname("IPK") + " IPK "
		cQuery += " WHERE IPA_PROC = IP8_PROC AND IPA_VRPROC = IP8_VRPROC AND IPA_ATIVID = IP8_ATIVID " //AND IP8_ITEM ='002'"
		cQuery += " and ((IPA_HORAF <> '' and IPA_DATAF <> '') or (IPK_STATUS = 'F' or IPK_STATUS = 'C'))"
		cQuery += " and IPA_VRPROC = IP4_VRPROC and IPA_PROC = IP4_PROC "
		cQuery += " and IPA_ID = IPK_ID "
		if ::lAdmin
			cQuery += " and IP8_ITEM = '002'"  //Titulo da atividade
		else
			cQuery += " and IPA_POSTO = '" + cCodUser +"' and IP8_ITEM = '002'"  //Titulo da atividade
		endif
		cQuery += " and IP8.D_E_L_E_T_ = '' AND IPA.D_E_L_E_T_ = '' AND IP4.D_E_L_E_T_ = '' AND IPK.D_E_L_E_T_ = ''"
		cQuery += " order by IPA_ID,IPA_DATAI,IPA_HORAI"
		cAliasIPA := GetNextAlias()
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasIPA,.F.,.T.)
		DbSelectArea(cAliasIPA)
		dbgotop()
		::aExecutada := {}
		while !((cAliasIPA)->(eof()))
			cStatus := if(IPK_STATUS=='N',STR0020,STR0023) //Em execucao # Finalizada
			cStatus := if(IPK_STATUS=='C',STR0021,cStatus) //Cancelada
			cStatus := if(IPK_STATUS=='B',STR0022,cStatus) //Bloqueada
			If !Empty(IPA_CODUSU)
				PswOrder(1)
				If PswSeek(IPA_CODUSU,.T.)
					cNome := PswRet(1)[1,2]
				Else
					cNome := STR0007 //"Não encontrado"
				Endif
			Else
				cNome := STR0008 //"** SISTEMA **"
			Endif
			aadd(::aExecutada,{Subs(IP8_VALOR,1,30),IP4_NOME,IPA_VRPROC,Subs(IPK_CHAVE,1,30),stod(IPA_DATAF),IPA_HORAF,R_E_C_N_O_,IPA_PROC, IPA_ID, IPA_ATIVID, IPA_SEQ, cNome, cStatus, IPK_STATUS, IPA_POSTO})
			(cAliasIPA)->(dbskip())
			oMeter:Inc()
		enddo
		(cAliasIPA)->(dbClosearea())
		oMeter:Inc()
		oMeter:Free()
	Endif
	dbSelectArea("IPA")
	If Empty(::aExecutada)
		Aadd(::aExecutada,Array(20))
		Afill(::aExecutada[1],"  ")
	Endif
	::oBrwExec:setArray(::aExecutada)
	If ::lAdmin
		::oBrwExec:bLine := {|| {::aExecutada[::oBrwExec:nAt,12],::aExecutada[::oBrwExec:nAt,1],::aExecutada[::oBrwExec:nAt,2],::aExecutada[::oBrwExec:nAt,3],::aExecutada[::oBrwExec:nAt,4],::aExecutada[::oBrwExec:nAt,5],::aExecutada[::oBrwExec:nAt,6], ::aExecutada[::oBrwExec:nAt,9],::aExecutada[::oBrwExec:nAt,13] }}
	Else
		::oBrwExec:bLine := {|| {::aExecutada[::oBrwExec:nAt,1],::aExecutada[::oBrwExec:nAt,2],::aExecutada[::oBrwExec:nAt,3],::aExecutada[::oBrwExec:nAt,4],::aExecutada[::oBrwExec:nAt,5],::aExecutada[::oBrwExec:nAt,6], ::aExecutada[::oBrwExec:nAt,9],::aExecutada[::oBrwExec:nAt,13] }}
	Endif
	::oBrwExec:lVisible := .T.
	::oBrwExec:Refresh()
	
	oBarBtn:TurnOffBtn(.F.)
	
Return

Method Free() Class ConsUsuario
	If ::oBrwPend <> Nil
		::oBrwPend:End()
		::oBrwPend := Nil
	Endif
	If ::oBrwExec <> Nil
		::oBrwExec:End()
		::oBrwExec := Nil
	Endif
	::oFldAtv:Free()
	::oFldAtv := Nil
Return

Method SetFocus() Class ConsUsuario
	::oBrwPend:SetFocus()
	::oBrwExec:SetFocus()
Return

Method Executar(lPendente,cAcao, oDlg) Class ConsUsuario
	Local oFluxo
	Local oBpm
	Local oPrc
	Local oDlgFlx
	Local oFtArial8B
	Local oAcesProc
	Local oPnlMsg
	Default lPendente := .t.
	Default cAcao := "0"
	
	::cAcao := cAcao
	oFtArial8B := TFont():New("Arial",,20,,.T.,,,10,.T.,,,,,,,)
	Do Case
		Case ::cAcao == "1"			//mostra fluxo
			if(oShBrw:oBrwPend:nat > 0)
				if(lPendente)
					nReg:= ::aPendente[oShBrw:oBrwPend:nat,7]
				else
					nReg:= ::aExecutada[oShBrw:oBrwExec:nat,7]
				endif
				IP4->(DbGoTo(nReg))
				oAcesProc := BPMAcesProc():New()
				If oAcesProc:VerPermProc(IP4->IP4_PROC,IP4->IP4_VRPROC)
					
					//Recupera as cordenadas do tamanho da tela
					aScrFlx := MsAdvSize(.F.,400)
					//Janela de Fluxo passa a ser exibida "maximizada"
				 	oDlgFlx:=TDialog():New(aScrFlx[7],0,aScrFlx[6],aScrFlx[5],STR0014,,,,,,,,,.T.,,,,,)		//"Fluxo"
					
					oFluxo := BpmViewer():new(oDlgFlx,.T.,.T.,.T.)
					if(lPendente)
						oDlgFlx:bInit := {|| oFluxo:carrFluxo(nReg, ::aPendente[oShBrw:oBrwPend:nat,9])}
					else
						oDlgFlx:bInit := {|| oFluxo:carrFluxo(nReg, ::aExecutada[oShBrw:oBrwExec:nat,9])}
					endif
					oDlgFlx:Activate(,,,.T.,{|| oFluxo:Free(),.T.})
				Else
					MsgAlert(STR0009 + Alltrim(IP4->IP4_NOME) + ".",STR0010) //"Operação permitida somente a usuários com acesso ao fluxo "###"BPM - Acesso"
				Endif
				oAcesProc:Free()
			endif
		Case ::cAcao == "2"			//executar
			if(oShBrw:oBrwPend:nat > 0)
				//oprc := obpm:getProcess( "000001", "001", , "000050" ) modelo, versao, id_processo //getProcess(cProcModel, cVersion, cProcessKey, cProcessID)
				if(lPendente .and. len(::aPendente) > 0)
					obpm := tbpm()
					oprc := obpm:getProcess( ::aPendente[oShBrw:oBrwPend:nat,8], ::aPendente[oShBrw:oBrwPend:nat,3],, ::aPendente[oShBrw:oBrwPend:nat,9] )
					oprc:start(::aPendente[oShBrw:oBrwPend:nat,10],::aPendente[oShBrw:oBrwPend:nat,11])
					::Load()
				/*else
					oprc := obpm:getProcess( ::aExecutada[oShBrw:oBrwExec:nat,8], ::aExecutada[oShBrw:oBrwExec:nat,3],, ::aExecutada[oShBrw:oBrwExec:nat,9] )
					oprc:start(::aExecutada[oShBrw:oBrwExec:nat,10])
				*/
				endif
			endif
		Case ::cAcao == "3"		//cancelar

			//O processo: <nome do processo> versão: <versão do processo> ID: <ID do processo> será cancelado. Confirmar?
			if MsgYesNo(STR0025 + alltrim(::aPendente[oShBrw:oBrwPend:nat,2]) + STR0026 +  alltrim(::aPendente[oShBrw:oBrwPend:nat,3]) + STR0027 + alltrim(::aPendente[oShBrw:oBrwPend:nat,9]) + STR0028 + chr(13) + STR0030 , STR0001)
				if(oShBrw:oBrwPend:nat > 0)
					if(lPendente .and. len(::aPendente) > 0)
						MsgRun(STR0020 + ".",STR0001 + " - " + STR0015,{||obpm := tbpm(),;
											oprc := obpm:getProcess( ::aPendente[oShBrw:oBrwPend:nat,8], ::aPendente[oShBrw:oBrwPend:nat,3],, ::aPendente[oShBrw:oBrwPend:nat,9] ),;
											oprc:cancel()})
						::Load()
					endif
				endif
		   endif
		
		Case ::cAcao == "4"			//bloquear 
		
			//O processo: <nome do processo> versão: <versão do processo> ID: <ID do processo> será bloqueado. Confirmar?
			if MsgYesNo(STR0025 + alltrim(::aPendente[oShBrw:oBrwPend:nat,2]) + STR0026 +  alltrim(::aPendente[oShBrw:oBrwPend:nat,3]) + STR0027 + alltrim(::aPendente[oShBrw:oBrwPend:nat,9]) + STR0029 + chr(13) + STR0030 , STR0001)
		   		if(oShBrw:oBrwPend:nat > 0)
					if(lPendente .and. len(::aPendente) > 0)
						MsgRun(STR0020 + ".",STR0001 + " - " + STR0016,{||obpm := tbpm(),;
										oprc := obpm:getProcess( ::aPendente[oShBrw:oBrwPend:nat,8], ::aPendente[oShBrw:oBrwPend:nat,3],, ::aPendente[oShBrw:oBrwPend:nat,9] ),;
										oprc:lock()})
						::Load("PEND")
			   		endif
				endif 
			endif
		Case ::cAcao == "5"			//desbloquear
			if(oShBrw:oBrwPend:nat > 0)
				if MsgYesNo(STR0025 + alltrim(::aPendente[oShBrw:oBrwPend:nat,2]) + STR0026 +  alltrim(::aPendente[oShBrw:oBrwPend:nat,3]) + STR0027 + alltrim(::aPendente[oShBrw:oBrwPend:nat,9]) + STR0032 + "." + chr(13) + STR0030 , STR0001)
					if(lPendente .and. len(::aPendente) > 0)
						MsgRun(STR0020 + ".",STR0001 + " - " + STR0017,{||obpm := tbpm(),;
											oprc := obpm:getProcess( ::aPendente[oShBrw:oBrwPend:nat,8], ::aPendente[oShBrw:oBrwPend:nat,3],, ::aPendente[oShBrw:oBrwPend:nat,9] ),;
											oprc:lock(!(oprc:isLocked()))})
						::Load("PEND")
					endif
				Endif
			endif
   	   
   		Case ::cAcao == "6"		//atualizar	
			::Load()
   		EndCase
Return