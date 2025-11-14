#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "GPEM035.CH"

Static cChargeTab  := ''
Static aChargeFlds := {}
Static cPergAux	   := ''   
Static cOpcoes := ''
Static aEfd	 := If( cPaisLoc == 'BRA', If(Findfunction("fEFDSocial"), fEFDSocial(), {.F.,.F.,.F.}), {.F.,.F.,.F.} )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPEM035     ºAutor  ³Gustavo M.		   º Data ³  27/05/14                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Processamento das inconsistências do e-social			                        	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPEM035 			                                                                  º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista     ³ Data     ³ FNC/Requisito  ³ Chamado ³Motivo da Alteracao                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcia M.    |15/08/2014³00000015053/2014³TPPKYF   ³Correcao de Filtros                        ³±±
±±³Marcia Moura |29/09/2014|                |TQKTYA   ³Correcoes e Melhorias nas checagens  dados ³±±
±±³Marcia Moura |10/12/2014|                |TREHDK   ³Correcoes do error log - tabela C1E        ³±±
±±³Marcia Moura |13/01/2015|                |TRGSVF   ³Correcoes da consistencia caso o tipo de   ³±±
±±³             |          |                |         ³tomador igual a 01 - Setor                 ³±±
±±³Christiane V |20/08/2015|                |TTDIAB   ³Adaptações para a versão 2.1 do Esocial.   ³±±
±±³Marcia Moura |22/08/2016|                |TVPWEM   |Retirado do controle do menor aprendiz,    ³±±
±±³             |          |                |         |pois o campo NPROJ14 deixou de ser obrigat.³±±
±±³Oswaldo L    |14/06/2017|                |DRHESOCP ³Ajuste erro query ao nao informar parametro³±±
±±³             |          |                |332      ³ nro 8(sit folha) no gpm035A               ³±±
±±|Claudinei S. |19/06/2017|DRHESOCP-337    |         |Ajustadas as chamadas para a fG17VSRA.     |±±
±±³Oswaldo L    |04/07/2017| DRHESOCP-551   |         |Remoção de tratativas de campos que passam |±±
±±³             |          |                |         |a estar como 'nao utilizados' no SX3       |±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GPEM035()

Local aTitle	 	:= {} 
Local bAuxProce		:= {|lEnd| fAuxPro()}
Local cTitulo		:= STR0001 // "Geracao das inconsistoncias do e-social"
Local lRet:= .T. 

Private cPerg:="GPM035"

AjustaSXB()

If !aEfd[3] //Valida versoes 1.0 e 1.1 eSocial		
	MsgStop(OemToAnsi(STR0003), OemToAnsi(STR0004)) //##"Sua base de dados nao foi compatibilizada para a criação dos campos do eSocial, leiaute 2.1. Execute o compatibilizador 287"##"Atencao" 	 		
    lRet:= .F.
Endif

If lRet
	fCriPerg(cPerg)
	fCriPerg("GPM035A")
	fCriPerg("GPM035B")
	Aadd(aTitle, cTitulo)
	oProcess := tNewProcess():New(cPerg, cTitulo, bAuxProce, STR0002 , cPerg,,,,, .T., .T.)   // "Essa rotina ira processar as inconsistoncias do e-social, permitindo a manutecao das mesmas."
Endif
	
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fTrataLog   ºAutor  ³Gustavo M.		   º Data ³  27/05/14 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Trata o log para demonstracao na tela.					  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPEM035				                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fTrataLog(aLog)

Local nX 			:= 1 
Local nA 			:= 0
Local oDlgConsulta 	:= Nil
Local aSize			:= FWGetDialogSize( oMainWnd )
Local cCodVer 		:= ''
Local cDesc 		:= ''
Local cProce		:= ''
Local nSeta 		:= 0   
Local nSeta1 		:= 0
Local cErro 		:= ''
Local nFim  		:= 0
Local nAte  		:= 0


Private oBrw := Nil
Private aDados35:= {}

If Len(aLog) > 0
	aSRA:=fCamposSRA()                       
Endif

For nX:=1 to Len(aLog)
    If "Verba:" $ aLog[nX]
    	cProce := STR0005  // "Rubrica" 
    	nSeta  := At('->',aLog[nX])
    	cCodVer:= SubStr(aLog[nX],8,TamSx3('RV_FILIAL')[1]+ TamSx3('RV_COD')[1])
    	nSeta  := At('->',aLog[nX])
    	cDesc  := SubStr( aLog[nX],nSeta+3)       
    	nA++
     	AAdd(aDados35,{cProce,cCodVer,cDesc})
    ElseIf "RV_" $ aLog[nX]
    	nFim:= At(Space(1),aLog[nX])
    	nCol:= At('Mot.:',aLog[nX])
   		AAdd(aDados35[nA],Alltrim(SubStr(aLog[nX],1,nFim)))
    ElseIf "Centro de Custo" $ aLog[nX] .And. ((nSeta  := At('->',aLog[nX]) )> 0 )
    	cProce := STR0006  // "Centro de Custo"
    	cCodVer:= SubStr(aLog[nX],19,TamSx3('CTT_FILIAL')[1]+ TamSx3('CTT_CUSTO')[1])
    	cDesc  := SubStr( aLog[nX],nSeta+3)
		If "CTT_" $ aLog[nX+1] .And. aScan(aDados35,{|x|x[1]+x[2]=cProce+cCodVer}) == 0
    		nA++
       		AAdd(aDados35,{cProce,cCodVer,cDesc })
       	Endif
    Elseif "CTT_" $ aLog[nX]
    	nFim:= At(Space(1),aLog[nX])	
    	AAdd(aDados35[nA],Alltrim(SubStr(aLog[nX],1,nFim)))
    ElseIf "Proc.Adm." $ aLog[nX] .And. ((nSeta  := At('->',aLog[nX]) )> 0 )
    	cProce := STR0007 // "Processo Administrativo"
    	cCodVer:= SubStr(aLog[nX],11,TamSx3('RE0_FILIAL')[1]+ TamSx3('RE0_NUM')[1])
    	cDesc  := SubStr( aLog[nX],nSeta+3)
    	nA++
      	AAdd(aDados35,{cProce,cCodVer,cDesc })
    Elseif "RE0_" $ aLog[nX]
    	nFim:= At(Space(1),aLog[nX])	
    	AAdd(aDados35[nA],Alltrim(SubStr(aLog[nX],1,nFim)))
    ElseIf "Função"  $ aLog[nX] .And. ((nSeta  := At('->',aLog[nX]) )> 0 )
    	cProce := STR0040 // "Função"
    	cCodVer:= SubStr(aLog[nX],7,TamSx3('RJ_FILIAL')[1]+ TamSx3('RJ_FUNCAO')[1])
    	cDesc  := SubStr( aLog[nX],nSeta+3)
    	nA++
      	AAdd(aDados35,{cProce,cCodVer,cDesc })    
    ElseIf "RJ_" $ aLog[nX]
    	nFim:= At(Space(1),aLog[nX])	
    	AAdd(aDados35[nA],Alltrim(SubStr(aLog[nX],1,nFim)))    
    ElseIf "Filial/Turno/Semana/Dia"  $ aLog[nX] .And. ((nSeta  := At('->',aLog[nX]) )> 0 )
        cProce := STR0065 // "Turno/Horário"
        nSeta  := At('--',aLog[nX])
    	cCodVer:= SubStr(aLog[nX],30,TamSx3('PJ_FILIAL')[1]+ TamSx3('PJ_TURNO')[1]+ TamSx3('PJ_SEMANA')[1] + TamSx3('PJ_DIA')[1])
    	cDesc  := SubStr( aLog[nX],nSeta+3)
    	nA++
      	AAdd(aDados35,{cProce,cCodVer,cDesc })
    ElseIf "PJ_" $ aLog[nX]
    	nFim:= At(Space(1),aLog[nX])	
    	AAdd(aDados35[nA],Alltrim(SubStr(aLog[nX],1,nFim)))    
    ElseIf "Matrícula" $ aLog[nX]
    	//cProce := STR0008 // "Trabalhador"
    	//nFim   := At("Filial:",aLog[nX]) 
    	//cDesc  := SubStr(aLog[nX],nFim+8,TamSx3('RA_FILIAL')[1])
    	//nFim   := At("Matrícula:",aLog[nX])
    	//cDesc  := cDesc+SubStr( aLog[nX],nFim+11)
    	//dbSelectArea('SRA')
    	//dbSeek(cDesc)                                       
    	//cCodVer:= SRA->RA_NOME 
    	//nA++
      	//AAdd(aDados35,{cProce,cDesc,cCodVer })

    	////
   	   	cProce := STR0008  // "Trabalhador"   
   	    nFim   := At("Filial:",aLog[nX]) 
    	cCodVer:= SubStr(aLog[nX],nFim+8,TamSx3('RA_FILIAL')[1]) 
 	    nFim   := At("Matrícula:",aLog[nX])
    	cCodVer:= cCodVer+SubStr( aLog[nX],nFim+11,6)
    	dbSelectArea('SRA')
    	dbSeek(cCodVer)                                       
    	cDesc:= SRA->RA_NOME 
    	
    	//nSeta  := At('->',aLog[nX])
    	//cDesc  := SubStr( aLog[nX],nSeta+3)       
    	nA++
     	AAdd(aDados35,{cProce,cCodVer,cDesc})
     	//////
    	
      	While !Empty(aLog[nX]) .And. nX <> Len(aLog) 
      		if "RA_" $ aLog[nX]
      			cCampo := rtrim(substr(aLog[Nx],1,At(" - ",aLog[Nx])))
	      		AAdd(aDados35[nA],cCampo)
      		endif
      		//cCampo:= fSearchSRA(substr(aLog[nX+1],nAte,nFim),aSra)
      		//AAdd(aDados35[nA],cCampo)
      		nX++
      	EndDo
    Endif 
Next	

If Empty(aDados35)
	Alert(STR0027)
	Return
Endif


DEFINE DIALOG oDlgConsulta TITLE STR0009 FROM aSize[1],aSize[2] TO aSize[3]-100,aSize[4]-100 PIXEL	 //"Consistencia de Campos Cadastrais - Leiaute eSocial 1.1"
	//-----------------------------------------------------
	// Constrói o browse para exibição dos dados
	DEFINE FWFORMBROWSE oBrw DATA ARRAY ARRAY aDados35 LINE BEGIN 1 OF oDlgConsulta
		
		ADD COLUMN oColumns DATA &("{ || aDados35[oBrw:At()][1] }") TITLE STR0010	SIZE 30 PICTURE "@!" OF oBrw
		ADD COLUMN oColumns DATA &("{ || aDados35[oBrw:At()][2] }") TITLE STR0011	SIZE 30 PICTURE "@!" OF oBrw
		ADD COLUMN oColumns DATA &("{ || aDados35[oBrw:At()][3] }") TITLE STR0012	SIZE 30 PICTURE '' OF oBrw
		ADD COLUMN oColumns DATA &("{ || '" + STR0013+"' }") TITLE " "	SIZE 30 PICTURE '' OF oBrw
					
		//Adiciona o Botões de ação
		ADD Button oBtLegend Title STR0014 	Action "PrepView(aDados35[oBrw:At()])"   OPERATION MODEL_OPERATION_UPDATE Of oBrw  // "Atualizar"
		ADD Button oBtLegend Title STR0019	Action "fFiltraFunc(oBrw)"				 OPERATION MODEL_OPERATION_UPDATE Of oBrw  // "Filtra Func."
		ADD Button oBtLegend Title STR0020	Action "fFiltraCC(oBrw)" 				 OPERATION MODEL_OPERATION_UPDATE Of oBrw  // "Filtra CC"
		ADD Button oBtLegend Title STR0022  Action "fLimpFiltr(oBrw)" 				 OPERATION MODEL_OPERATION_UPDATE Of oBrw  // "Limpa Filtro"
		ADD Button oBtLegend Title STR0021	Action "fImprIncon(oBrw)"			     OPERATION MODEL_OPERATION_UPDATE Of oBrw  // "Impr. Incons."
	
		
	ACTIVATE FWFORMBROWSE oBrw

	ACTIVATE DIALOG oDlgConsulta CENTERED
                                                                  
	oBrw:DeActivate()
	If Type("aDados") <> "U"
		aSize(aDados35,0)
		aDados35 := Nil
	Endif
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PrepView    ºAutor  ³Gustavo M.		   º Data ³  27/05/14 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Prepara a view de acordo com o log.						  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPEM035			                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PrepView( aInfos )

Local cTab 		:= ''
Local aAux 		:= {}
Local nZ   		:= 0
Local cTitulo 	:= ''
Local cFilial 	:= ''    
Local nPosfil 	:= 0
Local nI 		:=0  
Local lIncons := .F.

Default aInfos 	:= {}

Gp35SetAlias( '' )
Gp35SetFields( {} )

If Len(aInfos) > 0
	cTab := FwTabPref(aInfos[4])
    If !empty(cTab)
		DbSelectArea(cTab)
		(cTab)->(DbSetorder(1))
		
		If cTab == "SRA"
			cFilAux:= Substr(aInfos[2],1,FWGETTAMFILIAL)
			cCodCha:= Rtrim(Substr(aInfos[2],FWGETTAMFILIAL+1))
		Else
			cFilAux:= Substr(aInfos[2],1,FWGETTAMFILIAL)
			cCodCha:= Rtrim(Substr(aInfos[2],FWGETTAMFILIAL+1))
		Endif
		
		If (cTab)->(DbSeek(cFilAux+cCodCha))
			aAux:= fArrayIde(cTab)
				
			For nZ := 4 To Len(aInfos)
				If aScan(aAux, aInfos[nZ]) == 0
					aAdd( aAux, aInfos[nZ])
				EndIf
			Next nZ
			
			Gp35SetAlias( cTab )
			Gp35SetFields( aAux )  
		
			IF SRA->RA_CATEFD == "901" 
				For nZ := 4 To Len(aInfos)
					If aInfos[nZ] == "RA_CATEFD"
						nPosFil := 1
					EndIf
				Next nZ

			 	If nPosFil>0         
		 			FWExecView(OemToAnsi(STR0149), "GPEA920", MODEL_OPERATION_UPDATE,,{||.T.}) //"Func. Temporário"
		 			If len(aInfos) == 4
						aDel( aDados35, oBrw:At())
						aSize(aDados35,Len(aDados35)-1)
			
						oBrw:SetArray(aDados35)
						oBrw:Refresh(.T.)     
						Return()
					Endif
				Endif
			Endif

			IF SRA->RA_CATEFD == "106" .and. SRA->RA_TPCONTR == "2"
				For nZ := 4 To Len(aInfos)
					If aInfos[nZ] == "RA_CATEFD"
						nPosFil := 1
					EndIf
				Next nZ

			 	if nPosFil>0   
		 			FWExecView(OemToAnsi(STR0150), "GPEA927", MODEL_OPERATION_UPDATE,,{||.T.}) //"Func. Temporário"
				endif    
	 			if len(aInfos) == 4
					aDel( aDados35, oBrw:At())
					aSize(aDados35,Len(aDados35)-1)
		
					oBrw:SetArray(aDados35)
					oBrw:Refresh(.T.)     
					Return()
				Endif
			Endif
			
			If FWExecView(STR0015,"VIEWDEF.GPEM035",MODEL_OPERATION_UPDATE,,{||.T.},,10)==0
				//--------------
				// atualiza os dados do array
				
				lIncons := .F. // ainda tem inconsistencia                
                if len(aInfos)>3    
					for nI := 4 to len(aInfos)
						if empty(&(ctab+"->"+aInfos[nI]))
							lIncons := .T.				  
						endif
					next nI
				Endif
				
				if !lIncons  // preencheu todos os campos
					aDel( aDados35, oBrw:At())
					aSize(aDados35,Len(aDados35)-1)
				Endif
				
				oBrw:SetArray(aDados35)
				oBrw:Refresh(.T.)
			EndIf
		EndIf
	Endif
EndIf                              
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ModelDef    ºAutor  ³Gustavo M.		   º Data ³  27/05/14 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Definição do modelo de Dados				  				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPEM035			                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ModelDef()

Local oModel := Nil
Local oStr1:= mldoStr1Str(1)

oModel := MPFormModel():New('GPEM035')
oModel:addFields('MASTER',,oStr1)
oModel:SetPrimaryKey({})
oModel:SetDescription('Model')
oModel:getModel('MASTER'):SetDescription('Model')

Return oModel

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³mldoStr1Str ºAutor  ³Gustavo M.		   º Data ³  27/05/14 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna estrutura do tipo FWformModelStruct				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPEM035			                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function mldoStr1Str()

Local oStruct := FWFormModelStruct():New()

oStruct:AddTable(cChargeTab,,'Fake')
oStruct:AddField('Fake','Fake' , 'FLD_TST', 'C', 1, 0, , , {}, .F., , .F., .F., .F., , )

MontaStruct( 1, oStruct, aChargeFlds )

Return oStruct
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ViewDef     ºAutor  ³Gustavo M.		   º Data ³  27/05/14 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Definição do interface									  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPEM035			                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ViewDef()

Local oView
Local oModel := ModelDef()
Local oStr1:= viewoStr1Str(1)
Local bBloc		:= {|oView| CallVA010(aDados35[oBrw:At()][2])}


oView := FWFormView():New()
           
oView:SetModel(oModel)
oView:AddField('FORM1' , oStr1,'MASTER' ) 
oView:AddUserButton(OemToAnsi(STR0148),"botao",bBloc,OemToAnsi(STR0148))  


oView:CreateHorizontalBox( 'BOXFORM1', 100)
oView:SetOwnerView('FORM1','BOXFORM1')
     
Return oView

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |Gp35SetAliasºAutor  ³Gustavo M.		   º Data ³  27/05/14 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Define o alias				  							  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPEM035			                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Gp35SetAlias( cTabUse )

cChargeTab := cTabUse

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Gp35SetFieldºAutor  ³Gustavo M.		   º Data ³  27/05/14 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Define os campos inconsistentes							  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPEM035			                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Gp35SetFields( aFlds )

aChargeFlds := aClone(aFlds)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MontaStruct ºAutor  ³Gustavo M.		   º Data ³  27/05/14 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta a estrutura.										  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPEM035			                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MontaStruct( nTipo, oStr, aCpos )
                
Local nI       := 0
Local nK       := 0
Local aVirCols := {}
Local aSave    := GetArea()
Local aSaveSX3 := SX3->( GetArea() )
Local cOrdem   := '03'
Local aOpcs    := {}
Local bValid   := Nil
Local cTab     := FwTabPref(aCpos[1])
Local i:= 0

DEFAULT nTipo := 1

If nTipo == 1
	For nK := 1 To Len( aCpos )
	
		SX3->( DbSetOrder( 2 ) ) //X3_CAMPO

		If SX3->( DbSeek( Padr( aCpos[nK], 10 ) ) )
			
		   	If nK <= 3 .Or. (Substr(aCpos[nK],1,2) == "PJ"  .And. nK == 4)
				lNoUpdate := .T.
			Else
				lNoUpdate := .F.
			Endif  
			        
			lObrigat  := .F.
			
			If !Empty(Rtrim(SX3->X3_VALID)) 
				bValid := &('{|a,b,c,d,e| FWInitCpo(a,b,c,d),lRet := '+Rtrim(SX3->X3_VALID)+',FWCloseCpo(a,b,c,lRet,.T.),lRet}')
			Else
				bValid := {||.T.}
			EndIf  
			                       
			IF aCpos[nK] == "RA_DATCHEG"
				bValid := {||.T.}
			Endif

			If !Empty(Rtrim(SX3->X3_WHEN))
			   	bWhen := &('{|a,b,c,d,e| FWInitCpo(a,b,c,d),lRet := '+Rtrim(SX3->X3_WHEN)+',FWCloseCpo(a,b,c,lRet,.T.),lRet}')	
			Else
				bWhen := {||.T.}
			EndIf                       

			IF aCpos[nK] == "RA_PORTDEF"
					bWhen := {||.T.}
			Endif
			
			IF aCpos[nK] == "RA_CLASEST"
					bWhen := {||.T.}
			Endif
			        
	   		aOpcs :={}
		 
			If !Empty(X3CBox()) 
				aOpcs := StrToKArr(RTrim(X3CBox()+";"), ";" )
				for i:= 1 to len(aOpcs)
					if substr(aOpcs[i],1,1)= " "
						aOpcs[i] := substr(aOpcs[i],2,41)				              
					Endif
				Next i					
                 
				aAdd(aOpcs," ")
			Endif
			
			
			oStr:AddField( X3Titulo(), ; // cTitle // 'Mark'
							X3Descric(), ; // cToolTip // 'Mark'
							Rtrim(aCpos[nK]), ; // cIdField
							Rtrim(SX3->X3_TIPO), ; // cTipo
							SX3->X3_TAMANHO, ; // nTamanho
							SX3->X3_DECIMAL, ; // nDecimal
							bValid, ; // bValid
							bWhen, ; // bWhen
							aOpcs, ; // aValues
							lObrigat, ; // lObrigat
							Nil, ; // bInit
							Nil, ; // lKey
							lNoUpdate, ; // lNoUpd
							.F. ) // lVirtual
		EndIf
	
	Next nI
	
	DbSelectArea('SX3')
	SX3->( DbSetOrder( 1 ) ) // X3_TABELA+X3_ORDEM
	SX3->( DbSeek( cTab) )
	
	While SX3->(!EOF()) .And. SX3->X3_ARQUIVO==cTab 
			
		If aScan( aCpos, RTrim(SX3->X3_CAMPO))==0
			SX3->( DbSetOrder( 1 ) ) // X3_ALIAS

	   		 aOpcs :={}

			  		oStr:AddField( X3Titulo(), ; // cTitle // 'Mark'
								X3Descric(), ; // cToolTip // 'Mark'
								RTrim(SX3->X3_CAMPO), ; // cIdField
								Rtrim(SX3->X3_TIPO), ; // cTipo
								SX3->X3_TAMANHO, ; // nTamanho
								SX3->X3_DECIMAL, ; // nDecimal
								bValid, ; // bValid
								{||.T.}, ; // bWhen
								aOpcs, ; // aValues
								.F., ; // lObrigat
								Nil, ; // bInit
								Nil, ; // lKey
								.F., ; // lNoUpd
								.F. ) // lVirtual			
			
		EndIf
		SX3->(DbSkip())
	End
	
Else
	oStr:AddGroup( "GRP_TRABALHADOR_01", STR0016, "", 2 ) // "Informacoes do Registro"
	oStr:AddGroup( "GRP_TRABALHADOR_02", STR0017, "", 2 ) // "Campos Inconsistentes"   
	    
	aCmpGrp:= fArrayIde(cTab)

	For nK := 1 To Len( aCpos )
		
		SX3->( DbSetOrder( 2 ) ) //X3_CAMPO
		
		If SX3->( DbSeek( Padr( aCpos[nK], 10 ) ) )
			
			cOrdem := Soma1(cOrdem)

	   		 aOpcs :={}

			If !Empty(X3CBox())  
				aOpcs := StrToKArr(RTrim(X3CBox()+";"), ";" )                 
				for i:= 1 to len(aOpcs)
					if substr(aOpcs[i],1,1)= " "
						aOpcs[i] := substr(aOpcs[i],2,41)				              
					Endif
				Next i					

				aAdd(aOpcs," ")
			Endif  


			IF aCpos[nK] == "RA_PORTDEF" 
				oStr:AddField( aCpos[nK], ; // cIdField
								cOrdem, ; // cOrdem
								X3Titulo(), ; // cTitulo
								X3Descric(), ; // cDescric
								{}, ; // aHelp
								RTrim(SX3->X3_TIPO), ; // cType
								RTrim(SX3->X3_PICTURE), ; // cPicture
								Nil, ; // nPictVar
								RTrim("SRADEF"), ; // Consulta F3
								.T., ; // lCanChange
								'01', ; // cFolder
								Nil, ; // cGroup
								aOpcs, ; // aComboValues
								1, ; // nMaxLenCombo
								Nil, ; // cIniBrow
								.F., ; // lVirtual
								RTrim(SX3->X3_PICTVAR) ) // cPictVar
			elseif aCpos[nK] == "RA_CLASEST"
				oStr:AddField( aCpos[nK], ; // cIdField
								cOrdem, ; // cOrdem
								X3Titulo(), ; // cTitulo
								X3Descric(), ; // cDescric
								{}, ; // aHelp
								RTrim(SX3->X3_TIPO), ; // cType
								RTrim(SX3->X3_PICTURE), ; // cPicture
								Nil, ; // nPictVar
								RTrim("SRACLA"), ; // Consulta F3
								.T., ; // lCanChange
								'01', ; // cFolder
								Nil, ; // cGroup
								aOpcs, ; // aComboValues
								1, ; // nMaxLenCombo
								Nil, ; // cIniBrow
								.F., ; // lVirtual
								RTrim(SX3->X3_PICTVAR) ) // cPictVar
			ELSE
				oStr:AddField( aCpos[nK], ; // cIdField
								cOrdem, ; // cOrdem
								X3Titulo(), ; // cTitulo
								X3Descric(), ; // cDescric
								{}, ; // aHelp
								RTrim(SX3->X3_TIPO), ; // cType
								RTrim(SX3->X3_PICTURE), ; // cPicture
								Nil, ; // nPictVar
								RTrim(SX3->X3_F3), ; // Consulta F3
								.T., ; // lCanChange
								'01', ; // cFolder
								Nil, ; // cGroup
								aOpcs, ; // aComboValues
								1, ; // nMaxLenCombo
								Nil, ; // cIniBrow
								.F., ; // lVirtual
								RTrim(SX3->X3_PICTVAR) ) // cPictVar
							
			ENDIF
									
		EndIf
   				
		If aScan(aCmpGrp, aCpos[nK]) == 0
			oStr:SetProperty(aCpos[nK],MVC_VIEW_GROUP_NUMBER,"GRP_TRABALHADOR_02")
		Else
			oStr:SetProperty(aCpos[nK],MVC_VIEW_GROUP_NUMBER,"GRP_TRABALHADOR_01")
		Endif 
	
	Next nK

EndIf

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³viewoStr1StrºAutor  ³Gustavo M.		   º Data ³  27/05/14 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna estrutura do tipo FWFormViewStruct				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPEM035			                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function viewoStr1Str(nRet)

Local oStruct := FWFormViewStruct():New()

MontaStruct( 2, oStruct, aChargeFlds,nRet )

return oStruct
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fCamposSRA  ºAutor  ³Gustavo M.		   º Data ³  27/05/14 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna os campos e descrições da SRA.					  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPEM035			                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fCamposSRA(cDesc)

Local aArea 	:= GetArea()
Local aSRA		:= {}
Local cCampos   := ""
Local nB		:= 0

Default cDesc := ""

cCampos:= "RA_CIC|RA_NOMECMP|RA_NOME|RA_SEXO|RA_RACACOR|RA_GRINRAI|RA_NASC|RA_CPAISOR|RA_NACIONC|"
cCampos+= "RA_ADMISSA|RA_ESTCIVI|RA_CATEFD|RA_PIS|RA_VIEMRAI|RA_TPPREVI|RA_TPJORNA|RA_TPCONTR|RA_CC|RA_OPCAO|RA_CARGO|RA_CATFUNC|" 
cCampos+= "RA_LOGRTP|RA_LOGRDSC|RA_ESTADO|RA_CODMUN|RA_CEP|RA_MUNICIP|RA_DATCHEGA|RA_CASADBR|RA_FILHOBR|"
cCampos+= "RA_PORTDEF|RA_TPJORNA|RA_REGRA|RA_SEQTURN|RA_EAPOSEN|RA_CODCBO|RA_ESTCIVI|RA_RESEXT|RA_TPDEFFI|RA_CLASEST|"


While nB < Len(cCampos)
	nAt:= At("|",cCampos)
	cCampo := SubStr(cCampos,1,nAt-1)
	cCampos:= SubStr(cCampos,nAt+1)
	cDesc:= Posicione('SX3',2,cCampo,'X3DESCRIC()')
	aAdD(aSRA,{cCampo,cDesc})
EndDo

RestArea(aArea)
    
Return(aSRA)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fSearchSRA  ºAutor  ³Gustavo M.		   º Data ³  27/05/14 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Procura os campos na SRA.									  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPEM035                                          			  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fSearchSRA(cDesc,aSra)
	
Local cCampo:= ""
Local nPos  := 0
	
nPos:= aScan(aSra,{|x|AllTrim(cDesc)$x[2] })
If nPos > 0
    cCampo:= aSra[nPos][1]
Endif  

Return cCampo 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fArrayIde   ºAutor  ³Gustavo M.		   º Data ³  27/05/14 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Carrega campos identificadores.							  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPEM035                                          			  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fArrayIde(cTab)

Do Case
    Case cTab == "SRV"
    	aCpId := StrToKArr("RV_FILIAL|RV_COD|RV_DESC|","|")
    Case cTab == "CTT"
        aCpId := StrToKArr("CTT_FILIAL|CTT_CUSTO|CTT_DESC01|","|")
    Case cTab == "RE0"
        aCpId:= StrToKArr("RE0_FILIAL|RE0_NUM|RE0_DESCR|","|")
    Case cTab == "SRA"
    	aCpId:= StrToKArr("RA_FILIAL|RA_MAT|RA_NOME|","|")    
	Case cTab == "SRJ"
		aCpId:= StrToKArr("RJ_FILIAL|RJ_FUNCAO|RJ_DESC|","|")
	Case cTab == "SPJ"
		aCpId:= StrToKArr("PJ_FILIAL|PJ_TURNO|PJ_SEMANA|PJ_DIA|","|")
End Case

Return(aCpId)
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fCriPerg  ³ Autor ³Gustavo M.			    ³ Data ³31/05/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Verifica a existencia da pergunta criando-a caso nao        ³±±
±±³          ³exista.                                                     ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM035   					                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß 
*/
Static Function fCriPerg(cPerg)

Local cKey  	:= ""
Local aHelpPor  := {}
Local aArea		:= GetArea()

//Tratamento para tamanho do grupo de perguntas
cPerg := PadR(cPerg, 10)

SX1->(dbSetOrder(1))

//Verifica a existencia do grupo de perguntas e adiciona se necessario
If SX1->(!MsSeek(cPerg))
	
	If cPerg == 'GPM035    '
	
		//     cGrupo cOrdem  cPergunt                	cPerSpa                   			cPerEng                 cVar      cTipo  nTamanho   nDecimal    nPresel     cGSC    cValid          	cF3     cGrpSx  cPyme  cVar01     cDef01 			  cDefSpa1 		  	cDefEng1 		  	cCnt01  cDef02  			  cDefSpa2 			   cDefEng2 	    cDef03 				  cDefSpa3 			 cDefEng3 			  cDef04 	  cDefSpa4    cDefEng4    cDef05      cDefSpa5    cDefEng5    aHelpPor    aHelpEng   	 aHelpSpa 				cHelp
		PutSx1(cPerg, "01",	  "Filial de ?"			, "¿De Sucursal ?     "			, "From Branch ?  "	, "MV_CH1", "C",  008		, 00		, 00		, "G"	, ""			, "XM0"	, "033"   	, "S",  "MV_PAR01", ""	, "", ""	, ""	, ""	, "", "", ""	, ""	, ""	, ""		, ""		, ""		, ""		, ""		, ""		, aHelpPor		, aHelpPor		, aHelpPor,  ".RHFILDE.")
	    PutSx1(cPerg, "02",   "Filial Ate ?" 		, "¿A Sucursal ?   "        	, "To Branch ?  "  	, "MV_CH2", "C",  008       , 00		, 00		, "G"	, "NaoVazio()"	, "XM0"	, "033"   	, "S",  "MV_PAR02", ""	, "", ""	, ""	, ""	, "", "", ""	, ""	, ""	, ""		, ""		, ""		, ""		, ""		, ""		,aHelpPor 		, aHelpPor		,aHelpPor ,	".RHFILAT." )
		
		//PERGUNTA 03
		cKey := ".GPM03503." //Tabelas de Integracao	
		aHelpPor :=	{"Selecionar as tabelas para verificação ",;
					"de inconsistências do e-social"}
		PutSX1Help(cKey, aHelpPor, aHelpPor, aHelpPor, .T.)
		PutSx1(cPerg, "03",	  "Tabelas    ?"       			, "¿Tablas      ?"        			, "Tables      ?"   	, "MV_CH3", "C",  020    	, 00		, 00		, "G"	, "fTabelas()" 		, ""   	, ""   	, "S",  "MV_PAR03", ""				, ""				, ""				, "*****"	, ""				, ""				 , ""			  , ""					, ""				, ""				, ""		, ""		, ""		, ""		, ""		, ""		, aHelpPor		, aHelpPor		, aHelpPor, 	   ".GPM03503.")
	
	ElseIf cPerg == "GPM035A   "
	
	//     	   cGrupo cOrdem  cPergunt                	cPerSpa                   	cPerEng                 cVar      	cTipo  nTamanho   nDecimal    nPresel     cGSC    cValid          cF3     cGrpSx     cPyme  cVar01     cDef01 			  cDefSpa1 		  	cDefEng1 		  	cCnt01  cDef02  			  cDefSpa2 			   cDefEng2 	    cDef03 				  cDefSpa3 			 cDefEng3 			  cDef04 	  cDefSpa4    cDefEng4    cDef05      cDefSpa5    cDefEng5    aHelpPor    aHelpEng   	 aHelpSpa 				cHelp
		PutSx1(cPerg, "01",	  "Matricula De ?"			, "¿De Matricula ?"			, "Registration from ?"	, "MV_CH3", "C",  006		, 00		, 00		, "G"	, ""			, "SRA"	, ""   		, "S",  "MV_PAR01", ""	, "", ""	, ""	, ""	, "", "", ""	, ""	, ""	, ""		, ""		, ""		, ""		, ""		, ""		, aHelpPor		, aHelpPor		, aHelpPor,  ".RHMATD.")
	    PutSx1(cPerg, "02",   "Matricula Ate ?" 		, "¿A Matricula ?"        	, "Registration to ?"  	, "MV_CH4", "C",  006       , 00		, 00		, "G"	, "NaoVazio()"	, "SRA"	, ""   		, "S",  "MV_PAR02", ""	, "", ""	, ""	, ""	, "", "", ""	, ""	, ""	, ""		, ""		, ""		, ""		, ""		, ""		,aHelpPor 		, aHelpPor		,aHelpPor ,	 ".RHMATA." )
		PutSx1(cPerg, "03",	  "Centro de Custo de ?"	, "¿De Centro de Costo ?"	, "Cost Center from ?"	, "MV_CH5", "C",  009		, 00		, 00		, "G"	, ""			, "CTT"	, "004"   	, "S",  "MV_PAR03", ""	, "", ""	, ""	, ""	, "", "", ""	, ""	, ""	, ""		, ""		, ""		, ""		, ""		, ""		, aHelpPor		, aHelpPor		, aHelpPor,  ".RHCCDE.")
	    PutSx1(cPerg, "04",   "Centro de Custo Ate ?" 	, "¿A Centro de Costo ?"    , "Cost Center to ?"  	, "MV_CH6", "C",  009       , 00		, 00		, "G"	, "NaoVazio()"	, "CTT"	, "004"   	, "S",  "MV_PAR04", ""	, "", ""	, ""	, ""	, "", "", ""	, ""	, ""	, ""		, ""		, ""		, ""		, ""		, ""		,aHelpPor 		, aHelpPor		,aHelpPor ,	 ".RHCCAT." )
		PutSx1(cPerg, "05",	  "Nome de ?"		   		, "¿De Nombre ?"			, "Name from ?"			, "MV_CH7", "C",  030		, 00		, 00		, "G"	, ""			, ""	, ""   		, "S",  "MV_PAR05", ""	, "", ""	, ""	, ""	, "", "", ""	, ""	, ""	, ""		, ""		, ""		, ""		, ""		, ""		, aHelpPor		, aHelpPor		, aHelpPor,  ".RHNOMED.")
		PutSx1(cPerg, "07",   "Nome Ate ?" 	   	   		, "¿A Nombre ?"        		, "Name to ?"  			, "MV_CH8", "C",  030       , 00		, 00		, "G"	, "NaoVazio()"	, ""	, ""   		, "S",  "MV_PAR06", ""	, "", ""	, ""	, ""	, "", "", ""	, ""	, ""	, ""		, ""		, ""		, ""		, ""		, ""		,aHelpPor 		, aHelpPor		,aHelpPor ,	 ".RHNOMEA." )
		PutSx1(cPerg, "08",	  "Categorias ?"		   		, "¿Categorias ?"			, "Categories ?"		, "MV_CH9", "C",  015		, 00		, 00		, "G"	, "fCategoria()", ""	, ""   		, "S",  "MV_PAR07", ""	, "", ""	, "************"	, ""	, "", "", ""	, ""	, ""	, ""		, ""		, ""		, ""		, ""		, ""		, aHelpPor		, aHelpPor		, aHelpPor,  ".RHCATEG.")
	    PutSx1(cPerg, "09",   "Situações ?" 			, "¿Situaciones ?"        	, "Situations ?"  		, "MV_CHA", "C",  005       , 00		, 00		, "G"	, "fSituacao()"	, ""	, ""   		, "S",  "MV_PAR08", ""	, "", ""	, "*****"	, ""	, "", "", ""	, ""	, ""	, ""		, ""		, ""		, ""		, ""		, ""		,aHelpPor 		, aHelpPor		,aHelpPor ,	 ".RHSITUA." )
   
	ElseIf cPerg == "GPM035B   "
	
	//     cGrupo cOrdem  cPergunt                	cPerSpa                   		cPerEng                 cVar      cTipo  nTamanho   nDecimal    nPresel     cGSC    cValid          	cF3     cGrpSx  cPyme  cVar01     cDef01 			  cDefSpa1 		  	cDefEng1 		  	cCnt01  cDef02  			  cDefSpa2 			   cDefEng2 	    cDef03 				  cDefSpa3 			 cDefEng3 			  cDef04 	  cDefSpa4    cDefEng4    cDef05      cDefSpa5    cDefEng5    aHelpPor    aHelpEng   	 aHelpSpa 				cHelp
		PutSx1(cPerg, "01",	  "Centro de Custo de ?"	, "¿De Centro de Costo ?"		, "Cost Center from ?"	, "MV_CH3", "C",  009		, 00		, 00		, "G"	, ""			, "CTT"	, "004"   	, "S",  "MV_PAR001", ""	, "", ""	, ""	, ""	, "", "", ""	, ""	, ""	, ""		, ""		, ""		, ""		, ""		, ""		, aHelpPor		, aHelpPor		, aHelpPor,  ".RHCCDE.")
	    PutSx1(cPerg, "02",   "Centro de Custo Ate ?" 	, "¿A Centro de Costo ?"    	, "Cost Center to ?"  	, "MV_CH4", "C",  009       , 00		, 00		, "G"	, "NaoVazio()"	, "CTT"	, "004"   	, "S",  "MV_PAR002", ""	, "", ""	, ""	, ""	, "", "", ""	, ""	, ""	, ""		, ""		, ""		, ""		, ""		, ""		,aHelpPor 		, aHelpPor		,aHelpPor ,	 ".RHCCAT." )

	Endif
	
EndIf

RestArea(aArea)

Return()
 
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fAuxPro	³ Autor ³Gustavo M.			    ³ Data ³31/05/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Monta os Processos Selecionados.					          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM035  					                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß 
*/
Function fAuxPro(cVar,lImprime,nChamada)

Local aCod	:= {}
Local nX	:= 0  

Default cVar := MV_PAR03
Default lImprime:= .F.   
Default nChamada := 1


For nX:=1 to Len(cVar)
	If !Empty(SubStr(cVar,nX,1)) .And. SubStr(cVar,nX,1) <> '*' 
		aAdD(aCod,.T.)
	Else
		aAdD(aCod,.F.)
	Endif
Next      

nChamada := 1  
if cPergAux == "GPM035A"
	nChamada := 2 //Filtro de Funcionari
elseif cPergAux == "GPM035B"                                                
	nChamada := 3 //Filtro de cCusto
endif
if !IsInCallStack("fFiltraCC") .and. !IsInCallStack('fFiltraFunc')     
	cPergAux := ''
	nChamada := 1  
Endif


fGp35Pro({},aCod,dDataBase,"",lImprime,nChamada)      

Return

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fFiltraFun³ Autor ³Gustavo M.			    ³ Data ³10/07/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Filtra os funcionários							          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM035  					                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß 
*/                                                            
Function fFiltraFunc(oBrw) 

Pergunte("GPM035",.F.)
cOpcoes := MV_PAR03

If MsgYesNo(OemtoAnsi(STR0023),OemtoAnsi(STR0004)) // "Deseja filtrar os funcionarios?"###"Atencao"
	oBrw:deActivate()                       
	aSize(aDados35,0)
	aDados35 := Nil
	oBrw:_OOWNER:END()
	
	Pergunte("GPM035A",.T.)
	cPergAux:= 'GPM035A'
	fAuxPro(cOpcoes)
Endif  

Return
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fFiltraCC	³ Autor ³Gustavo M.			    ³ Data ³10/07/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Filtra os centro de custos						          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM035  					                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß 
*/                                                            
Function fFiltraCC(oBrw)

Pergunte("GPM035",.F.)
cOpcoes := MV_PAR03

	If MsgYesNo(OemtoAnsi(STR0024),OemtoAnsi(STR0004)) // "Deseja filtrar os centro de custos?"###"Atencao"
		oBrw:deActivate()                       
		aSize(aDados35,0)
		aDados35 := Nil
		oBrw:_OOWNER:END()
		Pergunte("GPM035B",.T.)
		cPergAux := 'GPM035B'                
		fAuxPro(cOpcoes)
	Endif  
Return
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fImprIncon³ Autor ³Gustavo M.			    ³ Data ³10/07/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Imprime as inconsistencias demonstradas na tela.	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM035  					                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß 
*/
Function fImprIncon(oBrw)

//Pergunte("GPM035",.F.)
//cOpcoes := MV_PAR03

If MsgYesNo(OemtoAnsi(STR0025),OemtoAnsi(STR0004)) // "Deseja imprimir as inconsistências demonstradas na tela?"###"Atencao"
	oBrw:deActivate()                       
	aSize(aDados35,0)
	aDados35 := Nil
	oBrw:_OOWNER:END()  
	//fAuxPro(cOpcoes,.T.)
	If Empty(cPergAux) .Or. cPergAux == 'GPM035'
		nChamada := 1
		fAuxPro(MV_PAR03,.T.)
	ElseIf cPergAux == 'GPM035A' 
		Pergunte("GPM035A",.F.)
		nChamada := 2
		fAuxPro(cOpcoes,.T.)
	ElseIf cPergAux == "GPM035B" 
		Pergunte("GPM035B",.F.)
		nChamada := 3
		fAuxPro(cOpcoes,.T.)
	Endif 
Endif

Return
/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fLimpFiltr³ Autor ³Gustavo M.			    ³ Data ³10/07/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Limpa o Filtro.									          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM035  					                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß 
*/
Function fLimpFiltr(oBrw)

If MsgYesNo(OemtoAnsi(STR0026),OemtoAnsi(STR0004)) // "Deseja limpar o filtro?"###"Atencao"
	oBrw:deActivate()                       
	aSize(aDados35,0)
	aDados35 := Nil
	oBrw:_OOWNER:END()
	Pergunte("GPM035",.F.)
	cPergAux:="GPM035"
	fAuxPro(MV_PAR03)
Endif 

Return


/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fGp35Pro  ³ Autor ³ Alessandro Santos     ³ Data ³03/02/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Executas a integracao dos Processos de Integracao com TAF e ³±±
±±³          ³as geracoes de logs.                                        ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³ fGp53Pro()                                           	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³                                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM023   					                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Function fGp35Pro(aArrayFil, aCheck, dDataRef, cProcesso, lImprime,nChamada)

Local aArea			:= GetArea()
Local cPerg1	 	:= If(Type("cPerg")=="C",cPerg,"GPEM023")
Local nI			:= 0
Local aDados		:= {}
Local aTitle		:= {}
Local aFilInTaf		:= {}

Local dDataRef 	:= IF(cPerg1 == 'GPEM023',dDataRef,dDataBase) //Data de Referencia 
Local nOpca     := IF(cPerg1 == 'GPEM023',IIF(cProcesso == STR0114, 1, IIF(cProcesso == STR0115, 2, 3)),2) //Opcao de Processamento
Local cMesAno 	:= STRZERO(MONTH(dDataRef), 2) + STRZERO(YEAR(dDataRef), 4)

Private aLogProc	:= {}

Default lImprime:= .F.        
Default nChamada := 1

//Adiciona titulo para Log
Aadd(aTitle, OemToAnsi(STR0002)) //##"Monitoramento Envio de Eventos - TAF" 

//Busca grupos de filiais para envio
fGp35Cons(aFilInTaf, aArrayFil)	

//Efetua cargas iniciais para todas as filiais
For nI := 1 To Len(aFilInTaf)
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ S-1010 - Rubricas ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If aCheck[1]
		fCargRubr(cMesAno, nOpcA, aLogProc, dDataRef, aDados, aFilInTaf[nI])
	EndIf
	
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Lotacoes/Departamentos/portuarios ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	//Rotina para carga inicial TAF - Lotacoes/Departamentos
	If aCheck[2]
		fCargLota(cMesAno, nOpcA, aLogProc, dDataRef, aDados, aFilInTaf[nI],nChamada)
		fObraCTT(cMesAno, nOpcA, aLogProc, dDataRef, aDados, aFilInTaf[nI],nChamada)
		fCargPort(cMesAno, nOpcA, aLogProc, dDataRef, aDados, aFilInTaf[nI],nChamada)
	EndIf
	
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ S-1030 - Cargos ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If aCheck[3] 
		fCargFunc(cMesAno, nOpcA, aLogProc, dDataRef, aDados, aFilInTaf[nI])
	EndIf
	
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ S-1040 - Funcoes ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	/*If aCheck[4] 
		fCargCargo(cMesAno, nOpcA, aLogProc, dDataRef, aDados, aFilInTaf[nI])
	EndIf*/
	
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ S-1050 - Horarios/Turnos de Trabalho ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If aCheck[4] 
		fCargHorar(cMesAno, nOpcA, aLogProc, dDataRef, aDados, aFilInTaf[nI])
	EndIf
	
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ S-1070 - Processos ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If aCheck[5]
		fCargProc(cMesAno, nOpcA, aLogProc, dDataRef, aDados, aFilInTaf[nI])
	EndIf
	
Next nI

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ S-2100 - Cadastramento Inicial do Vinculo ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If aCheck[6]
	fCargVI(cMesAno, nOpcA, aLogProc, dDataRef, aDados, aFilInTaf, nChamada)
EndIf

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ S-2300- Trabalhador sem Vinculo ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If aCheck[7]
	fCargTSV(cMesAno, nOpcA, aLogProc, dDataRef, aDados, aFilInTaf,nChamada)
EndIf

If Len(aLogProc) > 0
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Apresenta com Log de erros ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If lImprime
		fMakeLog({aLogProc}, aTitle, Nil, Nil, cPerg1, OemToAnsi(STR0047), "M", "P",, .F.)
	Else
		fTrataLog(aLogProc)
	Endif
Else
	MsgAlert(OemToAnsi(STR0070)) //##"Não existem informações para serem impressas"
EndIf


RestArea(aArea)	

Return()

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fCargRubr ³ Autor ³ Alessandro Santos     ³ Data ³03/02/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Realiza carga das tabelas de rubricas para o TAF            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³ fCargRubr()                                          	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³                                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM023						                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Static Function fCargRubr(cMesAno, nOpcA, aLogProc, dDataRef, aDados, aFilInTaf)				  

Local oModel     	:= Nil
Local aArea		 	:= GetArea()
Local aAreaSRV    	:= SRV->(GetArea())
Local cAliasSRV  	:= GetNextAlias()
Local aIncons    	:= {}     
Local lSemFilial 	:= .F.
Local cFilEnv		:= aFilInTaf[2]
Local cMenIni   	:= ""
Local cMsgLog		:= ""
Local cQryWhere  	:= "%"
Local lContinua 	:= .T.   
Local cFilDe:= ""
Local cFilAte:= ""

//Tratamento de compartilhamento da tabela SRV
If FWModeAccess("SRV", 1) == "C" .AND. FWModeAccess("SRV", 2) == "C" .AND. FWModeAccess("SRV", 3) == "C" //SRV compartilhada							 
	lSemFilial := .T.								
EndIf	

If !Empty(cFilEnv)			
	//Busca informacoes SRV - Verbas	
	#IFDEF TOP
		If !ExeInAs400()																					
			// Define o tipo de verbas a serem consideradas  
	   		Pergunte("GPM035",.F.)
	   		cFilde := MV_PAR01
	   		cFilAte := MV_PAR02 
			cQryWhere += "(RV_COD <> '' AND RV_FILIAL >= '" + xFilial("SRV",cFilDe) + "' AND RV_FILIAL <= '" + xFilial("SRV",cFilAte) + "')%"
					
			//Query para buscar informacoes de processos e varas		
			BeginSql alias cAliasSRV
				SELECT 
					RV_FILIAL, RV_COD, RV_DESC, RV_DESCDET, RV_NATUREZ, RV_TIPOCOD, RV_DSRHE, RV_MED13, RV_MEDFER, RV_MEDAVI, 
					RV_PERC,    
					RV_INCCP, RV_INCIRF, RV_INCFGTS, RV_INCSIND
				FROM 
					%table:SRV% SRV									
				WHERE 
					%exp:cQryWhere% AND SRV.%notDel% 												
	   			ORDER BY 
	   				SRV.RV_FILIAL, SRV.RV_COD
			EndSql
	
			dbSelectArea(cAliasSRV)
		EndIf
	#ELSE																					
		cAliasSRV := "SRV"
		dbSelectArea(cAliasSRV)												
	#ENDIF
	
	//Posiciona no inicio do arquivo
	(cAliasSRV)->(dbGoTop())
	
	//Inicializa regua de processamento	
	ProcRegua((cAliasSRV)->(RecCount()))
		          		  				
	While (cAliasSRV)->(!EOF())								
		//Verifica filiais					 			
		lContinua := .T.
		
		If lContinua								
			//Tratamento para Codigo da Rubrica
			cCodRubr := IIf(lSemFilial,(cAliasSRV)->RV_COD, (cAliasSRV)->RV_FILIAL+(cAliasSRV)->RV_COD)
																															
			//Verificacao da condicao do registro para DBF
			If Empty(cMenIni)
				cMenIni := OemToAnsi(STR0045) //##"Inconsistências de Rúbricas:"						
				aAdd(aLogProc, cMenIni)
				aAdd(aLogProc, "")
				aAdd(aLogProc, "")
			EndIf

			fG17VSRV(cAliasSRV) // se voltar false significa inconsistencia
			//Incrementa regua
			IncProc(OemToAnsi(STR0069) + " " + cCodRubr)
		EndIf			
		
		(cAliasSRV)->(dbSkip())		 	    						
	EndDo							                                                    
Else
	//Grava log
	cMsgLog := OemToAnsi(STR0126) + " - " + OemToAnsi(STR0032) + OemToAnsi(aIncons[1]) //##"Rubrica" ##"Falha no envio ao TAF: "
EndIf	

//Fecha alias em uso
#IFDEF TOP
	If (Select(cAliasSRV) > 0)
		(cAliasSRV)->(dbCloseArea())
	EndIf						
#ENDIF

RestArea(aAreaSRV)
RestArea(aArea)

Return()

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fCargLota ³ Autor ³ Alessandro Santos     ³ Data ³03/02/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Realiza carga das tabelas de lotacoes para o TAF            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³ fCargLota()                                          	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³                                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM023   					                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Static Function fCargLota(cMesAno, nOpcA, aLogProc, dDataRef, aDados, aArrayFil,nChamada)				  

Local cMenIni     	:= ""
Local cMsgLog		:= "" 
Local cFilEnv		:= aArrayFil[2]   
Local lSemFilial 	:= .F.
Local lContinua		:= .T.
Local aArea		 	:= GetArea()
Local aAreaCTT  	:= CTT->(GetArea())
Local cAliasCTT  	:= GetNextAlias()
Local aIncons    	:= {}  
Local cQryWhere		:= "%(CTT_FILIAL >= '"+ Space(TamSx3("CTT_FILIAL")[1])+ "')%"
Local cFilDe:= ""
Local cFilAte:= ""

Default nChamada := 1


//Tratamento de compartilhamento da tabela CTT
If FWModeAccess("CTT", 1) == "C" .AND. FWModeAccess("CTT", 2) == "C" .AND. FWModeAccess("CTT", 3) == "C" //CTT compartilhada							 
	lSemFilial := .T.								
EndIf	

If !Empty(cFilEnv)
	//Busca informacoes CTT - Centro de Custo
		cQryWhere:= "%"
    	If nChamada == 1 .OR. nChamada == 2 //Sem filtro !IsInCallStack("fFiltraCC") .Or. IsInCallStack('fLimpFiltr')
	   		Pergunte("GPM035",.F.)
	   		cFilde := MV_PAR01
	   		cFilAte := MV_PAR02 
    		cQryWhere += "(CTT_FILIAL >= '" + xFilial("CTT",cFilde) + "' AND CTT_FILIAL <= '" + xFilial("CTT",cFilAte) + "') %"	
		Else
	   		Pergunte("GPM035",.F.)
	   		cFilde := MV_PAR01
	   		cFilAte := MV_PAR02 
	   		Pergunte("GPM035B",.F.)            
           	cQryWhere += "(CTT_FILIAL >= '" + xFilial("CTT",cFilde )+ "' AND CTT_FILIAL <= '" + xFilial("CTT",cFilAte) + "') AND"
           	cQryWhere += "(CTT_CUSTO >= '" + MV_PAR01 + "' AND CTT_CUSTO <= '" + MV_PAR02 + "') %"
        Endif
           	
	#IFDEF TOP
    	If !ExeInAs400()       		                                                                                                                                    
           BeginSql alias cAliasCTT
	           SELECT 
	           	CTT_FILIAL, CTT_CUSTO, CTT_NOME, CTT_TPLOT, CTT_TIPO, CTT_CEI, CTT_FPAS, CTT_CODTER, 
	           	CTT_TPINCT,	CTT_NRINCT, CTT_TPINPR, CTT_NRINPR, CTT_TIPO2, CTT_CEI2,CTT_DTEXSF
	           FROM 
	           	%table:CTT% CTT                                            
	            WHERE 
	           	CTT.%notDel% AND %exp:cQryWhere% 	           	 
	           ORDER BY 
	           	CTT.CTT_FILIAL, CTT.CTT_CUSTO
           EndSql
                
         	dbSelectArea(cAliasCTT)
       EndIf
	#ELSE 
    	cAliasCTT := "CTT"
       	dbSelectArea(cAliasCTT)       	
	#ENDIF
    
    //Posiciona no inicio do arquivo
    (cAliasCTT)->(dbGoTop())
    
    //Inicializa regua de processamento
    ProcRegua((cAliasCTT)->(RecCount()))    
                	                                                                                         
    While (cAliasCTT)->(!EOF())    	    	    			  									    	    	    	
    	//Verifica filiais					 			
		lContinua := .T.
    	
    	If lContinua .AND. (EMPTY((cAliasCTT)->CTT_DTEXSF) .OR. Stod((cAliasCTT)->CTT_DTEXSF) >= dDataBase )
	    	//Tratamento para Codigo da Lotacao
			cCodLot := IIf(lSemFilial,(cAliasCTT)->CTT_CUSTO, (cAliasCTT)->CTT_FILIAL+(cAliasCTT)->CTT_CUSTO)

			If Empty((cAliasCTT)->CTT_FPAS) .OR. Empty((cAliasCTT)->CTT_CODTER) .Or.;
				(((cAliasCTT)->CTT_TPLOT $ "02|03|04|05|06|07|08|09" .AND. (Empty((cAliasCTT)->CTT_TIPO2) .OR. Empty((cAliasCTT)->CTT_CEI2)))) .OR.Empty((cAliasCTT)->CTT_TPLOT)
			
				If Empty(cMenIni)
					cMenIni := OemToAnsi(STR0051) //##"Inconsistências de Lotações - Os campos abaixo estão vazios e são de preenchimento obrigatórios:"						
						
					aAdd(aLogProc, cMenIni)
					aAdd(aLogProc, "")
					aAdd(aLogProc, "")
				EndIf
				
				//Mensagem de log que sera gravado
				cMsgLog := OemToAnsi(STR0105) //##"Centro de Custo" 
				
				//Verifica inconsistencias								
				/*
				ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				³ Posiciona na tabela CTT - Fisica                    	 	   ³
				ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
				CTT->(dbSetOrder(1))
				CTT->(MsSeek((cAliasCTT)->CTT_FILIAL + (cAliasCTT)->CTT_CUSTO))										
				
				//Mensagem de log
		 		cMsgLog += " " + (cAliasCTT)->CTT_CUSTO + " - " + OemToAnsi(STR0125) + ": " //##"Preenchimento de campos obrigatórios"
					 									 						 						 				 												 						 						 	
				//Busca campos incosistentes
				fGp35Inco(aLogProc, 2, "CTT", @cMsgLog)
																																							
				//Efetua a gravacao do log
				//Incrementa regua
				IncProc(OemToAnsi(STR0069) + " " + cCodLot + " " + AllTrim((cAliasCTT)->CTT_NOME))
			EndIf 					 					 																				   
		EndIf
	                   	
       (cAliasCTT)->(dbSkip())                                                                                                  
	EndDo
Else		
	//Grava log
	cMsgLog := OemToAnsi(STR0052) + " - " + OemToAnsi(STR0032) + OemToAnsi(aIncons[1]) //##"Lotação" ##"Falha no envio ao TAF: "
EndIf                                                                                    

//Fecha alias em uso
#IFDEF TOP
	If (Select(cAliasCTT) > 0)
		(cAliasCTT)->(dbCloseArea())
	EndIf
#ENDIF

RestArea(aAreaCTT)
RestArea(aArea)

Return()   


/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fObraCTT  ³ Autor ³ Glaucia Messina       ³ Data ³11/06/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Realiza carga das tabelas de Obras para o TAF via CTT       ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³ fObraCTT()                                            	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³                                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM023						                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function fObraCTT(cMesAno, nOpcA, aLogProc, dDataRef, aDados, aArrayFil,nChamada)
Local aArea		 	:= GetArea()
Local aAreaCTT  	:= CTT->(GetArea())
Local cMenIni     	:= "" 
Local cCnae       	:= ""
Local cMsgLog		:= ""
Local cSubPat		:= ""
Local nI          	:= 0
Local lSemFilial 	:= .F.
Local aLogCNPJ    	:= {}
Local aIncons    	:= {}  
Local aEstObras   	:= {}
Local cAliasCTT  	:= GetNextAlias()
Local lContinua		:= .T.
Local cQryWhere		:= "%"    
Local cFilDe		:= ""
Local cFilAte		:= ""
       
Default nChamada := 1


//Tratamento de compartilhamento da tabela CTT
If FWModeAccess("CTT", 1) == "C" .AND. FWModeAccess("CTT", 2) == "C" .AND. FWModeAccess("CTT", 3) == "C" //CTT compartilhada							 
	lSemFilial := .T.								
EndIf

If nChamada == 1 .OR. nChamada == 2  //!IsInCallStack("fFiltraCC") .Or. IsInCallStack('fLimpFiltr')
	Pergunte("GPM035",.F.)
	cFilde := MV_PAR01
   	cFilAte := MV_PAR02 
    cQryWhere += "(CTT_FILIAL >= '" + xFilial("CTT",cFilde) + "' AND CTT_FILIAL <= '" + xFilial("CTT",cFilAte) + "') %"	
Else
   	Pergunte("GPM035",.F.)
   	cFilde := MV_PAR01
   	cFilAte := MV_PAR02 
   	Pergunte("GPM035B",.F.)
    cQryWhere += "(CTT_FILIAL >= '" + xFilial("CTT",cFilde) + "' AND CTT_FILIAL <= '" + xFilial("CTT",cFilAte) + "') AND"
    cQryWhere += "(CTT_CUSTO >= '" + MV_PAR01 + "' AND CTT_CUSTO <= '" + MV_PAR02 + "') %"
   	Pergunte("GPM035",.F.)
Endif
 
#IFDEF TOP
	If !ExeInAs400()       		          			                      				                                                                                                              
		BeginSql alias cAliasCTT
			SELECT 
				CTT_FILIAL, CTT_TIPO2, CTT_CEI2, CTT_FPAS, CTT_CODTER, CTT_CNAE, CTT_PERRAT, CTT_FAP,  
				CTT_PERCAC, CTT_CUSTO, CTT_TPLOT, CTT_ICTPAT
			FROM 
				%table:CTT% CTT                                            
			WHERE 
				CTT.%notDel% AND %exp:cQryWhere%                  
           ORDER BY 
           	CTT.CTT_FILIAL, CTT.CTT_CUSTO
		EndSql
                
		dbSelectArea(cAliasCTT)
	EndIf
#ELSE
	cAliasCTT := "CTT"
	dbSelectArea(cAliasCTT)       	
#ENDIF
           			
(cAliasCTT)->(dbGoTop()) //Posiciona no inicio do arquivo	
aEstObras := {}
aIncons   := {}
    	
While (cAliasCTT)->(!EOF())
	//Verifica filiais					 			
	lContinua := .T.
		    	    	    	 	    	    	
	If lContinua .AND. (cAliasCTT)->CTT_TPLOT $ "02"    		    		    	    	                                                                                      				           	    									
		//Tratamento para remover caracteres do campo CNAE
		cCnae := AllTrim(StrTran(StrTran((cAliasCTT)->CTT_CNAE, "-",""), "/",""))
		
		//Busca informacao SubPatronal
		cSubPat := ""
		
		If (cAliasCTT)->CTT_TIPO2 == "4" 						
			cSubPat := (cAliasCTT)->CTT_ICTPAT 				
		EndIf			
		
		//Adiciona Obras	
		Aadd(aEstObras, {(cAliasCTT)->CTT_FILIAL,; 
						  (cAliasCTT)->CTT_TIPO2,;
						  (cAliasCTT)->CTT_CEI2,;
						  (cAliasCTT)->CTT_FPAS,;
						  (cAliasCTT)->CTT_CODTER,;
					  	  cCnae,;								  
					  	  (cAliasCTT)->CTT_PERRAT,;
					  	  (cAliasCTT)->CTT_FAP,;
					  	  (cAliasCTT)->CTT_PERCAC,;
					  	  (cAliasCTT)->CTT_CUSTO,;
					  	  cSubPat})
	EndIf
	(cAliasCTT)->(dbSkip())
EndDo
	
//Inicializa regua de processamento
ProcRegua(Len(aEstObras))
	
//Verifica as obras de Centro de Custo
For nI := 1 To Len(aEstObras)
	//Verifica campos vazios ou zerados
	If Empty(aEstObras[nI, 2]) .Or. Empty(aEstObras[nI, 3]) .Or. Empty(aEstObras[nI, 4]) .Or. Empty(aEstObras[nI, 5]) .Or.;  
		Empty(aEstObras[nI, 6]) .Or. aEstObras[nI, 7] == 0 .Or. aEstObras[nI, 8] == 0 .Or. aEstObras[nI, 9] == 0 .And.;   					 
		fGp35VlFil(nI, aEstObras, aLogCNPJ, nOpcA, lSemFilial, 1) //Validacao CNPJ								  	    											  	    				
			
		If Empty(cMenIni)
			cMenIni := OemToAnsi(STR0060) //##"Inconsistências de Estabelecimento/Obra - Os campos abaixo estão vazios ou zerados e são de preenchimento obrigatórios:"                                                                                                                                                                                                                                                                                                                                                                                           						
				
			aAdd(aLogProc, cMenIni)
			aAdd(aLogProc, "")
			aAdd(aLogProc, "")
		EndIf
		
		//Mensagem de log que sera gravado
		cMsgLog := OemToAnsi(STR0105) //##"Centro de Custo"
				
		//Verifica inconsistencias								
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Posiciona na tabela CTT - Fisica                    	 	   ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		CTT->(dbSetOrder(1))
		CTT->(MsSeek(aEstObras[nI, 1] + aEstObras[nI, 10]))										
		
		//Mensagem de log
	 	cMsgLog += " " + aEstObras[nI, 10] + " - " + OemToAnsi(STR0125) + ": " //##"Preenchimento de campos obrigatórios"
								 						 						 	
		//Busca campos incosistentes
		fGp23Inco(aLogProc, 3, "CTT", @cMsgLog)
		
		//Incrementa regua
		IncProc(OemToAnsi(STR0069) + " " + aEstObras[nI ,1] + " - " + aEstObras[nI, 2]) //##"Gerando o registro de: "			
	EndIf
Next nI
	
//Se impressao, adiciona Log de Inconsistencias do CNPJ
For nI := 1 To Len(aLogCNPJ)		
	aAdd(aLogProc, OemToAnsi(STR0025)+" "+ aLogCNPJ[nI, 1] +" "+OemToAnsi(STR0061)) //##"Estabelecimentos/Obras"##"está cadastrado em duas ou mais filiais com dados de cadastro diferentes CTT_FPAS, CTT_CODTER"		
	aAdd(aLogProc, OemToAnsi(STR0062)) //##"CTT_CNAE, CTT_PERRAT, CTT_FAT ou CTT_PERCAC"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 
	aAdd(aLogProc, "")
		
	//Grava log
	cMsgLog := OemToAnsi(STR0025)+ " " + aLogCNPJ[nI, 1] + " " + OemToAnsi(STR0061) //##"Estabelecimentos/Obras"##"está cadastrado em duas ou mais filiais com dados de cadastro diferentes CTT_FPAS, CTT_CODTER"
	cMsgLog += ", " + OemToAnsi(STR0062)			
Next nI

//Fecha alias em uso
#IFDEF TOP
	If (Select(cAliasCTT) > 0)
		(cAliasCTT)->(dbCloseArea())
	EndIf
#ENDIF

RestArea(aAreaCTT)
RestArea(aArea)

Return()

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fCargProc ³ Autor ³ Alessandro Santos     ³ Data ³02/03/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Realiza carga das tabelas de processos para o TAF           ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³ fCargProc()                                          	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³ nOpc - Numero da acao Aitva (inc- alt- vis - apagar)       ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM023						                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Static Function fCargProc(cMesAno, nOpcA, aLogProc, dDataRef, aDados, aArrayFil)

Local cQryWhere   	:= "%"
Local cMenIni   	:= "" 
Local cMsgLog		:= "" 
Local cFilEnv		:= aArrayFil[2]  
Local aIncons    	:= {}
Local aArea		 	:= GetArea()
Local aAreaRE0  	:= RE0->(GetArea())
Local aAreaRE1  	:= RE1->(GetArea())
Local cAliasProc 	:= GetNextAlias()
Local lSemFilial 	:= .F.
Local lDataDBF 		:= .F.
Local cFilDe		:= ""
Local cFilAte		:= ""


//Tratamento de compartilhamento da tabela RE0
If FWModeAccess("RE0", 1) == "C" .AND. FWModeAccess("RE0", 2) == "C" .AND. FWModeAccess("RE0", 3) == "C" //RE0 compartilhada							 
	lSemFilial := .T.								
EndIf

RE1->(dbSetOrder(1))

If !Empty(cFilEnv)
	//Busca informacoes RE0 - Processos e RE1 - Varas
	#IFDEF TOP
		lDataDBF := .F.
		
		If !ExeInAs400()												
			// Define o tipo de verbas a serem consideradas
		   	Pergunte("GPM035",.F.)
		   	cFilde := MV_PAR01
		   	cFilAte := MV_PAR02 
		   	cQryWhere += "(RE0.RE0_FILIAL >= '" + xFilial("RE0",cFilde) + "' AND RE0.RE0_FILIAL <= '" + xFilial("RE0",cFilAte) + "') %" 
			
			//Query para buscar informacoes de processos e varas		
			BeginSql alias cAliasProc
				SELECT DISTINCT 
					RE0_FILIAL, RE0_NUM, RE0_TPPROC, RE0_PROJUD, RE0_INDSUS, RE0_DTDECI, RE0_IDDEP, RE0_VARA, RE0_DESCR, RE0_COMAR
				FROM 
					%table:RE0% RE0				 			
				WHERE 
					RE0.%notDel% AND %exp:cQryWhere% 					
	   			ORDER BY 
	   				RE0.RE0_FILIAL, RE0.RE0_NUM
			EndSql
	
			dbSelectArea(cAliasProc)
		EndIf
	#ELSE
		lDataDBF 	:= .T.
		cAliasProc 	:= "RE0"      
		dbSelectArea(cAliasProc)		
	#ENDIF
	
	//Posiciona no inicio do arquivo
	(cAliasProc)->(dbGoTop())
		
	//Inicializa regua de processamento
	ProcRegua((cAliasProc)->(RecCount()))
		          		  				
	While (cAliasProc)->(!EOF())
		//Verificacao da condicao do registro para DBF
		If Empty(cMenIni)        
			cMenIni := OemToAnsi(STR0049) + Chr(13) + Chr(10) //##"Inconsistências de Processos - Os campos abaixo estão vazios e são de preenchimento obrigatórios:" 										
			aAdd(aLogProc, cMenIni)
			aAdd(aLogProc, "")
			aAdd(aLogProc, "")
		EndIf

		fG17VRE0(cAliasProc) // se voltar false significa inconsistencia
		//Incrementa regua
		IncProc(OemToAnsi(STR0069) + " " + (cAliasProc)->RE0_TPPROC + " " + (cAliasProc)->RE0_PROJUD) //##"Gerando o registro de: "
				
		(cAliasProc)->(dbSkip())
	EndDo							                                                    
Else
	//Grava log
	cMsgLog := OemToAnsi(STR0041) + " - " + OemToAnsi(STR0032) + OemToAnsi(aIncons[1]) //##"Processo" ##"Falha no envio ao TAF: "
Endif	

//Fecha alias aberto
#IFDEF TOP
	If (Select(cAliasProc) > 0)
		(cAliasProc)->(dbCloseArea())
	EndIf
#ENDIF

RestArea(aAreaRE0)
RestArea(aAreaRE1)
RestArea(aArea)

Return()

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fCargPort ³ Autor ³ Alessandro Santos     ³ Data ³03/02/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Realiza carga das tabelas de portuarios para o TAF          ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³ fCargPort()                                          	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³                                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM023  					                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Static Function fCargPort(cMesAno, nOpcA, aLogProc, dDataRef, aDados, aArrayFil, nChamada)

Local oModel     	:= Nil
Local cMenIni     	:= "" 
Local cMsgLog		:= ""
Local cFilEnv		:= aArrayFil[2]
Local nOpc       	:= 3
Local nI          	:= 0
Local lSemFilial 	:= .F.
Local lContinua		:= .T.
Local aIncons    	:= {}  
Local aLogCNPJ    	:= {}
Local aPortuario  	:= {}
Local aArea		 	:= GetArea()
Local aAreaCTT  	:= CTT->(GetArea())
Local cAliasCTT  	:= GetNextAlias()
Local cQryWhere  	:= "%"  
Local cFilDe:= ""
Local cFilAte:= ""

Default nChamada := 1


//Tratamento de compartilhamento da tabela CTT
If FWModeAccess("CTT", 1) == "C" .AND. FWModeAccess("CTT", 2) == "C" .AND. FWModeAccess("CTT", 3) == "C" //CTT compartilhada							 
	lSemFilial := .T.								
EndIf

If !Empty(cFilEnv)

	//Busca informacoes CTT - Centro de Custo
	#IFDEF TOP
    	If !ExeInAs400() 
    			If nChamada == 1 .OR. nChamada == 2 
			   		Pergunte("GPM035",.F.)
			   		cFilde := MV_PAR01
			   		cFilAte := MV_PAR02 
    				cQryWhere += "(CTT_FILIAL >= '" + xFilial("CTT",cFilde) + "' AND CTT_FILIAL <= '" + xFilial("CTT",cFilAte) + "') %"	
                Else
                	Pergunte("GPM035",.F.)
			   		cFilde := MV_PAR01
			   		cFilAte := MV_PAR02 
			   		Pergunte("GPM035B",.F.)
	               	cQryWhere += "(CTT_FILIAL >= '" + xFilial("CTT",cFilde) + "' AND CTT_FILIAL <= '" + xFilial("CTT",cFilAte) + "') AND"
                	cQryWhere += "(CTT_CUSTO >= '" + MV_PAR01 + "' AND CTT_CUSTO <= '" + MV_PAR02 + "') %"
           	   		Pergunte("GPM035",.F.)
                Endif
                                                               
            BeginSql alias cAliasCTT
	           SELECT 
	           	CTT_FILIAL, CTT_CEI, CTT_CEI2, CTT_PERRAT, CTT_FAP, CTT_PERCAC, CTT_CUSTO, CTT_TPLOT, CTT_TIPO, CTT_TIPO2, CTT_NOME
	           FROM 
	           	%table:CTT% CTT                                            
	           WHERE 
	           	CTT.%notDel%  AND %exp:cQryWhere%                  
	           ORDER BY 
	           	CTT.CTT_FILIAL, CTT.CTT_CUSTO
            EndSql
                
         	dbSelectArea(cAliasCTT)
       EndIf
	#ELSE
    	cAliasCTT := "CTT"
       	dbSelectArea(cAliasCTT)       	
	#ENDIF
    
    //Posiciona no inicio do arquivo
    (cAliasCTT)->(dbGoTop())
                	                                                                                         
    While (cAliasCTT)->(!EOF())
    	//Verifica filiais					 			
		If lSemFilial //Compartilhada
			lContinua := .T.
		ElseIf aScan(aArrayFil[3], {|X| FwxFilial("CTT", X) == (cAliasCTT)->CTT_FILIAL}) > 0 //Exclusiva				
			lContinua := .T.
		Else
			lContinua := .F.		
		EndIf
		    	    			    	
    	If lContinua .AND. (cAliasCTT)->CTT_TPLOT $ "08|09"     	    	                                                                                      				           	       							
			Aadd(aPortuario, {(cAliasCTT)->CTT_FILIAL,; 
							  IIF((cAliasCTT)->CTT_TPLOT == "08", (cAliasCTT)->CTT_CEI2, (cAliasCTT)->CTT_CEI),;
							  (cAliasCTT)->CTT_PERRAT,;
							  (cAliasCTT)->CTT_FAP,;
							  (cAliasCTT)->CTT_PERCAC,;
							  (cAliasCTT)->CTT_CUSTO,;								  
							  (cAliasCTT)->CTT_TPLOT,;
							  IIF((cAliasCTT)->CTT_TPLOT == "08", (cAliasCTT)->CTT_TIPO2, (cAliasCTT)->CTT_TIPO),;
							  (cAliasCTT)->CTT_NOME})			
		EndIf
		
		(cAliasCTT)->(dbSkip())
	EndDo   	   
   	   	
   	//Inicializa regua de processamento
	ProcRegua(Len(aPortuario))
   	
   	For nI := 1 To Len(aPortuario)		
			//Verifica campos vazios ou zerados
			If Empty(aPortuario[nI, 2]) .Or. Empty(aPortuario[nI, 8]) .Or. Empty(aPortuario[nI, 9]) .Or. aPortuario[nI, 3] == 0 .Or.; 
				aPortuario[nI, 4] == 0 .Or. aPortuario[nI, 5] == 0 .And. fGp35VlFil(nI, aPortuario, aLogCNPJ, nOpcA, lSemFilial, 2) //Validacao CNPJ  	    				
				
				If Empty(cMenIni)
					cMenIni := OemToAnsi(STR0055) //##"Inconsistências de Portuário - Os campos abaixo estão vazios ou zerados e são de preenchimento obrigatórios:"						
						
					aAdd(aLogProc, cMenIni)
					aAdd(aLogProc, "")
					aAdd(aLogProc, "")
				EndIf
				
				//Mensagem de log que sera gravado
				cMsgLog := OemToAnsi(STR0105) //##"Centro de Custo"
					
				//Verifica inconsistencias								
				/*
				ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				³ Posiciona na tabela CTT - Fisica                    	 	   ³
				ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
				CTT->(dbSetOrder(1))
				CTT->(MsSeek(aPortuario[nI, 1] + aPortuario[nI, 6]))
				
				//Mensagem de log
			 	cMsgLog += " " + aPortuario[nI, 6] + " - " + OemToAnsi(STR0125) + ": " //##"Preenchimento de campos obrigatórios"										
										 						 						 	
				//Busca campos incosistentes
				fGp23Inco(aLogProc, 5, "CTT", @cMsgLog)
				
				//Efetua a gravacao do log
			EndIf
			
			//Incrementa regua
			IncProc(OemToAnsi(STR0069) + " " + aPortuario[nI, 2]) //##"Gerando o registro de: "			
	Next nI
			
	//Se impressao, adiciona Log de Inconsistencias do CNPJ
		For nI := 1 To Len(aLogCNPJ)		
			aAdd(aLogProc, OemToAnsi(STR0056)+" "+ aLogCNPJ[nI, 1] +" "+OemToAnsi(STR0057)) //##"Operador"##"está cadastrado em duas ou mais filiais com dados de cadastro diferentes CTT_PERRAT, CTT_FAP ou CTT_PERCAC"		
			aAdd(aLogProc, "")
			
			//Grava log
			cMsgLog := OemToAnsi(STR0054)+ " " + aLogCNPJ[nI, 1] + " " + OemToAnsi(STR0057) //##"Portuário"##"está cadastrado em duas ou mais filiais com dados de cadastro diferentes CTT_FPAS, CTT_CODTER"						
		Next nI
Else
	//Grava log
	cMsgLog := OemToAnsi(STR0054) + " - " + OemToAnsi(STR0032) + OemToAnsi(aIncons[1]) //##"Portuário" ##"Falha no envio ao TAF: "
EndIf                                                                                    

//Verifica se alias esta em uso
#IFDEF TOP
	If (Select(cAliasCTT) > 0)
		(cAliasCTT)->(dbCloseArea())
	EndIf
#ENDIF

RestArea(aAreaCTT)
RestArea(aArea)

Return()

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fGp23Inco ³ Autor ³ Alessandro Santos     ³ Data ³14/02/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Adiciona informacoes no array para impressao de inconsisten ³±± 
±±³          ³cias.                                                       ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³ fGp23Inco()                                           	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³ nTpCarga: 1-Rubricas/2-Lotacao/3-Obras/4-Processo          ³±± 
±±³          ³ 5-Portuario                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM023  					                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Static Function fGp23Inco(aLogProc, nTpCarga, cAliasTmp, cMsgLog)

Local nI      	:= 0
Local aCposImp	:= {}
Local aArea		:= GetArea()

SX3->(dbSetOrder(2))

Do Case	
	Case nTpCarga == 3 //Estabelecimentos/Obras				
		//Inicia inconsistencias, CTT ja posicionada
		aAdd(aLogProc, OemToAnsi(STR0053) + " " + OemToAnsi(CTT->CTT_FILIAL+CTT->CTT_CUSTO) + " -> " + OemToAnsi(CTT->CTT_DESC01)) //##"Centro de Custo: "
		
		aCposImp :=	{"CTT_TIPO2", "CTT_CEI2", "CTT_FPAS", "CTT_CODTER", "CTT_CNAE", "CTT_PERRAT", "CTT_FAP", "CTT_PERCAC"}
	Case nTpCarga == 5 //Portuarios			
		//Inicia inconsistencias, CTT ja posicionada
		aAdd(aLogProc, OemToAnsi(STR0053) + " " + OemToAnsi(CTT->CTT_FILIAL+CTT->CTT_CUSTO) + " -> " + OemToAnsi(CTT->CTT_DESC01)) //##"Centro de Custo: "
		
		//Verifica tipo de lotacao
		If (cAliasTmp)->CTT_TPLOT == "08"
			aCposImp :=	{"CTT_TIPO2", "CTT_CEI2", "CTT_PERRAT", "CTT_FAP", "CTT_PERCAC", "CTT_FPAS", "CTT_CODTER"}
		Else	
			aCposImp :=	{"CTT_TIPO", "CTT_CEI", "CTT_PERRAT", "CTT_FAP", "CTT_PERCAC", "CTT_FPAS", "CTT_CODTER"}
		EndIf										  
EndCase
	
//Busca as informacoes para cada campo			 
For nI := 1 To Len(aCposImp)
	If (ValType((cAliasTmp)->(FieldGet(FieldPos(aCposImp[nI])))) $ "C|D" .And. Empty((cAliasTmp)->(FieldGet(FieldPos(aCposImp[nI]))))) .Or.; 
		(ValType((cAliasTmp)->(FieldGet(FieldPos(aCposImp[nI])))) == "N" .And. (cAliasTmp)->(FieldGet(FieldPos(aCposImp[nI]))) == 0)
		
		If SX3->(MsSeek(aCposImp[nI]))
			aAdd(aLogProc, AllTrim(SX3->X3_CAMPO) + " - " + AllTrim(SX3->X3_DESCRIC))
			cMsgLog	+= " - " + AllTrim(SX3->X3_CAMPO) 									
		EndIf 
	EndIf
Next nI

//Pula linha
aAdd(aLogProc, "")

RestArea(aArea)

Return()

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fGp35InSM0³ Autor ³ Alessandro Santos     ³ Data ³27/05/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Adiciona informacoes no array para impressao de inconsisten ³±± 
±±³          ³cias para Sigamat.                                          ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³ fGp35InSM0()                                           	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³                                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM023  					                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Static Function fGp35InSM0(aLogProc, aEstObras, cMsgLog)

Local aArea	 := GetArea()

//Inicia inconsistencias
aAdd(aLogProc, OemToAnsi(STR0086) +  " -> " + aEstObras[8]) //##"Filial"

//Campo tipo vazio					
If Empty(aEstObras[1])
	aAdd(aLogProc,  + OemToAnsi(STR0129) + " - " + OemToAnsi(STR0130)) //##"Sigamat" ##"Tipo de Inscrição"
	cMsgLog += " - " + OemToAnsi(STR0130) //##"Tipo de Inscrição"						
EndIf

//Campo Cei2 vazio					
If Empty(aEstObras[2])
	aAdd(aLogProc,  + OemToAnsi(STR0129) + " - " + OemToAnsi(STR0131)) //##"Sigamat" ##"CEI"
	cMsgLog += " - " + OemToAnsi(STR0131) //##"CEI"					
EndIf 

//Campo Fpas vazio					
If Empty(aEstObras[3])
	aAdd(aLogProc,  + OemToAnsi(STR0129) + " - " + OemToAnsi(STR0132)) //##"Sigamat" ##"Código FPAS"
	cMsgLog += " - " + OemToAnsi(STR0132) //##"Código FPAS"					
EndIf 

//Campo Terceiro vazio					
If Empty(aEstObras[4])
	aAdd(aLogProc,  + OemToAnsi(STR0133) + " - " + OemToAnsi(STR0134)) //##"Parâmetro 14" ##"Cód. Terceiro"
	cMsgLog += " - " + OemToAnsi(STR0134) //##"Cód. Terceiro"					
EndIf

//Campo Cnae vazio					
If Empty(aEstObras[5])
	aAdd(aLogProc,  + OemToAnsi(STR0129) + " - " + OemToAnsi(STR0135)) //##"Sigamat" ##"Código CNAE"
	cMsgLog += " - " + OemToAnsi(STR0135) //##"Código CNAE"					
EndIf

//Campo percentual Rat zerado					
If (aEstObras[6]< 1 .OR. aEstObras[6]>3)
	aAdd(aLogProc,  + OemToAnsi(STR0133) + " - " + OemToAnsi(STR0136)) //##"Parâmetro 14" ##"% RAT"
	cMsgLog += " - " + OemToAnsi(STR0136) //##"% RAT"
EndIf

//Campo percentual Acidente de trabalho
If aEstObras[7] == 0
	aAdd(aLogProc,  + OemToAnsi(STR0133) + " - " + OemToAnsi(STR0137)) //##"Parâmetro 14" ##"% Acid. Trab."
	cMsgLog += " - " + OemToAnsi(STR0137)	//##"% Acid. Trab."				
EndIf

//Pula linha
aAdd(aLogProc, "")

RestArea(aArea)

Return()

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fGp35Cons ³ Autor ³ Alessandro Santos     ³ Data ³14/02/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Verificacao se filial para envio ao TAF e consolidada ou    ³±± 
±±³          ³descentralizada.                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³ fGp35Cons()                                           	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³ aFilSM0 - Array que recebera as informacoes das filiais.   ³±±
±±³          ³ aComplEmp = Array contendo os complementos de empresas que ³±± 
±±³          ³ serao consideradas, se nao for passado serao consideradas  ³±±
±±³          ³ todas.                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM023  					                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Static Function fGp35Cons(aFilSM0, aComplEmp)

Local aFilCon	:= {}
Local aArea		:= GetArea()

Default aFilSM0 	:= {}
Default aComplEmp 	:= {}

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Posicoes do Array aFilSM0:	               	 	   	³
³                                              			³
³ 1 - .T. (Consolidado) - .F. (Descentralizado)			³
³ 2 - Filial centralizadora								³
³ 3 - Array contendo as filiais que compoem o grupo		³ 
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/        
	Aadd(aFilCon, cFilAnt)
	Aadd(aFilSM0, {.T.,cFilAnt,aFilCon})

RestArea(aArea)
Return()

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fGp35VlFil³ Autor ³ Alessandro Santos     ³ Data ³24/02/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Verificacao se CNPJ esta cadastrado para mais de 1 filial   ³±± 
±±³          ³e se RAT, FAP e RAT Alterado estao diferentes - Consolidado ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³ fGp35VlFil()                                           	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³ nTpCarga: 1-Estabelecimentos e Obras/2-Portuarios          ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM023  					                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Static Function fGp35VlFil(nPosAtu, aDados, aLogCNPJ, nOpcA, lSemFilial, nTpCarga)

Local nI   := 0
Local nPos 	:= 0
Local lRet 	:= .T.
Local aArea := GetArea()

//Tratamento para inconsistenacia de CNPJ repetido - Apenas para consolidado
If  !lSemFilial
	For nI := 1 To Len(aDados)						
		//CNPJ repetido e com divergencias
		If nTpCarga == 1 //Estabelecimentos/Obras 
			If nI <> nPosAtu .And. (aDados[nI, 2] == aDados[nPosAtu, 2] .And. aDados[nI, 3] == aDados[nPosAtu, 3]) .And.; 
				(aDados[nI, 4] <> aDados[nPosAtu, 4] .Or. aDados[nI, 5] <> aDados[nPosAtu, 5] .Or.; 
				aDados[nI, 6] <> aDados[nPosAtu, 6] .Or. aDados[nI, 7] <> aDados[nPosAtu, 7] .Or.;
				aDados[nI, 8] <> aDados[nPosAtu, 8] .Or. aDados[nI, 9] <> aDados[nPosAtu, 9]) 
				
				If nOpcA == 2 // Se impressao adiciona informacao de divergencia no CNPJ				 
					nPos := aScan(aLogCNPJ, {|X| X[1] == aDados[nI, 3]})
				
					If nPos == 0				 				
			 			Aadd(aLogCNPJ, {aDados[nI, 3]})
			 		EndIf 						       	 							  	    						  	  				 
				EndIf
			
				lRet := .F.
			EndIf
		ElseIf nTpCarga == 2 //Portuarios
			If nI <> nPosAtu .And. aDados[nI, 2] == aDados[nPosAtu, 2] .And. (aDados[nI, 3] <> aDados[nPosAtu, 3] .Or.; 
				aDados[nI, 4] <> aDados[nPosAtu, 4] .Or. aDados[nI, 5] <> aDados[nPosAtu, 5]) 
									
				If nOpcA == 2 // Se impressao adiciona informacao de divergencia no CNPJ				 
					nPos := aScan(aLogCNPJ, {|X| X[1] == aDados[nI, 2]})
				
					If nPos == 0				 				
			 			Aadd(aLogCNPJ, {aDados[nI, 2]})
			 		EndIf 						       	 							  	    						  	  				 
				EndIf
			
				lRet := .F.			 			 		
			EndIf		 		
		EndIf
	Next nI
EndIf

RestArea(aArea)

Return(lRet)	


/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fCargVI   ³ Autor ³ Glaucia Messina       ³ Data ³21/03/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Realiza carga S-2100- Trabalhadores no TAF                  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³fCargVI()                                             	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³                                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM023						                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function fCargVI(cMesAno, nOpcA, aLogProc, dDataRef, aDados, aFilInTaf,nChamada )
Local aArea		 	:= GetArea()
Local cTrabVincu	:= "%'101','102','103','104','105','106','301','302','303','305','306','309','701','711'%" //Trabalhador com vinculo
Local cEstCivi		:= "%'S','C','Q','D','V','M'%"
Local aEstCivi		:= {{'S','1'},{'C','2'},{'D','3'},{'Q','4'},{'V','5'}}
Local aInstrucao	:= {{'10','01'},{'20','02'},{'25','03'},{'30','04'},{'35','05'},{'40','06'},{'45','07'},;
						{'50','08'},{'55','09'},{'65','11'},{'75','12'},{'85','10'},{'95','12'}}
Local aTpRegTrab	:= {{'31','2'},{'30','3'}}
Local aPagoFixo		:= {{'H','1'},{'D','2'},{'S','3'},{'M','5'},{'T','6'}}
Local lSRA			:= .F.
Local aFilTAF		:= ""

Default nChamada := 1

If FWModeAccess("SRA",1)=="E" .AND. FWModeAccess("SRA",2)=="E" .AND. FWModeAccess("SRA",3)=="E"
	lSRA:=.T.
Endif

aFilTAF := fGM35Fil(aFilInTaf)

If lSRA 
	fGM35IncVI(cTrabVincu,"2100",aLogProc,aFilTAF,nChamada)
EndIf
	
If !(lSRA)
	aAdd(aDados,"")
	aAdd(aDados,OemToAnsi(STR0066)+" - "+OemToAnsi(STR0082))			//"O parâmetro MV_FOLMES não possui conteúdo. Carga não realizada."
Endif

RestArea(aArea)

Return()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fGM35IncVI  ºAutor  ³Glaucia Messina     º Data ³  28/03/14 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gera Inconsistencias do SRA para TopConnect                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPEM023- fCargVI                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fGM35IncVI(cCateg,cEvento, aLogProc, aFilTAF, nChamada)
Local aArea 	:= GetArea()
Local cAliasSRA	:= GetNextAlias()
Local cMenIni	:= ""
Local cTitulo	:= ""
Local nContador	:= 0
Local lInconsist:= .T.
Local cQryWhere := "%"
Local nReg		:= 0       
Local cQueryCat :=""
Local cFilDe	:= ""
Local cFilAte	:= ""
Private  aCIC	:= {}

Default nChamada:= 1
Default cEvento := "2100"

cQueryCat :="'C','D','H','I','J','M','S','T'"
If nChamada == 2 //IsInCallStack('fFiltraFunc') .And. !IsInCallStack('fLimpFiltr') com filtro para funcionarios
	cCatQuery := ""
	cCategor	:= Rtrim(MV_PAR07)
	Pergunte("GPM035",.F.)
	cFilde := MV_PAR01
	cFilAte := MV_PAR02
	Pergunte("GPM035A",.F.)
	For nReg:=1 to Len(cCategor)
 		If Substr(cCategor,nReg,1) <>"A" .and. Substr(cCategor,nReg,1) <> "E" .and. Substr(cCategor,nReg,1) <>"G" .and. Substr(cCategor,nReg,1) <> "P"
			IF Empty(cCatQuery)
				cCatQuery+= "'"+Substr(cCategor,nReg,1)+"'"
			Else
				cCatQuery+= ",'"+Substr(cCategor,nReg,1)+"'"
			Endif
		Endif
		
	Next nReg
	
	IF Empty(cCatQuery)
		cCatQuery := "'*'"
	endif
	
	cSitQuery := ""
	cSituac	:= Rtrim(MV_PAR08)
	For nReg:=1 to Len(cSituac)
		cSitQuery += "'"+Subs(cSituac,nReg,1)+"'"
		If ( nReg+1 ) <= Len(cSituac)
			cSitQuery += ","
		Endif
	Next nReg
	cQryWhere += "(RA_FILIAL >= '" + cFilde  + "' AND RA_FILIAL <= '" + cFilAte  + "') AND "
	cQryWhere += "(RA_MAT >= '" + MV_PAR01 + "' AND RA_MAT <= '" + MV_PAR02 + "') AND "
	cQryWhere += "(RA_CC >= '" + MV_PAR03 + "' AND RA_CC <= '" + MV_PAR04 + "') AND "
	cQryWhere += "(RA_NOME >= '" + MV_PAR05 + "' AND RA_NOME <= '" + MV_PAR06 + "') AND "
	cQryWhere += "(RA_CATFUNC IN (" + cCatQuery + "))AND"
	cQryWhere += "(RA_CATFUNC IN (" + cQueryCat + ")) "
	
	If !Empty ( cSitQuery )
		cQryWhere += " AND (RA_SITFOLH IN (" + cSitQuery + "))"
	EndIf
	
	cQryWhere += "%"
Else
	Pergunte("GPM035",.F.)
	cFilde := MV_PAR01
	cFilAte := MV_PAR02
	
	cQryWhere += "(RA_FILIAL >= '" + cFilde  + "' AND RA_FILIAL <= '" + cFilAte + "') AND "
	cQryWhere += "(RA_CATFUNC IN (" + cQueryCat + "))%"
Endif

If !ExeInAs400()
	
	//Query para buscar informacoes Trabalhadores
	#IFDEF TOP
		BeginSql alias cAliasSRA
			SELECT
				RA_FILIAL, RA_MAT, RA_CIC, RA_PIS, RA_NOMECMP, RA_NOME, RA_SEXO,
				RA_RACACOR, RA_ESTCIVI, RA_GRINRAI,RA_TPDEFFI,RA_REGRA,RA_SEQTURN,
				RA_NASC, RA_CODMUNN, RA_NATURAL, RA_CPAISOR, RA_NACIONC,RA_TPPREVI,
				RA_MAE, RA_PAI, RA_NUMCP, RA_SERCP, RA_UFCP,
				RA_NUMRIC,RA_EMISRIC , RA_DEXPRIC, RA_RG, RA_RGEXP,RA_DTRGEXP,
				RA_RNE, RA_RNEORG, RA_RNEDEXP, RA_CODIGO, RA_OCEMIS, RA_OCDTEXP, RA_OCDTVAL, RA_HABILIT,
				RA_CNHORG, RA_DTEMCNH, RA_DTVCCNH, RA_RESEXT,RA_VIEMRAI,
				RA_LOGRTP, RA_LOGRDSC, RA_LOGRNUM,RA_COMPLEM, RA_BAIRRO, RA_CEP, RA_CEPCXPO, RA_CODMUN,
				RA_ESTADO, RA_PAISEXT, RA_CODMUN, RA_ESTADO, RA_MUNICIP, RA_CPOSTAL,
				RA_TELEFON, RA_DDDFONE, RA_NUMCELU, RA_DDDCELU,RA_EAPOSEN,
				RA_DATCHEG, RA_DATNATU, RA_CASADBR, RA_FILHOBR,RA_TPJORNA,
				RA_PORTDEF,RA_TELEFON, RA_NUMCELU, RA_EMAIL, RA_EMAIL2, RA_TPCONTR,
				RA_ADMISSA, RA_DEMISSA, RA_CATEFD,RA_CODFUNC, RA_CARGO, RA_SALARIO,
				RA_CATFUNC, RA_ALTOPC, RA_OPCAO, RA_CC, RA_CLASEST
			FROM
				%table:SRA% SRA
			WHERE
				SRA.%notDel% AND SRA.RA_DEMISSA = %exp:" "% AND
				( SRA.RA_CATEFD IN ( %exp:cCateg% ) OR SRA.RA_CATEFD = %exp:" "%) AND
				%exp:cQryWhere%
			ORDER BY
				SRA.RA_FILIAL, SRA.RA_MAT
		EndSql
		dbSelectArea(cAliasSRA)
	#ELSE
		cAliasSRA := "SRA"
		dbSelectArea(cAliasSRA)
		lDataDBF:= .T.
	#ENDIF
EndIf

//Posiciona no inicio do arquivo
(cAliasSRA)->(dbGoTop())

aAdd(aLogProc, "")

While (cAliasSRA)->(!EOF())
	#IFNDEF TOP
		lInconsist:= .F.
		If Empty((cAliasSRA)->RA_DEMISSA) .AND. (cAliasSRA)->RA_FILIAL $ aFilTAF[2] .AND. (cAliasSRA)->RA_CATFUNC $ 'C|D|H|I|J|M|S|T|'
			lInconsist:= .T.
		EndIf
	#ENDIF
	If lInconsist
		cTitulo:= OemToAnsi(STR0066)	//"Carga Cadastramento Inicial de Vinculo"
		If  Empty(cMenIni)
			cMenIni := OemToAnsi(STR0084)+":"+" S-2100 "+cTitulo 	//##Inconsistências
			aAdd(aLogProc, cMenIni)
			aAdd(aLogProc, "")
			aAdd(aLogProc, "")
			aAdd(aLogProc, OemToAnsi(STR0085)) //##"Devido as inconsistencias abaixo: campos sem conteudo ou Trabalhadores com Multiplos Vinculos, os registros não serão enviados ao TAF:"
		EndIf
		
		aAdd(aLogProc, "")
		nContador++
		If !fG17VSRA(cAliasSRA, ,2)
			//aAdd(aLogProc, Space(5) + ALLTRIM(STR(nContador))+" - "+ OemToAnsi(STR0086)+":"+" "+(cAliasSRA)->RA_FILIAL+ " - "+OemToAnsi(STR0087)+":"+" " +(cAliasSRA)->RA_MAT) //##"Filial:" ### Matricula
		Endif	
	EndIf
	(cAliasSRA)->(dbSkip())
EndDo

aAdd(aLogProc, "")

RestArea(aArea)
Return(aLogProc)

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fCargTSV  ³ Autor ³ Glaucia Messina       ³ Data ³21/03/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Realiza carga S-2300- Trabalhadores no TAF                  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³			                                             	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³                                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM023						                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function fCargTSV(cMesAno, nOpcA, aLogProc, dDataRef, aDados, aFilInTaf, nChamada)
Local aArea		 	:= GetArea()
Local cTrabSV		:= ""
Local lSRA			:= .F.

Default nChamada := 1

cHrInicio := Time()
cTrabSV := "%'201','202','401','410'," //Trabalhador sem vinculo
cTrabSV += "'721','722','731','734','738','741','751','761','771','781','901'%" 
If FWModeAccess("SRA",1)=="E" .AND. FWModeAccess("SRA",2)=="E" .AND. FWModeAccess("SRA",3)=="E"
	lSRA:=.T.
Endif

If lSRA 
	aFilTAF := fGM35Fil(aFilInTaf)
	fGM35IncSV(cTrabSV,"2300",aLogProc,aFilTAF,nChamada) // Listagem e inconsistencia Trabalhador sem vinculo
EndIf

If !(lSRA)
	aAdd(aDados,"")
	aAdd(aDados,OemToAnsi(STR0083)+" - "+OemToAnsi(STR0082)) //"Trabalhador sem vínculoCadastramento Inicial do Vinculo" ### "O compartilhamento da tabela SRA não é exclusivo. Assim a carga não realizada."
Endif
RestArea(aArea)

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fGM35Fil    ºAutor  ³Glaucia Messina     º Data ³  13/06/14 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Carga de string para uso em Query por taeblas envolvidas,  º±±
±±º          ³ a partir das empresas centralizadoras escolhidas na carga  º±±
±±º          ³ TAF                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPEM023- fCargVI                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fGM35Fil(aFilInTaf)

Local aArea		:= GetArea()
Local x			:= 0
Local y			:= 0
Local cFilTOP	:= "%'"
Local cFilDBF	:= ""

For x:=1 to len(aFilInTaf)
	For y:=1 to len(aFilInTaf[x,3])
		cFilTOP += aFilInTaf[x,3,y] 
		cFilDBF += aFilInTaf[x,3,y] + "|"
		cFilTOP += "','"
	Next y
Next x

If cFilTOP	=="%'"
	cFilTOP += "'%"
Else 
	cFilTOP := SUBSTR(cFilTOP,1,(LEN(cFilTOP)-3))
	cFilTOP += "'%"
EndIf

RestArea(aArea)
Return ({cFilTOP,cFilDBF})

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fTabelas  ³ Autor ³ Alessandro Santos     ³ Data ³03/02/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Selecionar as tabelas para integracao com o TAF.            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³ fTabelas()                                           	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³                                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM023   					                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Function fTabelas()
Local aArea		:= GetArea()
Local MvPar
Local nOpca		:= If(Type('MV_PAR02')=='N',MV_PAR02,2)

Local cTitulo  := OemtoAnsi(STR0011) 
Local MvParDef := If(IsInCallStack("GPEM035"),"RLCHPVS","RLCFHEPTVS")
Local lRet     := .T.
Local lOpt     := .F.
Local cAlias   := Alias() 

					 //"F-"+OemtoAnsi(STR0108),; //##Funções"
					 
Private aTabelas := {"R-"+OemtoAnsi(STR0151),; //##Rubricas"
					 "L-"+OemtoAnsi(STR0152),; //##Lotações/Departamentos"
					 "C-"+OemtoAnsi(STR0107),; //##Cargos"
					 "H-"+OemtoAnsi(STR0165),; //##Horários/Turnos de Trabalho"
					 "P-"+OemtoAnsi(STR0153),; //##Processos Administrativos"	
					 "V-"+OemtoAnsi(STR0154),; //##Cadastramento Inicial do Vinculo"							
					 "S-"+OemtoAnsi(STR0155)}  //##Trabalhador sem Vínculo de Emprego"

MvPar:=&(Alltrim(ReadVar())) //Carrega Nome da Variavel do Get em Questao
mvRet:=Alltrim(ReadVar())	 //Iguala Nome da Variavel ao Nome variavel de Retorno

//Chama funcao f_Opcoes
lOpt := f_Opcoes(@MvPar,cTitulo,aTabelas,MvParDef,12,49,.F.)

 If lOpt
	&MvRet :=  MvPar
EndIf

dbSelectArea(cAlias) // Retorna Alias
RestArea(aArea)
Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fGM35IncTS  ºAutor  ³Glaucia Messina     º Data ³  28/03/14 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gera Inconsistencias do SRA para TopConnect                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GPEM023- fCargVI                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fGM35IncSv(cCateg,cEvento, aLogProc, aFilTAF, nChamada)
Local aArea 	:= GetArea()
Local cAliasSRA	:= GetNextAlias()
Local cMenIni	:= ""
Local cTitulo	:= ""
Local lInconsist:= .T.
Local cQryWhere := "%"
Local nReg		:= 0       
Local cQueryCat := ""
Local cFilDe	:= ""
Local cFilAte	:= ""
Local lErro 	:= .T.
Private  aCIC	:= {}

Default nChamada := 1
Default cEvento  := "2300"

	cQueryCat :="'A','E','G','P'"
  	If nChamada == 2 
  	   	cCatQuery := ""
		cCategor	:= Rtrim(MV_PAR07)
   		Pergunte("GPM035",.F.)
   		cFilde := MV_PAR01
   		cFilAte := MV_PAR02 
   		Pergunte("GPM035A",.F.)
		For nReg:=1 to Len(cCategor)    
			If  (Substr(cCategor,nReg,1) =="A" .or. Substr(cCategor,nReg,1) =="E") .or. (Substr(cCategor,nReg,1) =="G" .or. Substr(cCategor,nReg,1) =="P")
				IF Empty(cCatQuery)
					 cCatQuery+= "'"+Substr(cCategor,nReg,1)+"'"
				Else
					cCatQuery+= ",'"+Substr(cCategor,nReg,1)+"'"
				Endif	
			Endif
		Next nReg 

		IF Empty(cCatQuery)
			cCatQuery := "'*'"
		Endif			               
		
		cSitQuery := ""
		cSituac	:= Rtrim(MV_PAR08)
		For nReg:=1 to Len(cSituac)
			cSitQuery += "'"+Subs(cSituac,nReg,1)+"'"
			If ( nReg+1 ) <= Len(cSituac)
				cSitQuery += "," 
			Endif                                                               
		Next nReg
  		cQryWhere += "(RA_FILIAL >= '" + cFilde  + "' AND RA_FILIAL <= '" + cFilAte  + "') AND "
  		cQryWhere += "(RA_MAT >= '" + MV_PAR01 + "' AND RA_MAT <= '" + MV_PAR02 + "') AND "
  		cQryWhere += "(RA_CC >= '" + MV_PAR03 + "' AND RA_CC <= '" + MV_PAR04 + "') AND "
  		cQryWhere += "(RA_NOME >= '" + MV_PAR05 + "' AND RA_NOME <= '" + MV_PAR06 + "') AND "
  		cQryWhere += "(RA_CATFUNC IN (" + cCatQuery + "))AND"
  		cQryWhere += "(RA_CATFUNC IN (" + cQueryCat + ")) "
  	 	
		If !Empty ( cSitQuery )
			cQryWhere += " AND (RA_SITFOLH IN (" + cSitQuery + "))"
		EndIf
		
		cQryWhere += "%"
	
 	Else
   		Pergunte("GPM035",.F.)
   		cFilde := MV_PAR01
   		cFilAte := MV_PAR02 

  	   	cQryWhere += "(RA_FILIAL >= '" + cFilde  + "' AND RA_FILIAL <= '" + cFilAte + "') AND "
  		cQryWhere += "(RA_CATFUNC IN (" + cQueryCat + "))%"
  	Endif

If !ExeInAs400()
	//Query para buscar informacoes Trabalhadores		
	#IFDEF TOP
			BeginSql alias cAliasSRA
				SELECT 
					RA_FILIAL, RA_MAT, RA_CIC, RA_PIS, RA_NOMECMP, RA_NOME, RA_SEXO, 
					RA_RACACOR, RA_ESTCIVI, RA_GRINRAI,RA_TPDEFFI,RA_REGRA,RA_SEQTURN,
					RA_NASC, RA_CODMUNN, RA_NATURAL, RA_CPAISOR, RA_NACIONC,RA_TPPREVI,
					RA_MAE, RA_PAI, RA_NUMCP, RA_SERCP, RA_UFCP,
					RA_NUMRIC,RA_EMISRIC , RA_DEXPRIC, RA_RG, RA_RGEXP,RA_DTRGEXP,
					RA_RNE, RA_RNEORG, RA_RNEDEXP, RA_CODIGO, RA_OCEMIS, RA_OCDTEXP, RA_OCDTVAL, RA_HABILIT,
					RA_CNHORG, RA_DTEMCNH, RA_DTVCCNH, RA_RESEXT,RA_VIEMRAI,
					RA_LOGRTP, RA_LOGRDSC, RA_LOGRNUM,RA_COMPLEM, RA_BAIRRO, RA_CEP, RA_CEPCXPO, RA_CODMUN,
					RA_ESTADO, RA_PAISEXT, RA_CODMUN, RA_ESTADO, RA_MUNICIP, RA_CPOSTAL, 
					RA_TELEFON, RA_DDDFONE, RA_NUMCELU, RA_DDDCELU,RA_EAPOSEN,
					RA_DATCHEG, RA_DATNATU, RA_CASADBR, RA_FILHOBR,RA_TPJORNA,
					RA_PORTDEF,RA_TELEFON, RA_NUMCELU, RA_EMAIL, RA_EMAIL2, RA_TPCONTR, 
					RA_ADMISSA, RA_DEMISSA, RA_CATEFD,RA_CODFUNC, RA_CARGO, RA_SALARIO,  
					RA_CATFUNC, RA_ALTOPC, RA_OPCAO, RA_CC, RA_CLASEST
				FROM 
					%table:SRA% SRA 			
				WHERE 
					SRA.%notDel% AND
					SRA.RA_DEMISSA = %exp:" "% AND
					(SRA.RA_CATEFD IN ( %exp:cCateg% ) OR SRA.RA_CATEFD = %exp:" "%) AND
					 %exp:cQryWhere%
				ORDER BY 
		   			SRA.RA_FILIAL, SRA.RA_MAT
			EndSql
			dbSelectArea(cAliasSRA)

	#ELSE 
		cAliasSRA := "SRA"
		dbSelectArea(cAliasSRA)
		lDataDBF:= .T.		
	#ENDIF
EndIf

If ( nOrdemMult	:= RetOrdem( "SRA" , "RA_CIC+RA_FILIAL+RA_MAT" , .T. ) ) == 0
	MsgInfo( OemToAnsi( "Chave para pesquisa de cpfs não existe no SRA." ) , OemToAnsi( STR0036) )	//  'Aten‡„o!'		
Endif


//Posiciona no inicio do arquivo
(cAliasSRA)->(dbGoTop())

aAdd(aLogProc, "")

While (cAliasSRA)->(!EOF())    
	lInconsist:= .T.

	aCic := {}

	#IFNDEF TOP
		lInconsist:= .F.
		If 	(cAliasSRA)->RA_FILIAL $ aFilTAF[2] .AND.(cAliasSRA)->RA_CATUNFC $ 'A|E|G|P|'
			lInconsist:= .T.
		EndIf
	#ENDIF                                                
	If lInconsist 
		cTitulo:= OemToAnsi(STR0083)	//"Trabalhador Sem Vínculo de Emprego"
		If  Empty(cMenIni)
			cMenIni := OemToAnsi(STR0084)+":"+" S-"+cEvento+" "+cTitulo 	//##Inconsistências					
			aAdd(aLogProc, cMenIni)
			aAdd(aLogProc, "")  
			aAdd(aLogProc, OemToAnsi(STR0085)) //##"Devido as inconsistencias abaixo: campos sem conteudo ou Trabalhadores com Multiplos Vinculos, os registros não serão enviados ao TAF:"
		EndIf
		lErro:= fG17VSRA(cAliasSRA, ,2)
								
	Endif
	IncProc(OemToAnsi(STR0087) + " " + (cAliasSRA)->RA_FILIAL+(cAliasSRA)->RA_MAT)
	(cAliasSRA)->(dbSkip())						
EndDo

aAdd(aLogProc, "")

RestArea(aArea)

Return(aLogProc)

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fGp35Inco ³ Autor ³ Alessandro Santos     ³ Data ³14/02/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Adiciona informacoes no array para impressao de inconsisten ³±± 
±±³          ³cias.                                                       ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³ fGp35Inco()                                           	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³ nTpCarga: 1-Rubricas/2-Lotacao/3-Obras/4-Processo          ³±± 
±±³          ³ 5-Portuario                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM023  					                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Static Function fGp35Inco(aLogProc, nTpCarga, cAliasTmp, cMsgLog)

Local nI      	:= 0
Local aCposImp	:= {}
Local aArea		:= GetArea()

SX3->(dbSetOrder(2))

	//Inicia inconsistencias, CTT ja posicionada
	aAdd(aLogProc, OemToAnsi(STR0053) + " " + OemToAnsi(CTT->CTT_FILIAL+CTT->CTT_CUSTO) + " -> " + OemToAnsi(CTT->CTT_DESC01)) //##"Centro de Custo: "

	If CTT->CTT_TPLOT $ "03|04|05|06|07|08|09"
		aCposImp :=	{"CTT_TPLOT", "CTT_CUSTO", "CTT_TIPO2", "CTT_CEI2"}
	ElseIf CTT->CTT_TPLOT == "02"
		aCposImp :=	{"CTT_TPLOT", "CTT_CUSTO", "CTT_TIPO2", "CTT_CEI2", "CTT_TPINCT", "CTT_NRINCT", "CTT_TPINPR", "CTT_NRINPR"}
	Else
		aCposImp :=	{"CTT_TPLOT", "CTT_CUSTO"}
	EndIf
	
//Busca as informacoes para cada campo
For nI := 1 To Len(aCposImp)
	If (ValType((cAliasTmp)->(FieldGet(FieldPos(aCposImp[nI])))) $ "C|D" .And. Empty((cAliasTmp)->(FieldGet(FieldPos(aCposImp[nI]))))) .Or.; 
		(ValType((cAliasTmp)->(FieldGet(FieldPos(aCposImp[nI])))) == "N" .And. (cAliasTmp)->(FieldGet(FieldPos(aCposImp[nI]))) == 0) 
		
		If SX3->(MsSeek(aCposImp[nI]))
			aAdd(aLogProc, AllTrim(SX3->X3_CAMPO) + " - " + AllTrim(SX3->X3_DESCRIC))
			cMsgLog	+= " - " + AllTrim(SX3->X3_CAMPO) 									
		EndIf 
	EndIf
Next nI

//Pula linha
aAdd(aLogProc, "")

RestArea(aArea)

Return()

//------------------------------------//
// Cadastro de Funcionários          //
//------------------------------------//
Function CallVA010(nChave)

Local aAreaSRA 		:= GetArea()
Private cCadastro	:= Capital( AllTrim( fDesc( "SX2" , "SRA" , "X2Nome()" , NIL , NIL , 1 , .F. ) ) )
if substr(aDados35[oBrw:At()][4],1,2) == "RA"     
	dbSelectArea('SRA')
	dbSetOrder(1)
	If SRA->(dbSeek(nChave))

		Gpea010Vis( "SRA" , , 2 , NIL , .T. )       
        
	Endif
Endif
Restarea(aAreaSra)
Return


Static Function AjustaSXB()
Local aCampos 	:= {} 	// Array para receber a Nova Estrutura da SXB
Local nX	 	:= 0	// Variavel auxiliar utilizada no For-Next



	SXB->( DbSetorder(1) )

	If SXB->( ! dbSeek( "SRADEF" ) )
		//******************************************************************************************************************
		// Nova Estrutura da Consutla SXB RD4ORG
		//******************************************************************************************************************
		aAdd( aCampos, 	{"SRADEF"       ,"1"     ,"01"    ,"RE"       ,"Deficiencia" 	,"Deficiencia"	,"Deficiencia"	,"SRA" })
		Aadd( aCampos,	{"SRADEF"       ,"2"     ,"02"    ,"01"       ,""             		,""             		,""             		,"fTpDefi()"   	})		
		Aadd( aCampos,  {"SRADEF"       ,"5"     ,"03"    ,""         ,""               	,""                 	,""             		,"VAR_IXB"  			})	


		For nX := 1 To Len( aCampos )
			SXB->( Reclock("SXB", .T.) )
			SXB->XB_ALIAS   := aCampos[nX, 1]
			SXB->XB_TIPO    := aCampos[nX, 2]
			SXB->XB_SEQ     := aCampos[nX, 3]
			SXB->XB_COLUNA  := aCampos[nX, 4]
			SXB->XB_DESCRI  := aCampos[nX, 5]
			SXB->XB_DESCSPA := aCampos[nX, 6]
			SXB->XB_DESCENG := aCampos[nX, 7]
			SXB->XB_CONTEM  := aCampos[nX, 8]
			//SXB->XB_WCONTEM := aCampos[nX, 9]
			SXB->( MsUnlock() )
		Next nX
	Endif

	If SXB->( ! dbSeek( "SRACLA" ) )
		//******************************************************************************************************************
		// Nova Estrutura da Consutla SXB RD4ORG
		//******************************************************************************************************************
		aAdd( aCampos, 	{"SRACLA"      ,"1"     ,"01"    ,"RE"       ,"Classe Est" 	,"Classe Est"	,"Classe Est"	,"SRA" })
		Aadd( aCampos,	{"SRACLA"      ,"2"     ,"02"    ,"02"       ,""             		,""             		,""             		,"fTpEst()"   	})		
		Aadd( aCampos,  {"SRACLA"      ,"5"     ,"03"    ,""         ,""               	,""                 	,""             		,"VAR_IXB"  			})	


		For nX := 1 To Len( aCampos )
			SXB->( Reclock("SXB", .T.) )
			SXB->XB_ALIAS   := aCampos[nX, 1]
			SXB->XB_TIPO    := aCampos[nX, 2]
			SXB->XB_SEQ     := aCampos[nX, 3]
			SXB->XB_COLUNA  := aCampos[nX, 4]
			SXB->XB_DESCRI  := aCampos[nX, 5]
			SXB->XB_DESCSPA := aCampos[nX, 6]
			SXB->XB_DESCENG := aCampos[nX, 7]
			SXB->XB_CONTEM  := aCampos[nX, 8]
			//SXB->XB_WCONTEM := aCampos[nX, 9]
			SXB->( MsUnlock() )
		Next nX
	Endif

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³fTpDefi   ³ Autor ³ Marcia Moura		    ³ Data ³ 13/08/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Selecionar Informacao sobre Deficiencia Funcionario         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ fTpDefi   											 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Cadastro tabela SRA - Campo RA_PORTDEF					  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function fTpDefi()

Local cTitulo:= OemtoAnsi(STR0156) //"Informacoes Deficiencia" //
Local MvPar
Local MvParDef := "1234"
Local MvParDef2:= "123456"
Local lRet := .T.
Local lOpt := .F.
Local cAlias := Alias()
				//"Portador de Deficiencia"	## "Motora"				##"Portador de Deficiencia"## Auditiva" 	##"Portador de Deficiencia" ## "Visual" 			##"Funcionario Reabilitado"
Static aCat:={"1-"+OemtoAnsi(STR0164)+" "+OemtoAnsi(STR0158),"2-"+OemtoAnsi(STR0164)+" "+OemtoAnsi(STR0159),"3-"+OemtoAnsi(STR0164)+" "+OemtoAnsi(STR0160),"4-"+OemtoAnsi(STR0164)+" "+OemtoAnsi(STR0163)}
Static aCat2:={"1-"+OemtoAnsi(STR0164)+" "+OemtoAnsi(STR0158),;  //Fisica
				"2-"+OemtoAnsi(STR0164)+" "+OemtoAnsi(STR0159),; //Auditiva
				"3-"+OemtoAnsi(STR0164)+" "+OemtoAnsi(STR0160),; //Visual
				"4-"+OemtoAnsi(STR0164)+" "+OemtoAnsi(STR0161),; //"Mental"
				"5-"+OemtoAnsi(STR0164)+" "+OemtoAnsi(STR0162),; //"Intelectual"
				"6-"+OemtoAnsi(STR0163)}						 //"O trabalhador é reabilitado, e apto a retornar ao trabalho")}


	MvPar:=&(Alltrim(ReadVar()))		 // Carrega Nome da Variavel do Get em Questao
	mvRet:=Alltrim(ReadVar())			 // Iguala Nome da Variavel ao Nome variavel de Retorno

	// Chama funcao f_Opcoes
	If !aEfd[2]
		lOpt := f_Opcoes(@MvPar,cTitulo,aCat,MvParDef,12,49,.F.)
	Else
		lOpt := f_Opcoes(@MvPar,cTitulo,aCat2,MvParDef2,12,49,.F.)
	EndIf

	If lOpt
		&MvRet :=  MvPar
	EndIf

	VAR_IXB := MvPar
	
Return( lRet )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³fTpEst()  ³ Autor ³ Marcia Moura		    ³ Data ³ 13/08/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Classe de estrangeiro                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ fTpEst    											 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Cadastro tabela SRA - Campo RA_PORTDEF					  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function fTpEst()

Local cTitulo:= OemtoAnsi(STR0169) 

Local MvPar    	:=""
Local MvParDef 	:=""
Local lRet     	:= .T.
Local l1Elem   	:= .T.
Local oWnd
Local cTeste
Local cAlias := Alias()

If Alltrim(ReadVar())= "M->RA_CLASEST"

	aOcor := {;
	OemToAnsi(STR0170),;		//"01 - Visto permanente;"      
	OemToAnsi(STR0171),;		//"02 - Visto temporário;" 
	OemToAnsi(STR0172),;		//"03 - Asilado;"
	OemToAnsi(STR0173),;		//"04 - Refugiado;" 
	OemToAnsi(STR0174),;		//"05 - Solicitante de Refúgio;"   
	OemToAnsi(STR0175),;		//"06 - Residente em país fronteiriço ao Brasil;"  
	OemToAnsi(STR0176),;		//"07 - Deficiente físico e com mais de 51 anos;"  
	OemToAnsi(STR0177),;		//"08 - Com residência provisória e anistiado, em situação irregular;"
	OemToAnsi(STR0178),;		//"09 - Permanência no Brasil em razão de filhos ou cônjuge brasileiros;"  
	OemToAnsi(STR0179),;		//""10 - Beneficiado pelo acordo entre países do Mercosul;" 
	OemToAnsi(STR0180),;		//"11 - Dependente de agente diplomático e/ou consular de países que mantém convênio de reciprocidade para o exercício de atividade remunerada no Brasil;"   
	OemToAnsi(STR0181) ;   		//"12 - Beneficiado pelo Tratado de Amizade, Cooperação e Consulta entre a República Federativa do Brasil e a República Portuguesa."   
	}


	MvPar:=&(Alltrim(ReadVar()))		 // Carrega Nome da Variavel do Get em Questao
	mvRet:=Alltrim(ReadVar())			 // Iguala Nome da Variavel ao Nome variavel de Retorno



	MvParDef:= "010203040506070809101112"
	cTeste	:= "01#02#03#04#05#06#07#08#09#10#11#12"	

	
	
	f_Opcoes(@MvPar,cTitulo,aOcor,MvParDef,,,.T.,2)  	//Chama funcao f_Opcoes

	VAR_IXB := MvPar
Endif
	
Return( lRet )


/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fCargHorar³ Autor ³ Alessandro Santos     ³ Data ³03/03/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Realiza carga das tabelas de Horarios para o TAF            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³ fCargHorar()                                           	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³ nOpc - Numero da acao Aitva (inc- alt- vis - apagar)       ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM023						                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Static Function fCargHorar(cMesAno, nOpcA, aLogProc, dDataRef, aDados, aArrayFil)

Local oModel		:= Nil
Local aArea	    	:= GetArea()
Local aAreaSR6  	:= SR6->(GetArea())
Local aAreaSPA  	:= SPA->(GetArea())
Local aAreaSPJ  	:= SPJ->(GetArea())
Local cAliasTMP 	:= GetNextAlias()
Local cTpInterv		:= ""
Local cSeek			:= ""
Local cMsgLog		:= ""
Local cXml			:= ""
Local cFilEnv		:= aArrayFil[2]
Local nHrSaida		:= 0
Local nDurInt		:= 0
Local nDuracao		:= 0
Local nDeltaE		:= 0
Local nDeltaS		:= 0
Local nOpc 			:= 3 
Local nI  			:= 0
Local lSemFilial	:= .F. 
Local lContinua		:= .T.
Local aIncons  		:= {}
Local aHorario 		:= {}
Local aErros		:= {} 
Local nPosH			:= 0  
Local nZ 			:= 0
Local cFilDe		:= ""
Local cFilAte		:= ""
Local cQryWhere   	:= "%"
Local cMenIni		:= ""


//Tratamento de compartilhamento da tabela SR6
If FWModeAccess("SR6", 1) == "C" .AND. FWModeAccess("SR6", 2) == "C" .AND. FWModeAccess("SR6", 3) == "C" //SR6 compartilhada							 
	lSemFilial := .T.								
EndIf

If !Empty(cFilEnv)
	//Busca informacoes de horarios
	#IFDEF TOP
		If !ExeInAs400()										
			// Define o tipo de verbas a serem consideradas
	   		Pergunte("GPM035",.F.)
	   		cFilde := MV_PAR01
	   		cFilAte := MV_PAR02 
	   		cQryWhere += "(SR6.R6_FILIAL >= '" + xFilial("SR6",cFilde) + "' AND SR6.R6_FILIAL <= '" + xFilial("SR6",cFilAte) + "') %" 
		
			//Query para buscar informacoes de turnos e horários		
			BeginSql alias cAliasTMP
				SELECT 
					R6_FILIAL, R6_DESC, R6_TPJORN, PJ_TURNO, PJ_SEMANA, PJ_DIA, PJ_ENTRA1, PJ_ENTRA2,
					PJ_ENTRA3, PJ_ENTRA4,PJ_SAIDA1, PJ_SAIDA2, PJ_SAIDA3, PJ_SAIDA4, PJ_HRSTRAB, PJ_HRSTRA2,      
					PJ_HRSTRA3, PJ_HRSTRA4, PJ_HRSINT1, PJ_HRSINT2, PJ_HRSINT3, PJ_INTERV1, PJ_INTERV2, PJ_INTERV3 				
				FROM 
					%table:SR6% SR6
				INNER JOIN 
					%table:SPJ% SPJ
				ON
					R6_FILIAL = PJ_FILIAL AND R6_TURNO = PJ_TURNO								 				
				WHERE 
					SR6.%notDel% AND SPJ.PJ_TPDIA = %exp:"S"% AND SPJ.%notDel% AND %exp:cQryWhere% 					
		   		ORDER BY 
		   			SR6.R6_FILIAL, SR6.R6_TURNO, SPJ.PJ_SEMANA, SPJ.PJ_DIA
			EndSql
		
			dbSelectArea(cAliasTMP)
		EndIf
		
		(cAliasTMP)->(dbGoTop()) //Posiciona no inicio do arquivo temporario
			
		While (cAliasTMP)->(!EOF())
			//Verifica filiais					 			
			If lSemFilial //Compartilhada
				lContinua := .T.
			ElseIf aScan(aArrayFil[3], {|X| FwxFilial("SR6", X) == (cAliasTMP)->R6_FILIAL}) > 0 //Exclusiva				
				lContinua := .T.
			Else
				lContinua := .F.		
			EndIf
			
			If lContinua
				//Busca Regras
				SPA->(dbGoTop()) //Posiciona no inicio da tabela de regras
											
				While SPA->(!EOF())								
					//Horario de saida
					If (cAliasTMP)->PJ_SAIDA4 <> 0 
						nHrSaida := (cAliasTMP)->PJ_SAIDA4
					ElseIf (cAliasTMP)->PJ_SAIDA3 <> 0
						nHrSaida := (cAliasTMP)->PJ_SAIDA3				
					ElseIf (cAliasTMP)->PJ_SAIDA2 <> 0
						nHrSaida := (cAliasTMP)->PJ_SAIDA2
					Else
						nHrSaida := (cAliasTMP)->PJ_SAIDA1				
					EndIf
					
					//Tempo de durcao
					nDuracao := Int((cAliasTMP)->PJ_HRSTRAB) * 60 + (((cAliasTMP)->PJ_HRSTRAB - Int((cAliasTMP)->PJ_HRSTRAB)) * 100)        
					nDuracao += Int((cAliasTMP)->PJ_HRSTRA2) * 60 + (((cAliasTMP)->PJ_HRSTRA2 - Int((cAliasTMP)->PJ_HRSTRA2)) * 100)
					nDuracao += Int((cAliasTMP)->PJ_HRSTRA3) * 60 + (((cAliasTMP)->PJ_HRSTRA3 - Int((cAliasTMP)->PJ_HRSTRA3)) * 100) 
					nDuracao += Int((cAliasTMP)->PJ_HRSTRA4) * 60 + (((cAliasTMP)->PJ_HRSTRA4 - Int((cAliasTMP)->PJ_HRSTRA4)) * 100)
					
					//Tempo de Intervalo
					nDurInt := Int((cAliasTMP)->PJ_HRSINT1) * 60 + (((cAliasTMP)->PJ_HRSINT1 - Int((cAliasTMP)->PJ_HRSINT1)) * 100)
					nDurInt += Int((cAliasTMP)->PJ_HRSINT2) * 60 + (((cAliasTMP)->PJ_HRSINT2 - Int((cAliasTMP)->PJ_HRSINT2)) * 100)
					nDurInt += Int((cAliasTMP)->PJ_HRSINT3) * 60 + (((cAliasTMP)->PJ_HRSINT3 - Int((cAliasTMP)->PJ_HRSINT3)) * 100)
														
					//Tipo de Intervalo
					If SPA->PA_INMOVEL = "S"		
						cTpInterv := "2"
					Else
						cTpInterv := "1"
					EndIf										
																																			
					//Monta chave de busca									
					cSeek := (cAliasTMP)->R6_FILIAL + (cAliasTMP)->PJ_TURNO + (cAliasTMP)->PJ_SEMANA + (cAliasTMP)->PJ_DIA
					
					nPosH 	:= aScan( aHorario , { |x| x[17] == cSeek  } )
					if nPosH == 0 						
						aAdd	( aHorario , {cFilEnv,;                       
											(cAliasTMP)->R6_FILIAL + (cAliasTMP)->PJ_TURNO + SPA->PA_CODIGO + (cAliasTMP)->(PJ_SEMANA + PJ_DIA),;
											(cAliasTMP)->PJ_ENTRA1,;
											nHrSaida,;
											nDuracao,;  
											(cAliasTMP)->PJ_TURNO,;
											cTpInterv,;
											IIF((cAliasTMP)->PJ_INTERV1 == "S" .And. cTpInterv == "1", (cAliasTMP)->PJ_SAIDA1, 0),;
											IIF((cAliasTMP)->PJ_INTERV1 == "S" .And. cTpInterv == "1", (cAliasTMP)->PJ_ENTRA2, 0),;
											Int((cAliasTMP)->PJ_HRSINT1) * 60 + (((cAliasTMP)->PJ_HRSINT1 - Int((cAliasTMP)->PJ_HRSINT1)) * 100),;
											IIF((cAliasTMP)->PJ_INTERV2 == "S" .And. cTpInterv == "1", (cAliasTMP)->PJ_SAIDA2, 0),;
											IIF((cAliasTMP)->PJ_INTERV2 == "S" .And. cTpInterv == "1", (cAliasTMP)->PJ_ENTRA3, 0),;
											Int((cAliasTMP)->PJ_HRSINT2) * 60 + (((cAliasTMP)->PJ_HRSINT2 - Int((cAliasTMP)->PJ_HRSINT2)) * 100),;
											IIF((cAliasTMP)->PJ_INTERV3 == "S" .And. cTpInterv == "1", (cAliasTMP)->PJ_SAIDA3, 0),;
											IIF((cAliasTMP)->PJ_INTERV3 == "S" .And. cTpInterv == "1", (cAliasTMP)->PJ_ENTRA4, 0),;
											Int((cAliasTMP)->PJ_HRSINT3) * 60 + (((cAliasTMP)->PJ_HRSINT3 - Int((cAliasTMP)->PJ_HRSINT3)) * 100),;											
											(cAliasTMP)->R6_FILIAL + (cAliasTMP)->PJ_TURNO + (cAliasTMP)->PJ_SEMANA + (cAliasTMP)->PJ_DIA,;						
											(cAliasTMP)->R6_DESC})
					Endif
				
					SPA->(dbSkip())
				EndDo
			EndIf
			
			(cAliasTMP)->(dbSkip())		
		EndDo
	#ELSE		
		SPJ->(dbSetOrder(1))

		cAliasTMP 	:= "SR6"      
		dbSelectArea(cAliasTMP)		
		
		//Busca informacoes de horarios
		SR6->(dbGoTop()) //Posiciona no inicio da tabela de turnos
							
		While SR6->(!EOF()) //Turnos
			//Verifica filiais					 			
			If lSemFilial //Compartilhada
				lContinua := .T.
			ElseIf aScan(aArrayFil[3], {|X| FwxFilial("SR6", X) == SR6->R6_FILIAL}) > 0 //Exclusiva				
				lContinua := .T.
			Else
				lContinua := .F.		
			EndIf
				
			If lContinua						
				If SPJ->(MsSeek(xFilial("SPJ") + SR6->R6_TURNO)) 				
					While SPJ->(!EOF()) .And. SPJ->(PJ_FILIAL + PJ_TURNO) == SR6->(R6_FILIAL + R6_TURNO) //Horario
						lContinua := .T.
						
						If SPJ->PJ_TPDIA <> "S"
							lContinua := .F.			
						EndIf
						
						If lContinua
							//Horario de saida
							If SPJ->PJ_SAIDA4 <> 0 
								nHrSaida := SPJ->PJ_SAIDA4
							ElseIf SPJ->PJ_SAIDA3 <> 0
								nHrSaida := SPJ->PJ_SAIDA3				
							ElseIf SPJ->PJ_SAIDA2 <> 0
								nHrSaida := SPJ->PJ_SAIDA2
							Else
								nHrSaida := SPJ->PJ_SAIDA1				
							EndIf
							
							//Tempo de duracao
							nDuracao := Int(SPJ->PJ_HRSTRAB) * 60 + ((SPJ->PJ_HRSTRAB - Int(SPJ->PJ_HRSTRAB)) * 100)        
							nDuracao += Int(SPJ->PJ_HRSTRA2) * 60 + ((SPJ->PJ_HRSTRA2 - Int(SPJ->PJ_HRSTRA2)) * 100)
							nDuracao += Int(SPJ->PJ_HRSTRA3) * 60 + ((SPJ->PJ_HRSTRA3 - Int(SPJ->PJ_HRSTRA3)) * 100) 
							nDuracao += Int(SPJ->PJ_HRSTRA4) * 60 + ((SPJ->PJ_HRSTRA4 - Int(SPJ->PJ_HRSTRA4)) * 100)
							
							//Busca Regras
							SPA->(dbGoTop()) //Posiciona no inicio da tabela de regras
												
							While SPA->(!EOF())
								If fGp23Comp(SPA->PA_FILIAL, SR6->R6_FILIAL)													
									//Tipo de Intervalo
									If SPA->PA_INMOVEL = "S"		
										cTpInterv := "2"
									Else
										cTpInterv := "1"
									EndIf																
																														
			 						cSeek += SR6->R6_FILIAL + SPJ->PJ_TURNO + SPJ->PJ_SEMANA + SPJ->PJ_DIA
								
									nPosH 	:= aScan( aHorario , { |x| x[17] == cSeek  } )
									if nPosH == 0 						
										aAdd	( aHorario , {cFilEnv,;                       
												SR6->R6_FILIAL + SPJ->PJ_TURNO + SPA->PA_CODIGO + SPJ->(PJ_SEMANA + PJ_DIA),;
												SPJ->PJ_ENTRA1,;
												nHrSaida,;
												nDuracao,;  
												SPJ->PJ_TURNO,;
												cTpInterv,;
												IIF(SPJ->PJ_INTERV1 == "S" .And. cTpInterv == "1", SPJ->PJ_SAIDA1, 0),;
												IIF(SPJ->PJ_INTERV1 == "S" .And. cTpInterv == "1", SPJ->PJ_ENTRA2, 0),;
												Int(SPJ->PJ_HRSINT1) * 60 + ((SPJ->PJ_HRSINT1 - Int(SPJ->PJ_HRSINT1)) * 100),;
												IIF(SPJ->PJ_INTERV2 == "S" .And. cTpInterv == "1", SPJ->PJ_SAIDA2, 0),;
												IIF(SPJ->PJ_INTERV2 == "S" .And. cTpInterv == "1", SPJ->PJ_ENTRA3, 0),;
												Int(SPJ->PJ_HRSINT2) * 60 + ((SPJ->PJ_HRSINT2 - Int(SPJ->PJ_HRSINT2)) * 100),;
												IIF(SPJ->PJ_INTERV3 == "S" .And. cTpInterv == "1", SPJ->PJ_SAIDA3, 0),;
												IIF(SPJ->PJ_INTERV3 == "S" .And. cTpInterv == "1", SPJ->PJ_ENTRA4, 0),;
												Int(SPJ->PJ_HRSINT3) * 60 + ((SPJ->PJ_HRSINT3 - Int(SPJ->PJ_HRSINT3)) * 100),;										
												SR6->R6_FILIAL + SPJ->PJ_TURNO + SPJ->PJ_SEMANA + SPJ->PJ_DIA,;						
												SR6->R6_DESC})
									Endif
								EndIf
								
								SPA->(dbSkip())
							EndDo	
						EndIf
						
						SPJ->(dbSkip())
					EndDo
				EndIf									
			EndIf
			
			SR6->(dbSkip())
		EndDo
	#ENDIF

	//Verificacao da condicao do registro para DBF
	If Empty(cMenIni)        
		cMenIni := OemToAnsi(STR0166) + Chr(13) + Chr(10) //##"Inconsistências de Turnos/Horários de Trabalho - Os campos abaixo estão vazios e são de preenchimento obrigatórios:" 										
		aAdd(aLogProc, cMenIni)
		aAdd(aLogProc, "")
		aAdd(aLogProc, "")
	EndIf

	//Inicializa regua de processamento
	For nZ := 1 to len(aHorario)
		fG17VSR6(aHorario[nZ]) // se voltar false significa inconsistencia
		
		//Incrementa regua
		IncProc(OemToAnsi(STR0069) + " " + aHorario[nZ,6] + " " + aHorario[nZ,18]) //##"Gerando o registro de: "
	Next nZ		
EndIf

//Verifica se alias esta em uso
#IFDEF TOP
	If (Select(cAliasTMP) > 0)
		(cAliasTMP)->(dbCloseArea())
	EndIf
#ENDIF

RestArea(aAreaSR6)
RestArea(aAreaSPA)
RestArea(aAreaSPJ)
RestArea(aArea)

Return()

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±± 
±±³Funcao    ³fCargFunc ³ Autor ³ Alessandro Santos     ³ Data ³03/02/2014³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Descricao ³Realiza carga das tabelas de funcoes para o TAF             ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sintaxe   ³ fCargFunc()                                          	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Parametros³                                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³ Uso      ³ GPEM023						                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */

Static Function fCargFunc(cMesAno, nOpcA, aLogProc, dDataRef, aDados, aArrayFil)

Local cQryWhere   	:= "%"
Local cMenIni   	:= "" 
Local cFilEnv		:= aArrayFil[2]
Local aArea		 	:= GetArea()
Local aAreaSRJ  	:= SRJ->(GetArea())
Local cAliasSRJ		:= GetNextAlias()     
Local lSemFilial	:= .F.
Local cFilDe:= ""
Local cFilAte:= ""
  

//Tratamento de compartilhamento da tabela SRJ
If FWModeAccess("SRJ", 1) == "C" .AND. FWModeAccess("SRJ", 2) == "C" .AND. FWModeAccess("SRJ", 3) == "C" //SRJ compartilhada							 
	lSemFilial := .T.								
EndIf	

If !Empty(cFilEnv)
	//Busca informacoes SRJ - Funcoes
	#IFDEF TOP
		If !ExeInAs400()									
			// Define o tipo de verbas a serem consideradas
	   		Pergunte("GPM035",.F.)
	   		cFilde := MV_PAR01
	   		cFilAte := MV_PAR02 
	   		cQryWhere += "(SRJ.RJ_FILIAL >= '" + xFilial("SRJ",cFilde) + "' AND SRJ.RJ_FILIAL <= '" + xFilial("SRJ",cFilAte) + "') %" 
		
			//Query para buscar informacoes de funções		
			BeginSql alias cAliasSRJ
				SELECT 
					RJ_FILIAL, RJ_FUNCAO, RJ_DESC, RJ_CODCBO
				FROM 
					%table:SRJ% SRJ			
				WHERE 
					SRJ.%notDel% 			
	   			ORDER BY 
	   				SRJ.RJ_FILIAL, SRJ.RJ_FUNCAO
			EndSql
	
			dbSelectArea(cAliasSRJ)
		EndIf
	#ELSE
		cAliasSRJ := "SRJ"
		dbSelectArea(cAliasSRJ)		
	#ENDIF
	
	//Posiciona no inicio do arquivo
	(cAliasSRJ)->(dbGoTop())
		          		  				
	While (cAliasSRJ)->(!EOF())	
		 					
		//Verificacao da condicao do registro para DBF
		If Empty(cMenIni)        
			cMenIni := OemToAnsi(STR0168) + Chr(13) + Chr(10) //##"Inconsistências de Funções:" 										
			aAdd(aLogProc, cMenIni)
			aAdd(aLogProc, "")
			aAdd(aLogProc, "")
		EndIf
		
		If Empty((cAliasSRJ)->RJ_CODCBO)
			SX3->(dbSetOrder(2))
			If SX3->(MsSeek("RJ_CODCBO"))
				aAdd(aLogProc, OemToAnsi(STR0040) + OemToAnsi((cAliasSRJ)->RJ_FILIAL)+OemToAnsi((cAliasSRJ)->RJ_FUNCAO) + " -> " + OemToAnsi((cAliasSRJ)->RJ_DESC)) //##"Processo "
				aAdd(aLogProc, AllTrim(SX3->X3_CAMPO) + " - " + AllTrim(SX3->X3_DESCRIC)+ " - Mot.: " + OemToAnsi(STR0167))
			Endif
			aAdd(aLogProc, "")
		Endif

		//Incrementa regua
		IncProc(OemToAnsi(STR0069) + " " + (cAliasSRJ)->RJ_FUNCAO + " " + (cAliasSRJ)->RJ_DESC) //##"Gerando o registro de: "

		
		(cAliasSRJ)->(dbSkip())
	EndDo
EndIf

//Fecha alias em uso
#IFDEF TOP
	If (Select(cAliasSRJ) > 0)
		(cAliasSRJ)->(dbCloseArea())
	EndIf
#ENDIF

RestArea(aAreaSRJ)
RestArea(aArea)
	
Return()