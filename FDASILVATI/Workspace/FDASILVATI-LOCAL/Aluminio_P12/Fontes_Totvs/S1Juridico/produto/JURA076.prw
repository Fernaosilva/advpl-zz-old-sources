#INCLUDE "JURA076.CH"
#INCLUDE "PROTHEUS.CH"     
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMBROWSE.CH"                        
//#INCLUDE "PRTODEF.CH"

#DEFINE CAMPOSLISTAS 'NTA_DTFLWP, NTA_HORA, NTA_CTIPO,NTA_CRESUL,NTA_COD,NTA_CAJURI'
#DEFINE CAMPOSSTRUCT 'NTA_DTFLWP, NTA_HORA, NTA_CTIPO,NTA_DTIPO,NTA_CRESUL,NTA_DRESUL,NTA_COD,NTA_CAJURI'  

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³JURA076  ³ Autor ³ Marcos Kato           ³ Data ³01/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ Juridico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pesquisa, Cadastro e Relatório Follow-Up                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³ Bops ³ Manutencao Efetuada                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³      ³                                        ³±±
±±³              ³  /  /  ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function JURA076()
Local oDlg, oFld
Local aSize := FWGetDialogSize( oMainWnd )
Local oPnlLFoll, oPnlRFoll, oPnlRFollC, oSplFoll, oSplFollC, oSplFollL
Local oBtnPesq, oBtnClear, oBtnLeg, oBtnSair, oDescConf, oLstPesq  
Local oBtnVis, oBtnInc, oBtnAlt, oBtnExc,oBtCli 
Local oSay1,oSay2,oSay3,oSay4,oSay5,oSay6,oSay7,oSay8,oSay9,oSay10
Local oSay11,oSay12,oSay13,oSay14,oSay15,oSay16,oSay17,oSay18,oSay19,oSay20
Local oSay21
Local oLoc2n 
Local aObj := {}
Local aPosTela := {}     
Local aCMBCfg  := {}
Local aSituac  :={"3="+STR0030,"1="+STR0028,"2="+STR0029}//"1=Em andamento","2=Encerrado","3-Ambos"
Local nClicked := 0    
Local cUser		:= __CUSERID
Local cLoc2n		:= ""
Local nI, aTables  
Local lClicado	:= .F. 
Local lTelaFixo	:= .F. // Iif(GetMV("MV_JCFGFIX"),.T.,.F.)
Local lIsTop		:= .T.                                        
Local cTitCaso	:= RetTitle('NSZ_NUMCAS')               
Local cTitLoja	:= RetTitle('NSZ_LCLIEN')        
Local cTitLcorre:= RetTitle('NUQ_LCORRE')                             
Local cTitresul	:= RetTitle('NTA_CRESUL')
Local cTitadvo	:= RetTitle('NTA_CADVCR')
Local cTitForo	:= RetTitle('NUQ_CLOC2N')                         
Local nSelect   := 1


Private oDescCount, oCountFila, cSQLFeito := ''
Private aHeadStr  := {}, aHeadVis:= {},  aNTE  := {}
Private lPesquisa := .T. 
Private oDtIni,oDtFim,oTipo,oResult,oDescr,oClient,oLoja,oCaso,oSituac
Private oDtOriI,oDtOriF,oPrep,oAdvog,oPart,oCajuri,oCodCorr,oLojCorr, oResp
Private oComarc,oForo,oVara,oProces  
Private dDtIni :=Ctod("//"),dDtFim:=Ctod("//"),dDtOriI:=Ctod("//"),dDtOriF:=Ctod("//")
Private cTpNQS :=Space(5),cResult:=Space(5),cDescr:=Space(100)   
Private cClient:=Space(6),cLoja:=Space(2),cCaso:=Space(6),cSituac:=Space(1)
Private cResp  :=Space(240),cPrep:=Space(4),cAdvog:=Space(6),cPart:=Space(6)    
Private cCajuri:=Space(10),cCodCorr:=Space(6),cLojCorr:=Space(2),cComarc:=Space(4),cForo:=Space(5)    
Private cVara  :=Space(5),cProces:=Space(30)      
Private n                                            

Public oCmbConfig := Nil 

INCLUI := .F.
ALTERA := .T.

//aTables := JURRELASX9('NSZ', .F.)
aTables := {"NT9"}
For nI := 1 to LEN(aTables)
//  REGTOMEMORY(aTables[nI],.T.,,.F.)
  REGTOMEMORY(aTables[nI],.T.)
  M->&(aTables[nI]+'_FILIAL') := xFILIAL(aTables[nI])  
Next                      
If !lTelaFixo
	aCmbCfg:=GetNomesConf()//CONFIGURACAO DOS CAMPOS
Endif
DEFINE MSDIALOG oDlg TITLE STR0001 FROM aSize[1], aSize[2] TO aSize[3], aSize[4] Style DS_MODALFRAME OF oDlg PIXEL //"Pesquisa de Processos"

oPnlLFoll := tPanel():New(0,0,'',oDlg,,,,,,0,0)
oPnlRFoll := tPanel():New(0,0,'',oDlg,,,,,,0,0)

oPnlLFoll:nWidth := 100
oPnlLFoll:Align := CONTROL_ALIGN_LEFT
oPnlRFoll:Align := CONTROL_ALIGN_ALLCLIENT
oPnlLFoll:nCLRPANE := RGB(240,240,240)
oPnlRFoll:nCLRPANE := RGB(255,255,255)

oPnlRFollC := tPanel():New(0,0,'',oPnlRFoll,,,,,,0,0)
oPnlRFollC:nHeight := 25
oPnlRFollC:Align := CONTROL_ALIGN_TOP
oPnlRFollC:nCLRPANE := RGB(240,240,240)

oSplFoll := tSplitter():Create(oPnlRFoll)
oSplFoll:setOrient(1)
oSplFoll:SetOpaqueResize(.T.)
oSplFoll:Align := CONTROL_ALIGN_ALLCLIENT

oSplFollC := TScrollBox():New(oSplFoll,10,10,180,0,.T.,.T.,.T.)
oSplFollL := tPanel():New(0,0,'',oSplFoll,,,,,,0,0)
oSplFollC:Align := CONTROL_ALIGN_TOP
oSplFollL:Align := CONTROL_ALIGN_ALLCLIENT
oSplFollC:nCLRPANE := RGB(240,240,240)
oSplFollL:nCLRPANE := RGB(240,240,240)                                                            

oDescCount := tSay():New(01,01,{||''},oPnlRFollC,,,,,,.T.,,,100,10)
oDescCount:Align := CONTROL_ALIGN_LEFT
oDescCount:lWordWrap    := .T.
oDescCount:lTransparent := .T.  

aHeader:=ListaHead()
aCols:={}
aAdd(aCols,{'BR_VERMELHO',CTOD('//'),'','','','','','','',.F.})
//aCols:=ListaCol(aHeader,,lTelaFixo)
//*************** Panel Lista (oSplFollL) ***************

oLstPesq:= MsNewGetDados():New(000,000,000,000,0,,,,,,,,,,oSplFollL,aHeader,aCols)
oLstPesq:oBrowse:blDblClick := {|| Iif(oLstPesq:oBrowse:nColPos==1,LegFollUp(),CadMenu(1,oLstPesq,oCmbConfig))}
oLstPesq:oBrowse:brClicked:={||MenJur076(oLstPesq)}                          
oLstPesq:oBrowse:bHeaderClick := {|| }
oLstPesq:oBrowse:oMother:oBrowse:bHeaderClick := {|oBrw,nCol,Adim| nClicked := ClickHead(oLstPesq, nCol, nClicked)}                         

oLstPesq:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
oLstPesq:nMAx  := 100000
oLstPesq:Refresh()
oLstPesq:oBrowse:oMother:oBrowse:Enable()
   
oBtnPesq := tButton():New(10,10,STR0002,oPnlLFoll,{|| Pesquisar(lTelaFixo,aObj, oLstPesq)},10,20,,,,.T.) //"Pesquisar"
oBtnPesq:Align := CONTROL_ALIGN_TOP
oBtnVis := tButton():New(10,10,STR0003,oPnlLFoll,{||CadMenu(1,oLstPesq,oCmbConfig)},10,10,,,,.T.) //"Visualizar"
oBtnVis:Align := CONTROL_ALIGN_TOP
oBtnInc := tButton():New(10,10,STR0004,oPnlLFoll,{||CadMenu(3,oLstPesq,oCmbConfig)},10,10,,,,.T.) //"Incluir"
oBtnInc:Align := CONTROL_ALIGN_TOP
oBtnAlt := tButton():New(10,10,STR0005,oPnlLFoll,{||(CadMenu(4,oLstPesq,oCmbConfig), Pesquisar(lTelaFixo,aObj, oLstPesq),.T.)},10,10,,,,.T.) //"Alterar"
oBtnAlt:Align := CONTROL_ALIGN_TOP
oBtnExc := tButton():New(10,10,STR0006,oPnlLFoll,{||(CadMenu(5,oLstPesq,oCmbConfig), Pesquisar(lTelaFixo,aObj, oLstPesq),.T. )},10,10,,,,.T.) //"Excluir"
oBtnExc:Align := CONTROL_ALIGN_TOP
oBtnClear := tButton():New(10,10,STR0007,oPnlLFoll,{|| LimpaPesq(lTelaFixo,aObj)},10,10,,,,.T.) //"Limpar"
oBtnClear:Align := CONTROL_ALIGN_TOP                                                                                                 
oBtnSair := tButton():New(10,10,STR0008,oPnlLFoll,{||oDlg:End()},10,10,,,,.T.) //"Sair"

oBtnSair:Align := CONTROL_ALIGN_TOP
If lTelaFixo
	@ 010, 010 SAY oSay1 PROMPT STR0031	 SIZE 030, 008 OF oSplFollC   PIXEL//"Data Inicial" 
	@ 010, 050 SAY oSay2 PROMPT STR0032  SIZE 030, 008 OF oSplFollC   PIXEL//"Data Final" 
	@ 010, 090 SAY oSay3 PROMPT STR0033	 SIZE 031, 008 OF oSplFollC   PIXEL//"Tipo"  
	@ 010, 130 SAY oSay8 PROMPT cTitCaso SIZE 030, 008 OF oSplFollC   PIXEL//"Caso"	
	@ 010, 170 SAY oSay4 PROMPT cTitresul	 SIZE 031, 008 OF oSplFollC   PIXEL//"Cod.Res" 
	@ 010, 210 SAY oSay5 PROMPT STR0035  SIZE 031, 008 OF oSplFollC   PIXEL//"Descricao follow Up"
	
	@ 020, 010 MSGET oDtIni  VAR dDtIni	 PICTURE "@D"   SIZE 010, 008 OF oSplFollC   PIXEL HasButton
	@ 020, 050 MSGET oDtFim  VAR dDtFim	 PICTURE "@D" 	SIZE 010, 008 OF oSplFollC   PIXEL HasButton
	@ 020, 090 MSGET oTipo   VAR cTpNQS  F3 "NQS" Valid (Empty(cTpNQS).Or.Existcpo('NQS',cTpNQS,1)) ;		
	                                     PICTURE "@!" SIZE 020, 008 OF oSplFollC   PIXEL HasButton  
	@ 020, 130 MSGET oCaso   VAR cCaso   F3 "NVEFOL" Valid(Empty(cCaso).Or.(JA076Cas(cClient,cLoja,cCaso)));	
										 PICTURE "999999" HasButton SIZE 030, 008 OF oSplFollC PIXEL  																										                                      

	@ 020, 170 MSGET oResult VAR cResult F3 "NQN" Valid (Empty(cResult).Or.Existcpo('NQN',cResult,1)) ;
										 PICTURE "@!" SIZE 020, 008 OF oSplFollC   PIXEL HasButton
	@ 020, 210 MSGET oDescr  VAR cDescr SIZE 200, 008 OF oSplFollC   PIXEL
	
	@ 040, 010 SAY oSay6  PROMPT STR0036 SIZE 030, 008 OF oSplFollC   PIXEL//"Cliente" 
	@ 040, 050 SAY oSay7  PROMPT cTitLoja SIZE 030, 008 OF oSplFollC   PIXEL//"Loja" 
	@ 040, 090 SAY oSay9  PROMPT STR0039 SIZE 030, 008 OF oSplFollC   PIXEL//"Situacao" 
	@ 040, 170 SAY oSay10 PROMPT STR0040 SIZE 030, 008 OF oSplFollC   PIXEL//"Responsavel" 
	
	@ 050, 010 MSGET oClient VAR cClient F3 "SA1" PICTURE "@!"   SIZE 030, 008 OF oSplFollC PIXEL HasButton
	@ 050, 050 MSGET oLoja   VAR cLoja	 Valid (Empty(cLoja).Or.Existcpo('SA1',cClient+cLoja,1)) PICTURE "@!" SIZE 010, 008 OF oSplFollC PIXEL
													 
	@ 050, 090 MSCOMBOBOX oSituac VAR cSituac ITEMS aSituac SIZE 068, 065 OF oSplFollC PIXEL 
		
	@ 050, 170 MSGET oResp   VAR cResp SIZE 080, 008 PIXEL OF oSplFollC F3 "RD0FWP"	HasButton
    oResp:bF3 := {|| JbF3LUpMul('RD0FWP', oResp, @cResp)}											  

	@ 070, 010 SAY oSay11 PROMPT STR0041 SIZE 030, 008 OF oSplFollC   PIXEL//"Dt.Orig.Inicial" 
	@ 070, 050 SAY oSay12 PROMPT STR0042 SIZE 030, 008 OF oSplFollC   PIXEL//"Dt.Orig.Final"
	@ 070, 090 SAY oSay13 PROMPT STR0043 SIZE 030, 008 OF oSplFollC   PIXEL//"Preposto" 
	@ 070, 130 SAY oSay15 PROMPT STR0045 SIZE 030, 008 OF oSplFollC   PIXEL//"Participante" 	

	@ 080, 010 MSGET oDtOriI   VAR dDtOriI 	PICTURE "@D" HasButton SIZE 010, 008 OF oSplFollC   PIXEL
	@ 080, 050 MSGET oDtOriF   VAR dDtOriF 	PICTURE "@D" HasButton SIZE 010, 008 OF oSplFollC   PIXEL
	
	@ 080, 090 MSGET oPrep     VAR cPrep  F3 "NQM"    Valid (Empty(cPrep).Or.Existcpo('NQM',cPrep,1)) ;
													  PICTURE "@!" HasButton SIZE 030, 008 OF oSplFollC   PIXEL
													  	
	@ 080, 130 MSGET oPart     VAR cPart  F3 "RD0JUR"	  Valid(Empty(cPart).Or.Existcpo('RD0',cPart,1));
													  PICTURE "@!" HasButton SIZE 030, 008 OF oSplFollC   PIXEL

	@ 100, 010 SAY oSay16 PROMPT STR0046   SIZE 030, 008 OF oSplFollC   PIXEL//"Cod.Corresp."
	@ 100, 050 SAY oSay17 PROMPT cTitLcorre SIZE 030, 008 OF oSplFollC   PIXEL//"Loja Corresp."	
	@ 100, 090 SAY oSay14 PROMPT cTitadvo   SIZE 030, 008 OF oSplFollC   PIXEL//"Advogado"      	
	@ 100, 130 SAY oSay18 PROMPT STR0048   SIZE 030, 008 OF oSplFollC   PIXEL//"Comarca" 
	@ 100, 170 SAY oSay19 PROMPT cTitForo   SIZE 030, 008 OF oSplFollC   PIXEL//"Foro" 
	@ 100, 210 SAY oSay20 PROMPT STR0050   SIZE 030, 008 OF oSplFollC   PIXEL//"Vara" 	

	@ 110, 010 MSGET oCodCorr  VAR cCodCorr  F3 "SA2NUQ"	PICTURE "@!" HasButton 	SIZE 030, 008 OF oSplFollC   PIXEL
	@ 110, 050 MSGET oLojCorr  VAR cLojCorr  			Valid (Empty(cLojCorr).Or.Existcpo('SA2',cCodCorr+cLojCorr,1)) ;
														PICTURE "@!"    		SIZE 010, 008 OF oSplFollC   PIXEL
														
	@ 110, 090 MSGET oAdvog    VAR cAdvog F3 "SU5FWP" Valid (Empty(cAdvog).Or. ExistCpo('SU5', cAdvog,1));
                									  PICTURE "@!" HasButton SIZE 030, 008 OF oSplFollC   PIXEL														
														
	@ 110, 130 MSGET oComarc   VAR cComarc  F3 "NQ6" 	Valid (Empty(cComarc).Or.Existcpo('NQ6',cComarc,1)) ;
														PICTURE "@!" HasButton 	SIZE 030, 008 OF oSplFollC   PIXEL
	@ 110, 170 MSGET oForo     VAR cForo    F3 "NQCNQ6" Valid (Empty(cForo).Or.Existcpo('NQC',cForo,1)) ;
														PICTURE "@!" HasButton 	SIZE 030, 008 OF oSplFollC   PIXEL
	@ 110, 210 MSGET oVara     VAR cVara    F3 "NQENQC"	Valid (Empty(cVara).Or.Existcpo('NQE',cVara,1)) ;
														PICTURE "@!" HasButton 	SIZE 030, 008 OF oSplFollC   PIXEL 
	@ 110, 250 MSGET oLoc2n    VAR cLoc2n            			    			SIZE 030, 008 OF oSplFollC   PIXEL 

	@ 130, 010 SAY oSay21 PROMPT STR0051 				            		SIZE 020, 008 OF oSplFollC   PIXEL//"Cajuri"
	@ 130, 090 SAY oSay22 PROMPT STR0052    								SIZE 040, 008 OF oSplFollC   PIXEL//"Num.Processo" 
	@ 140, 010 MSGET oCajuri   VAR cCajuri 				PICTURE "@!"		SIZE 050, 008 OF oSplFollC   PIXEL
	@ 140, 090 MSGET oProces   VAR cProces  			PICTURE "@!"		SIZE 100, 008 OF oSplFollC   PIXEL
	
	oLoc2n:Hide() 	
	
  //cResp    := RangeExpr( cResp , 'RD0_COD', 'C', lIsTop, 0 )
  //cResp    := IIf( Empty( cResp  ), cResp , StrTran( SubStr( cResp , At( 'IN(', cResp  ) + 2 ), '))', ')'  ) )	
	
Else//CONFIGURACAO DOS CAMPOS
	oDescConf := tSay():New(05,01,{|| ' '+STR0009+' '},oPnlRFollC,,,,,,.T.,,,38,10) //"Configurações:"
	oDescConf:Align := CONTROL_ALIGN_LEFT
	oDescConf:BLDBLCLICK := {|| IIF(lClicado, MostraSQL(lTelaFixo,aObj, oLstPesq,Nselect), ), lClicado := .T.}
	oDescConf:lWordWrap  := .T.
	oDescConf:lTransparent := .T.
	                              
	oCmbConfig := TJurCmbBox():New(10,10,80,10,oPnlRFollC,aCmbCFG,{|| RefazTela(oSplFollC, @aObj, oCmbConfig, @aPosTela, @nSelect),;
	ZeraLista(oLstPesq,lTelaFixo,aObj), SetCpoMemory(aObj)})

  	IIF(LEN(oCmbConfig:aItems) == 2, oCmbConfig:Select(1), )

	oCmbConfig:oCombo:bLostFocus := {|| oBtnPesq:SetFocus()}
	oCmbConfig:SetAlign(CONTROL_ALIGN_LEFT)  

Endif        

oBtnPesq:SetFocus()


ACTIVATE MSDIALOG oDlg CENTER

Return NIL


Static Function CadMenu(nOpc,oLstPesq,oCmbConfig)
Local lRet  :=.T.
Local lMenuBrow := .F.//Tratamento para o firstJuri - ExistBlock("J076MEN")
Default nOpc:=3

Do While lRet
	lRet:=JurProc(GetListaCod(oLstPesq),nOpc,oCmbConfig)
	If lMenuBrow
		lRet:=ExecBlock("J076MEN", .F., .F. )
	ElseIf lRet .And. nOpc==3
		lRet:=JurProc(GetListaCod(oLstPesq),nOpc,oCmbConfig)
	Else
		lRet:=.F.
	Endif
End

Return lRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³GetListaCod ³ Autor ³ Marcos Kato         ³ Data ³01/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ Juridico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao utilizada para retornar o codigo follow up          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GetListaCod(oLstPesq)
Local nPosFoll:=0                            
nPosFoll:=Ascan(oLstPesq:aHEADER,{|x| AllTrim(x[2])=="NTA_COD"})
Return IIF( LEN(oLstPesq:aCols)>0 .And. nPosFoll>0, oLstPesq:aCols[oLstPesq:NAT][nPosFoll],"" )
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³GetListaCod ³ Autor ³ Marcos Kato         ³ Data ³01/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ Juridico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao utilizada para retornar o codigo follow up          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MenJur076(oLstPesq)
Local oMenu
Local oMenuItem := {}
Local cParams,cOptions
MENU oMenu POPUP                      
aAdd( oMenuItem, MenuAddItem( STR0019,,, .T.,,,, oMenu, { ||RelCrys076("F",oLstPesq)},,,,, { || .T. } ) )//"Relatorio Follow-Up"
//aAdd( oMenuItem, MenuAddItem( STR0020,,, .T.,,,, oMenu, { ||RelCrys076("P",oLstPesq)},,,,, { || .T. } ) )//"Relatorio Pauta Compromisso"
//aAdd( oMenuItem, MenuAddItem( STR0021,,, .T.,,,, oMenu, { ||RelCrys076("E",oLstPesq)},,,,, { || .T. } ) )//"Relatorio Follow-Up Excel"
ENDMENU
ACTIVATE POPUP oMenu AT CoordX(), CoordY()
Return   
         
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³CoordX() ³ Autor ³ Marcos Kato                  ³ Data ³08/02/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Posiciona horizontal do Menu Popup                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function CoordX()
Local nRet := 130
If (Alltrim(GetTheme()) == "FLAT") .Or. SetMdiChild()
	nRet := 320
EndIf
Return nRet      


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³CoordY() ³ Autor ³ Marcos Kato                  ³ Data ³08/02/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Posiciona vertical do Menu Popup                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function CoordY()
Local nRet := 160
If (Alltrim(GetTheme()) == "FLAT") .Or. SetMdiChild()
	nRet := 620
EndIf
Return nRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³GetNomesConf()³ Autor ³Felipe Conti       ³ Data ³01/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ Juridico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Função utilizada para pegar as configurações de layout de  ³±± 
±±³          ³ campos referenciado ao usuário logado.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GetNomesConf()
Local aRet := {}
Local cCodPart := __CUSERID

DbSelectArea("NVK")
NVK->(DBSetOrder(2))
NVK->(dbGoTop())
NVK->(DBSeek(xFILIAL('NVK') + cCodPart))
While !NVK->(EOF()) .And. NVK->NVK_CUSER == cCodPart
	DbSelectArea("NVG")
	NVG->(DBSetOrder(1))
	NVG->(dbGoTop())
	If NVG->(DBSeek(xFILIAL('NVG') + AvKey(NVK->NVK_PESQ,"NVG_DESC")))
		If NVG->NVG_TPPESQ=="F"
			aAdd(aRet,NVK->NVK_PESQ)
		Endif	
	Endif
	NVK->(dbSkip())
End
If Empty(aRet) .Or. aScan(aRet,PADR('', LEN(NVK->NVK_PESQ))) == 0
	aAdd(aRet, '')
EndIF
Return aRet
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ListaHead()  ³ Autor ³Felipe Conti       ³ Data ³01/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ Juridico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Função utilizada para configurar o cabeçalho da lista      ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ListaHead()
Local nI
Local aCampos    := STRToArray(CAMPOSSTRUCT, ',') 
Local cCamposAdd := ''
Default aHeadStr :={}                                           
                                                  
//Tratamento para o firstJuri - 
/*if ExistBlock('JA76ARETCAM')
  cCamposAdd := ExecBlock('JA76ARETCAM',.F.,.F.)
  cCamposAdd += ',' + CAMPOSSTRUCT
  aCampos    := STRToArray(cCamposAdd, ',')   
Endif
*/
aAdd( aHeadStr, {" ","cBMP","@BMP",2,0,".T."," ","C"," ","V"} )
aAdd( aHeadVis, {" ","cBMP","@BMP",2,0,".T."," ","C"," ","V"} )
dbSelectArea('SX3')
SX3->( dbSetOrder(2) )
For nI := 1 to LEN(aCampos)
	SX3->( dbSeek(aCampos[nI]) )
	If X3USO( SX3->X3_USADO ) .AND. cNivel >= SX3->X3_NIVEL
		aAdd( aHeadStr, { ;
		AllTrim( X3Titulo() ), ;  // 01 - Titulo
		SX3->X3_CAMPO      , ;    // 02 - Campo
		SX3->X3_PICTURE    , ;    // 03 - Picture
		SX3->X3_TAMANHO    , ;    // 04 - Tamanho
		SX3->X3_DECIMAL    , ;    // 05 - Decimal
		SX3->X3_VALID      , ;    // 06 - Valid
		SX3->X3_USADO      , ;    // 07 - Usado
		SX3->X3_TIPO       , ;    // 08 - Tipo
		SX3->X3_F3         , ;    // 09 - F3
		SX3->X3_CONTEXT    } )    // 10 - Contexto
		
		If SX3->X3_CAMPO<>"NTA_CTIPO" .And. SX3->X3_CAMPO<>"NTA_CRESUL"
			aAdd( aHeadVis, { ;
			AllTrim( X3Titulo() ), ;  // 01 - Titulo
			SX3->X3_CAMPO      , ;    // 02 - Campo
			SX3->X3_PICTURE    , ;    // 03 - Picture
			SX3->X3_TAMANHO    , ;    // 04 - Tamanho
			SX3->X3_DECIMAL    , ;    // 05 - Decimal
			SX3->X3_VALID      , ;    // 06 - Valid
			SX3->X3_USADO      , ;    // 07 - Usado
			SX3->X3_TIPO       , ;    // 08 - Tipo
			SX3->X3_F3         , ;    // 09 - F3
			SX3->X3_CONTEXT    } )    // 10 - Contexto
		Endif
	EndIf

Next
Return aHeadVis
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ListaCol()    ³ Autor ³Marcos Kato        ³ Data ³01/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ Juridico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Função utilizada para preencher a lista                    ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ListaCol(cSQL,lTelaFixo) 

Local aCol   := {}
Local aArea  := GetArea()
Local nLinha := 0, nCols  := 0
Local cLista := GetNextAlias()
Local cCdTpo := "", cCdRes := "" 
Local nPos	 := 0
Local nNTE   := 0
Local nX     := 0
Local nQtd   := 0    
Local cNTA	 := Alltrim(RetSqlName("NTA"))
Local cNSZ	 := Alltrim(RetSqlName("NSZ"))
Local cNUQ	 := Alltrim(RetSqlName("NUQ"))
Local cNTE	 := Alltrim(RetSqlName("NTE"))
Local lContResp:=.F.
Local oVerde:="BR_VERDE"//LoadBitmap( GetResources(),"BR_VERDE")							
Local oVermelho:="BR_VERMELHO"//LoadBitmap( GetResources(),"BR_VERMELHO")
Local oCinza:="BR_CINZA"//LoadBitmap( GetResources(),"BR_CINZA")
Local oAmarelo:="BR_AMARELO"//LoadBitmap( GetResources(),"BR_AMARELO")
Local oAzul:="BR_AZUL"//LoadBitmap( GetResources(),"BR_AZUL")							
							

Default cSQL := "SELECT DISTINCT "+CAMPOSLISTAS+" "+;
				"FROM "+RetSqlName("NTA")+" "+cNTA+" "+;
				"INNER JOIN "+RetSqlName("NSZ")+" "+cNSZ+"  ON "+;
				"NSZ_FILIAL = '"+xFilial("NSZ")+"' "+;
				"AND NSZ_COD = NTA_CAJURI "+;
				"AND "+cNSZ+".D_E_L_E_T_ = ' ' "+;
				"LEFT JOIN "+RetSqlName("NUQ")+" "+cNUQ+" ON "+;
				"NUQ_FILIAL = '"+xFilial("NSZ")+"' "+ ;
				"AND NUQ_CAJURI = NTA_CAJURI "+ ;
				"AND "+cNUQ+".D_E_L_E_T_ = ' ' "+ ;
				"WHERE NTA_FILIAL = '"+xFilial("NTA")+"' "+;
				"AND NTA_DTFLWP<>' ' "+;
				"AND "+cNTA+".D_E_L_E_T_ = ' ' "+;
				"AND 1=2 "				
				
//If oCmbConfig <> NIL				
//	If __CUSERID <> "000000"
//		cSQL += " AND NSZ_TIPOAS IN (" + JurTpAsJr(__CUSERID,,oCmbConfig:cValor) + ") "				
//	Endif	
//EndIf				

cSQL := ChangeQuery(cSQL)
dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQL ) , cLista, .T., .F.)

nQtd:=0
nPos:=Ascan(aHeadStr, { |aX| ALLTRIM(aX[2]) == "NTA_COD" })

dbSelectArea(cLista)
(cLista)->(dbGoTop())

While (cLista)->(!Eof())     
	If nPos>0                                                                   
		DbSelectArea("NTA")
		NTA->(DbSetOrder(1))
		NTA->(DbGoTop())
		If DbSeek(xFilial("NTA")+AVKEY((cLista)->(FieldGet(FieldPos(aHeadStr[nPos][2]))),"NTA_COD"))			
			aAdd(aCol,Array(LEN(aHeadStr)+1))
			nQtd++          
			nLinha++
			nCols:=0
			For nX := 1 To LEN(aHeadStr)
					If ( aHeadStr[nX][10] != "V" )
						If aHeadStr[nX][08]=="D"
							nCols++
							aCol[nLinha][nCols] := DTOC(STOD((cLista)->(FieldGet(FieldPos(aHeadStr[nX][2])))))			
						Else
							If ALLTRIM(aHeadStr[nX][02])=="NTA_CTIPO" 
								cCdTpo:=(cLista)->(FieldGet(FieldPos(aHeadStr[nX][2])))			
							ElseIf ALLTRIM(aHeadStr[nX][02])=="NTA_CRESUL" 
			                    cCdRes:=(cLista)->(FieldGet(FieldPos(aHeadStr[nX][2])))       
							Else   
								nCols++                 
								aCol[nLinha][nCols] := (cLista)->(FieldGet(FieldPos(aHeadStr[nX][2])))				
							Endif       
						Endif
					Else             
						nCols++
						If ALLTRIM(aHeadStr[nX][02])=="NTA_DTIPO" 
							//NQS_FILIAL+NQS_COD
							DbSelectArea("NQS")			
			                NQS->(DbSetOrder(1))
			                NQS->(DbGoTop())                     
			                If NQS->(DbSeek(xFilial("NQS")+AVKEY(cCdTpo,"NQS_COD")))
								aCol[nLinha][nCols]:=NQS->NQS_DESC                
							Else
								aCol[nLinha][nCols] := Space(10)
			                Endif	
			                cCdTpo:=""
						ElseIf ALLTRIM(aHeadStr[nX][02])=="NTA_DRESUL" 
							//NQN_FILIAL+NQN_COD
							DbSelectArea("NQN")	
			                NQN->(DbSetOrder(1))
			                NQN->(DbGoTop())
			                If NQN->(DbSeek(xFilial("NQN")+AVKEY(cCdRes,"NQN_COD")))
								aCol[nLinha][nCols]:=NQN->NQN_DESC                                
							Else
								aCol[nLinha][nCols] := Space(10)
							Endif
			                cCdRes:=""				
			            ElseIf Alltrim(aHeadStr[nX][02])=="cBMP" 
							DbSelectArea("NTA")
							NTA->(DbSetOrder(1))
							NTA->(DbGoTop())
							If DbSeek(xFilial("NTA")+AVKEY((cLista)->(FieldGet(FieldPos(aHeadStr[nPos][2]))),"NTA_COD"))
								If Posicione('NQN',1,xFilial('NQN')+NTA->NTA_CRESUL,'NQN_TIPO')=='2'   //==>GREEN - EFETUADO
									aCol[nLinha][nCols] :=oVerde
								ElseIf Posicione('NQN',1,xFilial('NQN')+NTA->NTA_CRESUL,'NQN_TIPO')=='1' .And. NTA->NTA_DTFLWP<DATE()// ==>RED - PENDENTE EM ATRASO
									aCol[nLinha][nCols] :=oVermelho
								ElseIf Posicione('NQN',1,xFilial('NQN')+NTA->NTA_CRESUL,'NQN_TIPO')=='3'//==>GRAY-CANCELADO
									aCol[nLinha][nCols] :=oCinza
								ElseIf Posicione('NQN',1,xFilial('NQN')+NTA->NTA_CRESUL,'NQN_TIPO') == '1' .AND. NTA->NTA_DTFLWP >= DATE() .AND. NTA->NTA_REAGEN == '2'//==>YELLOW-PENDENTE EM ANDAMENTO
									aCol[nLinha][nCols] :=oAmarelo
								ElseIf Posicione('NQN',1,xFilial('NQN')+NTA->NTA_CRESUL,'NQN_TIPO') == '1' .AND. NTA->NTA_DTFLWP >= DATE() .AND. NTA->NTA_REAGEN == '1'//==>BLUE-REAGENDADO
									aCol[nLinha][nCols] :=oAzul
								Endif
							Endif
						Else
							aCol[nLinha][nCols] := CriaVar(aHeadStr[nX][2],.T.)
						Endif
				Endif	
			Next nX
			aCol[nLinha][LEN(aHeadStr)+1] := .F.			
		Endif	
	Endif
	dbSelectArea(cLista)
	(cLista)->(dbSkip())
End

RestArea( aArea )
AtuCount(nQtd)
cSQLFeito := cSQL

Return aCol

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ AddAll()    ³ Autor ³Felipe Conti       ³ Data ³01/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ Juridico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Função utilizada para adicionar os campos na tela.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³@Param oWnd		  Objeto tela.                                        ³±±
±±³@Param aObj		  Array que contem todos os campo de filtro.          ³±±
±±³@Param aDadosCmps  Array que contem todos os dados dos campos de filtro³±±
±±³@Param nSelect	  Variavél que controla qual objeto esta em foco.     ³±±
±±³@Param aPosTela	  Matriz que controla a posição dos campos na tela.   ³±±
±±³@Param cDescConf	  Nome da configuração de Layout.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AddAll(oWnd,aObj,aDadosCmps,nSelect,aPosTela, cDescConf)
Local nI, nPos, aPOS, cNomeCampo

 If Len(aDadosCmps)>0
    For nI := 1 to LEN(aDadosCmps)
		NVG->(DBSetOrder(1))
		NVG->(dbGoTop())
		NVG->( DBSeek(XFILIAL('NVG') + PADR(cDescConf, LEN(NVG->NVG_DESC)) + aDadosCmps[nI][1]) )
		nPos := LEN(aObj)+1
		
		aPOS := PosTela(@aPosTela,nPos)
		aAdd(aObj, TJurPnlCampo():New(aPOS[1],aPOS[2],50,22,oWnd,aDadosCmps[nI][2],aDadosCmps[nI][1],;
																 {|| nSelect := nPos },;
																 {|| SetCpoMemory(aObj)},;
																 NVG->NVG_SUGEST,NVG->NVG_VISIVE,NVG->NVG_ENABLE) )
	Next
EndIf
Return NIL
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ DelAll()    ³ Autor ³Felipe Conti       ³ Data ³01/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ Juridico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Função utilizada para remover todos os campos da tela.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³@Param aObj			Array que contem todos os campo de filtro.        ³±±
±±³@Param aPosTela	Matriz que controla a posição dos campos na tela.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function DelAll(aObj, aPosTela)
Local nI

  For nI := 1 to LEN(aObj)
	  If !(aObj[nI] == NIL)
			DelPosTela(@aPosTela, nI)
			aObj[nI]:Destroy()
	  EndIf
	Next
	
Return NIL
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PosTela()    ³ Autor ³Felipe Conti       ³ Data ³01/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ Juridico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Função utilizada para determinar aonde serão colocados os  ³±±
±±³          ³ objetos de campos na tela.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³@Param	aPosTela	Matriz que controla a posição dos campos na tela. ³±±
±±³@Param	nSelect		Variavél com a posição do objeto no array aOBJ.   ³±±
±±³@Return	aRet			Array com as posições para o objeto(Top, Left)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function PosTela(aPosTela, nSelect)
Local nX,nY
Local lLivre := .F.
Local aRet := {,}

  For nX:=1 to LEN(aPosTela)
	  For nY := 1 to 6
      if aPosTela[nX][nY] == ''
        lLivre := .T.
        aRet[1] := (nX*25)-25
        aRet[2] := (nY*60)-59
	      aPosTela[nX][ny] := AllTrim(STR(nSelect))
	      Exit
      EndIf
    Next
    IF lLivre
      Exit
    EndIf
  Next
  
  IF !(lLivre)
    aAdd( aPosTela, {AllTrim(STR(nSelect)),'','','','',''} )
    aRet[1] := (LEN(aPosTela)*25)-25
    aRet[2] := 1
  EndIF
  
Return aRet
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ DelPosTela() ³ Autor ³Felipe Conti       ³ Data ³01/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ Juridico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Função utilizada para deletar o objeto de campo da tela.   ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³@Param aPosTela	Matriz que controla a posição dos campos na tela.     ³±±
±±³@Param nSelect	Variavél que indica qual objeto esta em foco para ser ³±±
±±³deletado.                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function DelPosTela(aPosTela, nSelect)
Local nX,nY

  For nX:=1 to LEN(aPosTela)
	  For nY := 1 to 6
      if aPosTela[nX][nY] == AllTrim(STR(nSelect))
	      aPosTela[nX][ny] := ''
	      EXIT
      EndIf 
    Next
  Next

Return NIL
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ GetCposNVH() ³ Autor ³Felipe Conti       ³ Data ³01/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ Juridico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Função utilizada para pegar todos os campos da tabela NVH  ³±±
±±³          ³ referente a configuração de layout.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³@Param	cDescConf	Nome da configuração de layout.                   ³±±
±±³@Return	aCampos		Array com os campos da configuração de layout     ³±±
±±³                     (Codigo e Descrição).                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GetCposNVH(cDescConf)
Local aCampos := {}

  If !(cDescConf == PADR('', LEN(cDescConf)))

		NVG->(DBSetOrder(2))
		NVG->(dbGoTop())
		IF NVG->( DBSeek(XFILIAL('NVG') + cDescConf) )
			NVH->(DBSetOrder(1))
			NVH->(dbGoTop())
			While !(NVG->(Eof())) .And. (AllTrim(NVG->NVG_DESC) == cDescConf)
				If SUBSTR(NVH->NVH_TABELA,1,3)$"NTA/NSZ/NUQ" 
					IF NVH->( DBSeek(XFILIAL('NVH') + NVG->NVG_CCAMPO) )
						aADD( aCampos, { NVH->NVH_COD, NVH->NVH_DESC } )
					EndIf                  
				Endif			
				NVG->(dbSkip())

			End
		
		EndIf
	EndIf

Return aCampos
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RefazTela()  ³ Autor ³Felipe Conti       ³ Data ³01/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ Juridico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Função utilizada para refazer o layout de tela.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³@Param oWnd		 Objeto tela.                                         ³±±
±±³@Param aObj		 Array que contem todos os campo de filtro.           ³±±
±±³@Param oCmbConfig Combo que contém as configurações de Layout.         ³±±
±±³@Param aPosTela	 Matriz que controla a posição dos campos na tela.    ³±±
±±³@Param nSelect	 Variavél que controla qual objeto esta em foco.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function RefazTela(oWnd, aObj, oCmbConfig, aPosTela, nSelect)
Local nItem, aDadosCmps

DelAll(@aObj, @aPosTela)

nItem := oCmbConfig:GetnAt()
if LEN(oCmbConfig:aItems) > 0 .And. nItem > 0

	MsgRun(STR0010,STR0011,{|| }) //"Carregando..." e "Follow-Ups"
    
	aDadosCmps := GetCposNVH(oCmbConfig:cValor)
	AddAll(oWnd, aObj, aDadosCmps, @nSelect, @aPosTela, oCmbConfig:cValor)

	SetFocusCpo(aObj)  


EndIF

Return NIL
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TransValor() ³ Autor ³Felipe Conti       ³ Data ³01/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ Juridico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Função utilizada para transformar o valor em string para   ³±±
±±³          ³ que seja                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³@Param	Valor	Valor.                                                ³±±
±±³@Param	cTipo	Tipo do do valor.                                     ³±±
±±³@Return	cRet	Valor da convertida para ser rodada na Query.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TransValor(Valor, cTipo)
Local cRet := ''

Do case
	Case cTipo == 'D'
	  cRet := CHR(39)+AllTrim(DToS(Valor))+CHR(39)
	Case cTipo == 'N'
	  cRet := AllTrim(STR(Valor))
	Case cTipo == 'C' .Or. cTipo == 'M'
		IIF(!Empty(Valor), cRet := CHR(39)+AllTrim(Valor)+CHR(39), cRet := CHR(39)+Valor+CHR(39) )
End Case

Return cRet
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MontaSQL()   ³ Autor ³Marcos Kato        ³ Data ³01/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ Juridico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Função utilizada para montar o SQL da pesquisa.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³@Param	aObj	Array com todos os campos de filtro da tela.          ³±±
±±³@Return	cSQL	SQL montado com os valores dos campos de filtro.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function MontaSQL(lFixo,aObj,oCmbConfig)
Local nI, cSQL   := ''
Local cNSZ  	 := AllTrim(RetSqlname('NSZ'))
Local cNTA 		 := AllTrim(RetSqlname('NTA'))
Local cNUQ 		 := AllTrim(RetSqlname('NUQ'))
Local aSQL		 := {}     
Local lInner     := .F.

cSQL := "SELECT DISTINCT "+CAMPOSLISTAS+" "
cSQL += "FROM "+cNTA+" "+cNTA+" "
cSQL += "INNER JOIN "+cNSZ+" "+cNSZ+" ON "
cSQL += "NSZ_FILIAL = '"+xFilial("NSZ")+"' "
cSQL += "AND NSZ_COD = NTA_CAJURI "
cSQL += "AND "+cNSZ+".D_E_L_E_T_ = ' ' " 
//If oCmbConfig <> NIL           
//	If __CUSERID <> "000000"
//		cSQL += "AND NSZ_TIPOAS IN (" + JurTpAsJr(__CUSERID,,oCmbConfig:cValor) + ") "
		//cSQL += "   AND NSZ_TIPOAS IN (" + JurSetTAS(oCmbConfig, .F.) + ")"     
//	Endif	
//EndIf

If lFixo	         
	If !Empty(cClient)
		cSQL+="AND NSZ_CCLIEN = '"+cClient+"' "
	Endif	
	If !Empty(cLoja)
		cSQL+="AND NSZ_LCLIEN = '"+cLoja+"' "	  
	Endif	
	If !Empty(cCaso) 
	   	cSQL+="AND NSZ_NUMCAS = '"+StrZero(Val(cCaso),6)+"' "	  	  
	Endif	
	If !Empty(cSituac) .And. cSituac<>"3"
	    cSQL+="AND NSZ_SITUAC = '"+cSituac+"' "
	Endif            
	If !Empty(cPart) 
	    cSQL+="AND (NSZ_CPART1 = '"+cPart+"' OR NSZ_CPART2='"+cPart+"' OR NSZ_CPART3='"+cPart+"' ) " 
	Endif            
	
	if !Empty(cResp)
  	cSQL += "AND NTA_COD IN (SELECT NTE.NTE_CFLWP "
    cSQL += "  	               FROM " + RetSqlName("NTE") + " NTE " 
  	cSQL += "                 WHERE NTE.NTE_FILIAL = '" + xFilial("NTE") + "' "
		cSQL += "				            AND NTE.D_E_L_E_T_ = ' ' "
		cSQL += "				            AND NTE.NTE_CPART IN ('" + StrTran(cResp, ";", "', '") + "')) "  	    
	Endif
	
	If !Empty(cComarc) .Or. !Empty(cForo) .Or. !Empty(cVara) .Or. !Empty(cProces) .Or. !Empty(cCodCorr)
		cSQL += "INNER JOIN "+RetSqlName("NUQ")+" "+cNUQ+" ON "
	Else
		cSQL += "LEFT JOIN "+RetSqlName("NUQ")+" "+cNUQ+" ON "	
	Endif	
	cSQL += "NUQ_FILIAL = '"+xFilial("NSZ")+"' "
	cSQL += "AND NUQ_CAJURI = NTA_CAJURI "
	cSQL += "AND NUQ_INSATU = '1' "	

	If !Empty(cComarc)
		cSQL += "AND NUQ_CCOMAR = '"+Alltrim(cComarc)+"' "
	Endif	
	If !Empty(cForo)
		cSQL += "AND NUQ_CLOC2N = '"+Alltrim(cForo)+"' "
	Endif					    
	If !Empty(cVara)
		cSQL += "AND NUQ_CLOC3N = '"+Alltrim(cVara)+"' "
	Endif					    
	If !Empty(cProces)    
		cSQL += " AND REPLACE( REPLACE( REPLACE( REPLACE( REPLACE( REPLACE( REPLACE( REPLACE( REPLACE( REPLACE( REPLACE( lower(NUQ_NUMPRO),' ', '0'),'ª', '0'),'º', '0'),')', '0'),'(', '0'),'\', '0'),'/', '0'),'_', '0'),'-', '0'),'.', '0'),'0', '0') Like '%' +" 
		cSQL +=	"     REPLACE( REPLACE( REPLACE( REPLACE( REPLACE( REPLACE( REPLACE( REPLACE( REPLACE( REPLACE( REPLACE( lower('"+Alltrim(cProces)+"'),' ', '0'),'ª', '0'),'º', '0'),')', '0'),'(', '0'),'\', '0'),'/', '0'),'_', '0'),'-', '0'),'.', '0'),'0', '0') + '%'"		
	Endif
	If !Empty(cCodCorr) .And. !Empty(cLojCorr)   
		cSQL += " AND NUQ_CCORRE = '"+Alltrim(cCodCorr)+"' " 
		cSQL += " AND NUQ_LCORRE = '"+Alltrim(cLojCorr)+"' " 		
	Endif	                                

	cSQL += "AND "+cNUQ+".D_E_L_E_T_ = ' ' "
	cSQL += "WHERE NTA_FILIAL = '"+xFilial("NTA")+"' "
	If !Empty(dDtIni) .And. !Empty(dDtFim)
		cSQL+="AND NTA_DTFLWP BETWEEN '"+DTos(dDtIni)+"'  AND '"+DTos(dDtFim)+"' "
	ElseIf	!Empty(dDtIni) .And. Empty(dDtFim)
		cSQL+="AND NTA_DTFLWP >= '"+DTos(dDtIni)+"' "
	ElseIf	Empty(dDtIni) .And. !Empty(dDtFim)
		cSQL+="AND NTA_DTFLWP <= '"+DTos(dDtFim)+"' "			
	Endif	
	If !Empty(dDtOriI) .And. !Empty(dDtOriF)
		cSQL+="AND NTA_DTORIG BETWEEN '"+DTos(dDtOriI)+"'  AND '"+DTos(dDtOriF)+"' "
	ElseIf	!Empty(dDtOriI) .And. Empty(dDtOriF)
		cSQL+="AND NTA_DTORIG >= '"+DTos(dDtOriI)+"' "
	ElseIf	Empty(dDtOriI) .And. !Empty(dDtOriF)
		cSQL+="AND NTA_DTORIG <= '"+DTos(dDtOriF)+"' "			
	Endif	
	If !Empty(cCajuri)
		cSQL+="AND NTA_CAJURI  = '"+cCajuri+"' "
	Endif	
	If !Empty(cTpNQS)
		cSQL+="AND NTA_CTIPO  = '"+cTpNQS+"' "
	Endif	
	If !Empty(cPrep)
		cSQL+="AND NTA_CPREPO = '"+cPrep+"' "
	Endif    
	If !Empty(cAdvog)
		cSQL+="AND NTA_CADVCR = '"+cAdvog+"' "
	Endif    
	If !Empty(cResult)
		cSQL+="AND NTA_CRESUL = '"+cResult+"' "	  
	Endif	
	If !Empty(cDescr)
	// upper não funciona com o campo memo como text 
	// é possível utilizar FREETEXT para realizar pesquisa case sensitive, não utilizar enquanto as outras
	// pesquisas não são case sensitive
	//  cSQL+="AND UPPER(COALESCE(CONVERT(VARCHAR(8000),CONVERT(BINARY(8000), NTA_DESC)),''))  LIKE UPPER('%"+Alltrim(cDescr)+"%') "	  	  
		cSQL+="AND NTA_DESC LIKE '%"+Alltrim(cDescr)+"%' "	  	  	
	Endif              	
	cSQL += "AND NTA_DTFLWP<>' ' "
	cSQL += "AND "+cNTA+".D_E_L_E_T_ = ' ' "
Else
	For nI := 1 to LEN(aObj)
		If !(aObj[nI] == NIL) .And. !(Empty(aObj[nI]:Valor))
	 		aAdd(aSQL, {aObj[nI]:ADADOSCPONVH[4],TrocaWhere(aObj[nI])})// Tabela  Where
	  		If aObj[nI]:ADADOSCPONVH[5]$'NUQ_CCOMAR/NUQ_CLOC2/NUQ_CLOC3/NUQ_NUMPRO/NSZ_CCLIEN/NUQ_CCORRE'
	  			lInner:=.T.
          	Endif
	  	EndIf
	Next                                        
	If lInner
		cSQL += "INNER JOIN "+cNUQ+" "+cNUQ+" ON "
	Else
		cSQL += "LEFT JOIN "+cNUQ+" "+cNUQ+" ON "
    Endif

	cSQL += "NUQ_FILIAL = '"+xFilial("NUQ")+"' "
	cSQL += "AND NUQ_CAJURI = NSZ_COD "
	cSQL += "AND "+cNUQ+".D_E_L_E_T_ = ' ' "
	cSQL += "WHERE NTA_FILIAL = '"+xFilial("NTA")+"' "
	cSQL += "AND NTA_DTFLWP<>' ' "
	cSQL += "AND "+cNTA+".D_E_L_E_T_ = ' ' "
	cSQL += "AND NUQ_INSATU = '1' "	
		

	
	If Len(aSql)>0
		cSQL += GetCondicao(aSQL, cNSZ)
	Endif                          
Endif      

Return cSQL


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ GetCondicao()³ Autor ³Felipe Conti       ³ Data ³01/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ Juridico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Função utilizada para pegar todas as condições referente a ³±±
±±³          ³ tabela a ser utilizada para a montagem do SQL da pesquisa. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³@Param	aSQL      Array com todas as condições dos campso a serem     ³±±
±±³                   utilizados no filtro.                               ³±±
±±³@Param	cNSZ      Nome da tabela NSZ.                                 ³±±
±±³@Return	cCondicao Todas as condições referente a tabela.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GetCondicao(aSQL, cNSZ)
Local nI, cCondicao := " "
Local nQtd, aAux := {}
Local nFound := 0     
Default aNTE :={}           

aNTE:={}
nQtd := LEN(aSQL)
For nI := 1 to nQtd
	If !Empty(aSQL[nI][2])
		IF nI == 1     
			If aSQL[nI][1]<>"NTE990"
				aAdd(aAux, {aSQL[nI][1], aSQL[nI][2]} )
			Else
				aAdd(aNTE,{Substr(aSql[nI][2],At("NTE_",aSql[nI][2]),Len(aSql[nI][2])-At("=",aSql[nI][2])),Substr(aSql[nI][2],At("'",aSql[nI][2])+1,Len(aSql[1][2])-At("'",aSql[nI][2])-1)})	
			Endif
		Else
			nFound := aScan(aAux, { |aX| ALLTRIM(aX[1]) == ALLTRIM(aSQL[nI][1]) })
			If nFound > 0
				aAux[nFound][2] += " " + aSQL[nI][2] + " "
			Else
				aAdd(aAux, {aSQL[nI][1], aSQL[nI][2]})
			EndIF
		EndiF
	Endif	
Next
nQtd := LEN(aAux)
For nI := 1 to nQtd
	IF aAux[nI][1] == cNSZ
		cCondicao += aAux[nI][2] +" "
	Else
		cCondicao += GetEXISTS(aAux[nI][1], aAux[nI][2])
	EndIf
Next
Return cCondicao

//-------------------------------------------------------------------
/*/{Protheus.doc} GetEXISTS(cTabela, cWhere)
Função utilizada para montar a condição de EXISTS.
Uso Geral.

@Param	cTabela	Nome da tabela.
@Param	cWhere	Condição referente a tabela.
@Return	cExists	Condição de EXISTS.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetEXISTS(cTabela, cWhere)
Local cExists := '', cCondicao := '', cCampo := '*'
Local aEXPDOM, aEXPCDOM
Local nI

If !Empty(cWhere)
	SX9->(dbsetorder(2))
	SX9->(dbGoTop())
	IF SX9->(DBSeek(SUBSTRING(cTabela,1,3)+'NSZ'))
		aEXPDOM  := STRToArray(SX9->X9_EXPDOM, '+')
		aEXPCDOM := STRToArray(SX9->X9_EXPCDOM, '+')
		IF LEN(aEXPDOM) == LEN(aEXPCDOM)
			For nI := 1 to LEN(aEXPDOM)
				cCondicao += " AND "+aEXPDOM[nI] +" = "+ aEXPCDOM[nI]+" "
				cCampo := aEXPCDOM[nI]
			NEXT
		EndIF
		cExists := " AND EXISTS( SELECT "+cCampo+" FROM "+cTabela+" WHERE 1=1 " + CRLF
		cExists += cCondicao + CRLF
		cExists += " AND "+cTabela+".D_E_L_E_T_ = ' ' " + CRLF
		cExists += " AND "+SUBSTRING(cTabela,1,3)+"_FILIAL = '"+xFilial(SUBSTRING(cTabela,1,3))+"') "+ CRLF
		cExists += cWhere 
	Else
		cExists += cWhere
	EndIf
EndIf
Return cExists
//-------------------------------------------------------------------
/*/{Protheus.doc} Pesquisar(aObj, oLstPesq)
Função utilizada para efetuar a pesquisa.
Uso Geral.

@Param	aObj			Array que contem todos os campo de filtro.
@Param	oLstPesq	Lista dos registros(Grid).

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function Pesquisar(lFixo,aObj, oLstPesq, cSQL) 
Default cSQL := MontaSQL(lFixo,aObj,oCmbConfig)

If ( !lFixo .And. oCmbConfig:GetnAt() > 0 .And. !Empty(oCmbConfig:cValor) ) .Or.	lFixo
	cSQL := MontaSQL(lFixo,aObj,oCmbConfig)
	
	MsgRun(STR0012,STR0001,{|| }) //"Pesquisando..." e "Follow-Ups"
	oLstPesq:ACOLS := ListaCol(cSQL,lFixo)
	oLstPesq:Refresh()
	
	If LEN(oLstPesq:ACOLS) == 0
		Alert(STR0013) //"Nenhum registro encontrado."
		oLstPesq:oBrowse:oMother:oBrowse:Disable()
	Else
		oLstPesq:oBrowse:oMother:oBrowse:Enable()
	EndIf

ElseIf !lFixo

	Alert(STR0082)
	
EndIf

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} ZeraLista(oLstPesq)
Função utilizada para zerar a lista(Grid).
Uso Geral.

@Param	oLstPesq	Lista dos registros(Grid).

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ZeraLista(oLstPesq,lTelaFixo,aObj)
	oLstPesq:ACOLS := ListaCol()
	oLstPesq:Refresh()
	// 	oLstPesq:oBrowse:oMother:oBrowse:Disable()  

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} LimpaPesq(aObj)
Função utilizada para limpar todos os campos de filtro e voltar o 
valor padrão se tiver.
Uso Geral.

@Param	aObj			Array que contem todos os campo de filtro.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function LimpaPesq(lTelaFixo,aObj)
Local nI

If lTelaFixo
	dDtIni  :=Ctod("//")
	dDtFim  :=Ctod("//")
	dDtOriI :=Ctod("//")
	dDtOriF :=Ctod("//")
	cTpNQS  :=Space(5)
	cResult :=Space(5)
	cDescr  :=Space(100)   
	cClient :=Space(6)
	cLoja   :=Space(2)
	cCaso   :=Space(6)
	cSituac :="3"
	cResp   :=Space(30)
	cPrep   :=Space(4)
	cAdvog  :=Space(6)
	cPart   :=Space(6)    
	cCajuri :=Space(10)
	cCodCorr:=Space(6)
	cLojCorr:=Space(2)	
	cComarc :=Space(4)
	cForo   :=Space(5)    
	cVara   :=Space(5)
	cProces :=Space(30)      
	cResp   :=Space(6)
		
	oDtIni:Refresh()
	oDtFim:Refresh()
	oTipo:Refresh()
	oResult:Refresh()
	oDescr:Refresh()
	oClient:Refresh()
	oLoja:Refresh()
	oCaso:Refresh()
	oSituac:Refresh()
	oDtOriI:Refresh()
	oDtOriF:Refresh()
	oPrep:Refresh()
	oAdvog:Refresh()
	oPart:Refresh()
	oResp:Refresh()
	oCajuri:Refresh()
	oCodCorr:Refresh()  
	oLojCorr:Refresh()  
	oComarc:Refresh()
	oForo:Refresh()
	oVara:Refresh()
	oProces:Refresh()
Else
  For nI := 1 to LEN(aObj)
    if !(aObj[nI] == NIL)// .And. !(aObj[nI]:Valor == aObj[nI]:VlrDefault)
        aObj[nI]:Valor := CriaVar( aObj[nI]:aDadosCpoNVH[5], .F. )
   		M->&(aObj[nI]:cNomeCampo) := aObj[nI]:Valor
    EndIF
  Next
Endif 
Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} AtuCount(nQtd)
Função utilizada para informar a quantidade de registros a pesquisa 
retornou.
Uso Geral.

@Param	nQtd	Quantidade de resistros.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AtuCount(nQtd)
  oDescCount:cCaption := ' '+STR0014+' '+Alltrim(Str(nQtd)) //"Quantidade de Registros:"
  oDescCount:Refresh()
Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} MostraSQL(aObj, oLstPesq)
Função utilizada para mostrar o SQL que será utilizado na pesquisa.
Uso Geral.

@Param	aObj 			Array com os Objetos de campos de filtro.
@Param	oLstPesq	Grid.

@author Felipe Bonvicini Conti
@since 19/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MostraSQL(lFixo,aObj, oLstPesq,Nselect)
Local oGet, oDlg := ''
Local oPnlSQL, oPnlBtn, oBtnPesq
Local cSQLFeito := MontaSQL(lFixo,aOBJ,oCmbConfig,nSelect)

Define MsDialog oDlg Title 'SQL' From 0, 0 To 320, 840 Pixel
oPnlSQL := tPanel():New(0,0,'',oDlg,,,,,,097,70)
oPnlBtn := tPanel():New(0,0,'',oDlg,,,,,,10,20)
oPnlSQL:Align := CONTROL_ALIGN_ALLCLIENT
oPnlBtn:Align := CONTROL_ALIGN_BOTTOM

@ 001, 001 Get oGet Var cSQLFeito Memo Size 097, 070 Pixel Of oPnlSQL
oGet:Align := CONTROL_ALIGN_ALLCLIENT

If JurIsAdmin(__CUSERID)
	oBtnPesq := tButton():New(005,160,STR0002,oPnlBtn, {|| Pesquisar(.F.,aObj, oLstPesq, cSQLFeito), oDlg:End()},30,10,,,,.T.) //"Pesquisar"
EndIf
Define SButton From 005, 200 Type 1 Enable Of oPnlBtn Action oDlg:End()

Activate MsDialog oDlg Center

Return NIL
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ JurProc()    ³ Autor ³Marcos Kato        ³ Data ³01/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ Juridico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³cDescricao³ Função genérica para criação do oModel com os campos       ³±±
±±³          ³ correspondentes                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³@param           cFollowups Código Follow Ups                          ³±±
±±³@param           nOper      Código da operação do Protheus             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function JurProc(cFollowUps,nOper,oCmbConfig)
Local lOK		:= .T.
Local nRet		:= 1
Local cRotina   := 'JURA106'      
Local lTelaFixo	:=Iif(GetMV("MV_JCFGFIX"),.T.,.F.)
Private cMsg    := STR0003              
Private cTipoAJ := IIF(nOper == 3 .And. oCmbConfig <> NIL , JurSetTAS(oCmbConfig, .T.), '') 

lPesquisa := .F.

if !Empty(nOper)
	Do case
		Case nOper == 3
		  cMsg := STR0004 //Incluir
		Case nOper == 4 
			cMsg := STR0005 //Alterar 
		Case nOper == 5 
			cMsg := STR0006 //Excluir		
	End Case


	IF nOper == 3 .And. (cTipoAJ == '00' .Or. cTipoAJ == '')
		IF cTipoAJ == '00'
		  Alert(STR0081) //"Configuração inválida ou perfil de pesquisa não está vinculado a nenhum tipo de assunto jurídico. Operação cancelada!"
		EndIf
	  
		If !lTelaFixo	 
		  lOK := .F.
		EndIf
	ElseIF nOper <> 3 
		If !cFollowUps == NIL .or.Empty(cFollowUps)
			DbSelectArea("NTA")
			NTA->(DBSetOrder(1))
			NTA->(DBGoTop())
			NTA->(dbSeek(xFilial('NTA') +AVKEY(cFollowUps,"NTA_COD")))
		EndIf
	EndIF

	If lOK
		MsgRun(STR0010,STR0001,{|| nRet:=FWExecView(cMsg,cRotina, nOper,,{|| IIF(nOper == 4, ,lOK := .T.), lOK })}) //"Carregando..." e "Follow-Ups"    	
    EndIf
    
Endif
lPesquisa := .T.
If nRet==0
	lOK:=.T.
Else
	lOk:=.F.
Endif
Return lOK
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ SetCpoMemory()³ Autor ³Felipe Conti      ³ Data ³01/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ Juridico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Função utilizada para setar todos as variáveis de memória  ³±±
±±³          ³ referente aos campos de filtro da tela.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³@Param	aObj	Array que contem todos os campo de filtro.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SetCpoMemory(aObj)
Local nI

For nI := 1 to LEN(aObj)
  If !(aObj[nI] == NIL)
		M->&(aObj[nI]:cNomeCampo) := aObj[nI]:Valor
  EndIf
Next

Return NIL
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ SetFocusCpo()³ Autor ³Felipe Conti       ³ Data ³01/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ Juridico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Função utilizada para setar o foco no primeiro campo da tela³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³@Param	aObj	Array com os objetos de campos da tela.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SetFocusCpo(aObj)
Local nI
	For nI:=1 to LEN(aObj)
 	 	If !aObj[nI] == NIL
		 	aObj[nI]:oCampo:SetFocus()
		 	Exit
		EndIf
	Next
Return Nil
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ClickHead() ³  Autor ³Felipe Conti       ³ Data ³01/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ Juridico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Função utilizada para ordenar o grid.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³@Param	oLstPesq	Objeto lista(Grid).                               ³±±
±±³@Param	nCol		Numero da coluna selecionada.                     ³±±
±±³@Param	nClicked	Numero da ultima coluna selecionada.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ClickHead(oLstPesq, nCol, nClicked)
Local nRet
If nCol>1
  	If nClicked == nCol
  		If nCol == 2 
			aSort(oLstPesq:aCols, , , {|x,y| CTOD(x[nCol]) > CTOD(y[nCol])})
			nRet := 0  		
		Else	
			aSort(oLstPesq:aCols, , , {|x,y| x[nCol] > y[nCol]})
			nRet := 0
		EndIf
  	Else
  		If nCol == 2 
			aSort(oLstPesq:aCols, , , {|x,y| CTOD(x[nCol]) < CTOD(y[nCol])})
			nRet := nCol
		Else	
			aSort(oLstPesq:aCols, , , {|x,y| x[nCol] < y[nCol]})
			nRet := nCol
		EndIf
	EndIf
	oLstPesq:Refresh()     
Else
	LegFollUp()	
Endif
Return nRet
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TrocaWhere()³  Autor ³Felipe Conti       ³ Data ³01/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ Juridico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Função utilizada para trocar os nomes reservado (entre ##) ³±±
±±³          ³ pelos dados.                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³@Param	cCodPai	Codigo do grupo pai.                                  ³±±
±±³@Return  String	Contem todos os codigos de grupos relacionado.	      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TrocaWhere(oObj)
Local cRet := "", cVariavel := ""
Local aPos := {}

cRet := StrTran(oObj:ADADOSCPONVH[6], '#'+STR0015+'#', TransValor(oObj:Valor, oObj:AINFOCAMPO[2])) // "DADO"
If At("#"+STR0018+"#", cRet) > 0
	cRet := StrTran(cRet, '#'+STR0018+'#', GetGrupos(oObj:Valor)) // "DADO_GRUPO"
EndIf                      
aPos := JurAtAll("#", cRet)
If LEN(aPos)%2 = 0
	While Len(aPos) > 0
		If SubString(cRet, aPos[1], 1) $ '#' .And. SubString(cRet, aPos[2], 1) $ '#'
			cVariavel := SubString(cRet, aPos[1]+1, aPos[2]-aPos[1]-1)
			If cVariavel == SubString(cVariavel, 1, At('_', cVariavel))+'FILIAL'
				cRet := StrTran(cRet, '#'+cVariavel+'#', TransValor(xFILIAL(cVariavel), 'C') )
			Else
				cRet := StrTran(cRet, '#'+cVariavel+'#', TransValor( M->&(cVariavel), ValType(M->&(cVariavel)) ))
			EndIf
		EndIf
		aPos := JurAtAll("#", cRet)
	End
Else
	Alert(STR0016+oObj:ADADOSCPONVH[5]+STR0017) // "Montagem da clausula do campo " e " esta incorreta!(Falta #)"
EndIF

Return cRet
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ GetGrupos()³  Autor ³Felipe Conti       ³ Data ³01/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ Juridico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Função utilizada para retornar os grupos relacionado ao    ³±±
±±³          ³ grupo informado.                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³@Param	cCodPai	Codigo do grupo pai.                                  ³±±
±±³@Return  String	Contem todos os codigos de grupos relacionado.	      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GetGrupos(cCodPai)
Local aCods := {}

ACY->(DBSetOrder(2))
ACY->(dbGoTop())

While !ACY->(EOF())
	aAdd(aCods, {ACY->ACY_GRPVEN, ACY->ACY_GRPSUP})
	ACY->(dbSkip())
End

ACY->(dbCloseArea())

aSort(aCods, , , {|x,y| x[2] < y[2]})

Return "("+GetRelaGrupos(aCods, cCodPai)+")"
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ GetRelaGrupos()³  Autor ³Felipe Conti    ³ Data ³01/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ Juridico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Função recursiva utilizada para buscar todos os grupos     ³±±
±±³          ³ relacionados ao grupo pai.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³@Param	aTDCods		Todos os grupos da tabela ACY.                    ³±±
±±³@Param	cCod		Codigo do grupo q será buscado o relacionamento.  ³±±
±±³@Return  cRet		Codigos dos grupos relacionados.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GetRelaGrupos(aTDCods, cCod)
Local cRet := "'"+cCod+"'"
Local nTd

For nTd := 1 to LEN(aTDCods)
	
	If aTDCods[nTd][2] == cCod
		cRet += ", "+GetRelaGrupos(aTDCods, aTDCods[nTd][1])
	EndIf
	
Next
Return cRet
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ RelCrys076()    ³  Autor ³Marcos Kato    ³ Data ³08/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ Juridico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Função que gera o relatorio crystal                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function RelCrys076(cTpRel,oLstPesq)
Local cCaminho:=Space(100),cNomArq:=Space(20)
Local nQtdAnd := 0
Local oCrystal,oGroup,oDiretorio,oCaminho,oQuebra,oLog,oProces,oAndam,oQuantidade,oQtdAnd, oArquivo, oNomArq
Local lCaminho  :=.F., lQuebra   :=.F., lLog      :=.F.,lProces   :=.F., lAndam      :=.F.
Local lAtvQuebra:=.F., lAtvLog   :=.F., lAtvProc  :=.F., lAtvAnd  :=.F.
Local lImpCrys	:=.F.
Default cTpRel	:="F"

If cTpRel=="F"
	lAtvQuebra:=.T.
	lAtvLog   :=.T.
	lAtvProc  :=.T. 
	lAtvAnd   :=.T.
ElseIf cTpRel=="P"
	lAtvQuebra:=.T.
ElseIf cTpRel=="E"
	lCaminho  :=.T. 
Endif	
	
	
DEFINE MSDIALOG oCrystal TITLE STR0011 FROM 000, 000  TO 150, 500  				                       PIXEL STYLE DS_MODALFRAME//"Follow Ups"
@ 005, 005 GROUP oGroup TO 070, 250 PROMPT "" 				       						  OF oCrystal  PIXEL
@ 010, 010 SAY oDiretorio PROMPT  STR0022			   						SIZE 060, 010 OF oGroup    PIXEL//"Informe o caminho"
@ 010, 070 MSGET oCaminho VAR cCaminho 	PICTURE "@!"	When lCaminho    	SIZE 100, 010 OF oGroup    PIXEL
@ 025, 010 SAY oArquivo PROMPT  STR0059			   							SIZE 060, 010 OF oGroup    PIXEL//"Nome do Arquivo"
@ 025, 070 MSGET oNomArq VAR cNomArq 	PICTURE "@!"	When lCaminho    	SIZE 060, 010 OF oGroup    PIXEL
If lCaminho
	oBtDir	:=	TButton():New( 010,180,"...",oGroup,{||cCaminho:=AllTrim(cGetFile("*.*",STR0023,0,,.T.,GETF_RETDIRECTORY+GETF_LOCALHARD+GETF_LOCALFLOPPY+GETF_NETWORKDRIVE))},10,10,,,,.T.)//"Selecione o Diretorio p/ gerar o Arquivo"
Endif
@ 040, 010 CHECKBOX oQuebra VAR lQuebra PROMPT STR0024  When lAtvQuebra 	SIZE 055, 010 OF oGroup    PIXEL//"Quebra   "
@ 040, 100 CHECKBOX oLog    VAR lLog    PROMPT STR0025  When lAtvLog    	SIZE 055, 010 OF oGroup    PIXEL//"Log      "
@ 050, 010 CHECKBOX oProces VAR lProces PROMPT STR0026  When lAtvProc   	SIZE 055, 010 OF oGroup    PIXEL//"Processo "
@ 050, 100 CHECKBOX oAndam  VAR lAndam  PROMPT STR0027  When lAtvAnd    	SIZE 055, 010 OF oGroup    PIXEL//"Andamento" 
@ 050, 140 MSGET oQtdAnd VAR nQtdAnd PICTURE "@E 999"	When lAtvAnd    	SIZE 010, 008 OF oGroup    PIXEL
@ 052, 160 SAY oQuantidade PROMPT  STR0053				   				SIZE 055, 008 OF oGroup    PIXEL//"Qtd.Andam."
Define SButton From 010, 210 Type 1 Enable OF oCrystal Action (lImpCrys:=.T.,oCrystal:End())
Define SButton From 025, 210 Type 2 Enable OF oCrystal Action oCrystal:End()
oCrystal:lEscClose:=.F.
ACTIVATE MSDIALOG oCrystal CENTERED

If lImpCrys     
	MsgRun(STR0054,STR0056, {||ProcNWG(oLstPesq)})//"Processando Follow-Ups"#"Aguarde...",
	If cTpRel=="E"                   
		MsgRun(STR0055,STR0056, {||PlnExcel(,,"NWG",cCaminho,cNomArq)})//"Gerando Arquivo Excel"#"Aguarde...",	     
	Else
		//  CALLCRYS(rpt , params, options), onde
		//     rpt = Nome do relatório, sem o caminho.
		//     params = Parâmetros do relatório, separados por vírgula ou ponto e vírgula. Caso seja setado este parâmetro, serão desconsiderados os parâmetros setados no SX1.
		//     options = Opções para não se mostrar a tela de configuração de impressão , no formato x;y;z;w ,onde:
		//     x = Impressão em Vídeo(1) ou Impressora(2)
		//     y = Atualiza Dados(0) ou não(1)
		//     z = Número de Cópias
		//     w =Título do Report    
	
		cOptions := "1;0;1;"+STR0011+" "
		cParams  := Iif(lQuebra,"S","N")+";"+Iif(lLog,"S","N")+";"+Iif(lProces,"S","N")+";"+Iif(lAndam,"S","N")+";"+Alltrim(Str(nQtdAnd))
		If cTpRel=="F"//Follow Up
			CallCrys("JU076A",cParams,cOptions)
		ElseIf cTpRel=="P"//Pauta de Compromisso	
			CallCrys("JU076B",cParams,cOptions)
		Endif
	Endif	                                            
Endif
Return
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ProcNWG       ³  Autor ³Marcos Kato     ³ Data ³10/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ Juridico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Função processa informacao que alimenta a tabela da lista  ³±±
±±³          ³de impressao follow-up                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±*/
                    
Static Function ProcNWG(oLstPesq)
Local nCont:=0, nPosNat := 0, nPosCaj := 0, nPosDt  := 0, nPosHr  := 0, nPosTp  := 0, nPosRes := 0
Local cNumcas:="", cClient:="", cLoja  :="", cDescr :="", cNReduz:="", cTitulo:="", cTPFoll:="", cStatus:=""
Local cRito  :="", cNomres:="", cNumPro:="", cUsrInc:="", cUsrAlt:=""    
Local dDtInc:=Ctod("//"),dDtAlt:=Ctod("//")

DbSelectArea("NWG")		
NWG->(DbGoTop())
Do While NWG->(!Eof())
	RecLock("NWG",.F.)
	NWG->(DbDelete())
	NWG->(MsUnlock())
	NWG->(DbSkip())
End             


If Valtype(oLstPesq)=="O" .And. Len(oLstPesq:aCols)>0
	nPosNta:=Ascan(oLstPesq:aHEADER,{|x| AllTrim(x[2])=="NTA_COD"})
	nPosCaj:=Ascan(oLstPesq:aHEADER,{|x| AllTrim(x[2])=="NTA_CAJURI"})  
	nPosDt :=Ascan(oLstPesq:aHEADER,{|x| AllTrim(x[2])=="NTA_DTFLWP"})	
	nPosHr :=Ascan(oLstPesq:aHEADER,{|x| AllTrim(x[2])=="NTA_HORA"})	
	nPosTp :=Ascan(oLstPesq:aHEADER,{|x| AllTrim(x[2])=="NTA_DTIPO"})		
	nPosRes:=Ascan(oLstPesq:aHEADER,{|x| AllTrim(x[2])=="NTA_DRESUL"})			
	For nCont:=1 To Len(oLstPesq:aCols)
	   	cClient :=""
	   	cLoja   :=""
	   	cNReduz	:=""
       	cNumCas :=""
       	cRito	:=""
        cTitulo :=""
    	
    	If !Empty(oLstPesq:aCols[nCont][nPosDt])
			DbSelectArea("NSZ")
			NSZ->(DbSetOrder(1))//NSZ_FILIAL+NSZ_COD
			NSZ->(DbGoTop())
			If NSZ->(DbSeek(xFilial("NSZ")+AvKey(oLstPesq:aCols[nCont][nPosCaj],"NTA_COD")))
			   	cClient :=NSZ->NSZ_CCLIEN
			   	cLoja   :=NSZ->NSZ_LCLIEN
				cNReduz	:=Posicione("SA1",1,xFilial("SA1")+NSZ->NSZ_CCLIEN+NSZ->NSZ_LCLIEN,"A1_NREDUZ")           	
	           	cNumCas :=NSZ->NSZ_NUMCAS                  
				DbSelectArea("NQO")
				NQO->(DbSetOrder(1))//NQO_FILIAL+NQO_COD
				NQO->(DbGoTop())
				If NQO->(DbSeek(xFilial("NQO")+AvKey(NSZ->NSZ_CRITO,"NQO_COD")))
					cRito:=Alltrim(NQO_DESC)
				Endif
				
				DbSelectArea("NVE")
				NVE->(DbSetOrder(2))//NVE_FILIAL+NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS
				NVE->(DbGoTop())
				If NVE->(DbSeek(xFilial("NVE")+AvKey(cClient,"NVE_CCLIEN")+AvKey(cLoja,"NVE_LCLIEN")+AvKey(cNumcas,"NVE_NUMCAS")))
	            	cTitulo:=Alltrim(NVE->NVE_TITULO)
				Endif
			Endif      
			cNumPro:=""
			DbSelectArea("NUQ")
			NUQ->(DbSetOrder(1))//NUQ_FILIAL+NUQ_CAJURI
			NUQ->(DbGoTop())
			If NSZ->(DbSeek(xFilial("NUQ")+AvKey(oLstPesq:aCols[nCont][nPosCaj],"NUQ_CAJURI")))
				Do While NUQ->(!Eof()) .And. Alltrim(NUQ->NUQ_CAJURI)==Alltrim(oLstPesq:aCols[nCont][nPosCaj])
					If NUQ->NUQ_INSATU=="1"
						cNumPro:=Alltrim(NUQ->NUQ_NUMPRO)
					Endif
					NUQ->(DbSkip())
				End	
			Endif	
			cDescr :="" 
			cNomRes:=""
			cTpFoll:=""
			cStatus:=""
			cUsrInc:=""
			cUsrAlt:=ctod("//")
			dDtInc :=""
			dDtAlt :=ctod("//")
			
			DbSelectArea("NTA")
			NTA->(DbSetOrder(1))//NTA_FILIAL+NTA_COD
			NTA->(DbGoTop())
			If NTA->(DbSeek(xFilial("NTA")+AvKey(oLstPesq:aCols[nCont][nPosNta],"NTA_COD")))
				cDescr :=NTA->NTA_DESC 
				cUsrInc:=NTA->NTA_USUINC
				cUsrAlt:=NTA->NTA_USUALT
				dDtInc :=NTA->NTA_DTINC
				dDtAlt :=NTA->NTA_DTALT
				Do While NTA->(!Eof()) .And. Alltrim(NTA->NTA_COD)==Alltrim(oLstPesq:aCols[nCont][nPosNta]) 
					DbSelectArea("NTE")
					NTE->(DbSetOrder(1))//NTE_FILIAL, NTE_CFOLWP
					NTE->(DbGoTop())
					If NTE->(DbSeek(xFilial("NTE")+AvKey(NTA->NTA_COD,"NTE_CFLWP")))
						Do While NTE->(!Eof()) .And. Alltrim(NTE->NTE_CFLWP)==Alltrim(NTA->NTA_COD)
							DbSelectArea("RD0")
							RD0->(DbSetOrder(1))//RD0_FILIAL, RD0_COD
							RD0->(DbGoTop())          
							If RD0->(DbSeek(xFilial("RD0")+AvKey(NTE->NTE_CPART,"RD0_COD")))
								If !(Alltrim(RD0->RD0_NOME)$cNomRes)
						   			cNomRes+=Alltrim(RD0->RD0_NOME)+","
						   		Endif
							Endif
							NTE->(DbSkip())
						End			
					Endif
					NTA->(DbSkip())				
				End			
	/*			DbSelectArea("NQS")
				NQS->(DbSetOrder(1))//NQS_FILIAL, NQS_COD
				NQS->(DbGoTop())
				If NQS->(DbSeek(xFilial("NQS")+AvKey(NTA->NTA_CTIPO,"NQS_COD")))
					cTpFoll:=Alltrim(NQS->NQS_DESC)
				Endif
	
				DbSelectArea("NQN")
				NQN->(DbSetOrder(1))//NQN_FILIAL, NQN_COD
				NQN->(DbGoTop())
				If NQN->(DbSeek(xFilial("NQN")+AvKey(NTA->NTA_CRESUL,"NQN_COD")))
					cStatus:=Alltrim(NQN->NQN_DESC)
				Endif*/
			Endif	
	
			DbSelectArea("NWG")		
	
			Begin Transaction
	        RecLock("NWG",.T.)
			NWG->NWG_CAJURI:=oLstPesq:aCols[nCont][nPosCaj]     
			NWG->NWG_CODFOL:=oLstPesq:aCols[nCont][nPosNta]
			NWG->NWG_DTFLWP:=ctod(oLstPesq:aCols[nCont][nPosDt])
			NWG->NWG_HORA  :=oLstPesq:aCols[nCont][nPosHr]
			NWG->NWG_NUMCAS:=cNumcas
			NWG->NWG_CCLIEN:=cClient
			NWG->NWG_LCLIEN:=cLoja  
			NWG->NWG_NREDUZ:=cNReduz
			NWG->NWG_DESC  :=cDescr
			NWG->NWG_TITULO:=cTitulo
			NWG->NWG_TPCOMP:=Alltrim(oLstPesq:aCols[nCont][nPosTp])//cTpFoll
			NWG->NWG_STATUS:=Alltrim(oLstPesq:aCols[nCont][nPosRes])//cStatus
			NWG->NWG_NUMPRO:=cNumPro
			NWG->NWG_DRITO :=cRito
			NWG->NWG_NOMRES:=cNomRes
			NWG->NWG_DTINC :=dDtInc
			NWG->NWG_USRINC:=cUsrInc
			NWG->NWG_DTALT :=dDtAlt
			NWG->NWG_USRALT:=cUsrAlt
			NWG->(MsUnlock())
			End Transaction
		Endif	
	Next
Endif
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PlnExcel       ³  Autor ³Marcos Kato     ³ Data ³10/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ Juridico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Função que gera Arquivo excel                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³@Param	aHeadCsv		Cabecalho contendo os campos                  ³±±
±±³@Param	aCpodCSV		Colunas contendo o conteudo dos campos.       ³±±
±±³@Param	cAlias		    Tabela da Montahgem do aHeader caso o aheader ³±±
±±³							nao seja indormado.							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/                       
Static Function PlnExcel(aHeadCsv,aCposCsv,cAlias,cCaminho,cNomArq)
Local cDirDocs  := ""
Local nCont		:= 0
Local nX        := 0
Local ny        := 0
Local cBuffer   := ""
Local oExcelApp := Nil
Local nHandle   := 0
Local cArquivo  := ""
Local aBuffer	:= {}
Local cPath   := ""
Default aHeadCSV:= {}
Default aCposCsv:= {}
Default cNomArq := ""

If Len(aHeadCSV)==0 .And. Len(aCposCSV)==0 .And. !Empty(cAlias)
	//Montando dados para a geracao do arquivo em excel(Somente se for para pegar os dados de uma so tabela)
	DbSelectArea( "SX3" )
	SX3->(DbSetOrder(1))
	SX3->(dbSeek (cAlias))
	Do While SX3->(!Eof()) .And. (X3_ARQUIVO == cAlias)
		If UPPER(Alltrim(SX3->X3_TITULO))<>"FILIAL"
			aAdd(aHeadCSV,{ALLTRIM(SX3->X3_TITULO),ALLTRIM(SX3->X3_CAMPO),SX3->X3_TIPO})       
		Endif	
		SX3->(DbSkip())
	EndDo

	DbSelectArea(cAlias)		
	(cAlias)->(DbGoTop())
	Do While (cAlias)->(!Eof())
		aBuffer:={}                                              
		For nCont:=1 To Len(aHeadCSV)		
	 		If aHeadCSV[nCont][3]=="D"		
		 		Aadd(aBuffer,Dtos((cAlias)->&(aHeadCSV[nCont][2])))
	 		Else
				Aadd(aBuffer,(cAlias)->&(aHeadCSV[nCont][2]))
			Endif
		Next
		aAdd(aCposCSV,aBuffer)
		(cAlias)->(DbSkip())
	End		
Endif             
//Cria pasta no server para downloads do FTP
If !ExistDir("\EXCEL\")
	Makedir("\EXCEL\")
EndIf                                       
cDirDocs:= "\EXCEL\"
cPath	:= GetSrvProfString("RootPath","")
If Empty(cNomArq)
	cArquivo:=cEmpAnt+cFilAnt+__cUserId+Dtos(dDataBase())+Substr(Time(),1,2)+Substr(Time(),4,2)+Substr(Time(),7,2)+".csv"	
Else
	cArquivo:=Alltrim(cNomArq)+".csv"
Endif
If !VerSenha(168)
   	Help(" ",1,"SEMPERM")
	Return
Endif            

If !ApOleClient("MsExcel") 
	MsgStop(STR0057)  //"Microsoft Excel nao instalado."
	Return
EndIf

nHandle := FCreate(cCaminho+cArquivo)
If nHandle == -1
	MsgStop(STR0058) //"A planilha não pode ser exportada."
	Return
EndIf

cBuffer:=""	
For nx := 1 To Len(aHeadCsv)
 	If nx < Len(aHeadCsv)		
		cBuffer += ToXlsFormat(aHeadCsv[nX][1]) + ";"
	Else
		cBuffer += ToXlsFormat(aHeadCsv[nX][1])
	EndIf		
Next
FWrite(nHandle, cBuffer)
FWrite(nHandle, CRLF)
For nx := 1 To Len(aCposCsv)
	cBuffer:=""
	For ny := 1 To Len(aCposCsv[nX])
		If nY < Len(aCposCsv[nX])
			cBuffer += ToXlsFormat(aCposCsv[nX][nY]) + ";"
		Else
			cBuffer += ToXlsFormat(aCposCsv[nX][nY])
		EndIf		
	Next	        
	FWrite(nHandle, cBuffer)
	FWrite(nHandle, CRLF)
Next
FClose(nHandle)
// copia o arquivo do servidor para o remote
CpyS2T(SubStr(cCaminho,AT(":\",cCaminho)+2,Len(cCaminho)-AT(":\",cCaminho))+Alltrim(cArquivo), cCaminho,.T.)
oExcelApp := MsExcel():New()
oExcelApp:WorkBooks:Open(cCaminho+cArquivo)
oExcelApp:SetVisible(.T.)
oExcelApp:Destroy()	
Return

Static Function LegFollUp()
Local aCor := {}  
Local cCadastro:=STR0061//"Status Follow Up"

aAdd(aCor,{STR0062,STR0067})//"BR_VERDE"#"Efetuado" 
aAdd(aCor,{STR0063,STR0068})//"BR_VERMELHO"#"Pendente - Em Atraso"
aAdd(aCor,{STR0064,STR0069})//"BR_CINZA"#"Cancelado"
aAdd(aCor,{STR0065,STR0070})//"BR_AMARELO"#"Pendente - Em Andamento"
aAdd(aCor,{STR0066,STR0071})//"BR_AZUL"#"Reagendado"

BrwLegenda(cCadastro,OemToAnsi(STR0072),aCor)//"Status"

Return              
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³SA1NUQ      ³ Autor ³ Marcos Kato         ³ Data ³01/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ Juridico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Consulta Cliente que possui Instancia                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function SA1NUQ()
Local oDlg, oLbx ,oPesq
Local oOk := LoadBitmap( GetResources(),"LBOK")
Local oNo := LoadBitmap( GetResources(),"LBNO")
Local cSa1Nuq:="",cPesq:=Space(8)
Local nCont  :=1
Local nMarcados := 0
Local aVetor :={}
Local aSa1Nuq:={} 
Local lConf:=.F.
Local lMark:=.F.

cSA1NUQ := "SELECT DISTINCT NSZ_CCLIEN,NSZ_LCLIEN, A1_NREDUZ "
cSA1NUQ += "FROM "+RetSqlName("NSZ")+" NSZ "
cSA1NUQ += "INNER JOIN "+RetSqlName("NTA")+" NTA ON "
cSA1NUQ += "NSZ_COD = NTA_CAJURI " 
cSA1NUQ += "AND NTA_DTFLWP<>'' "
cSA1NUQ += "AND NTA.D_E_L_E_T_='' "
cSA1NUQ += "AND NTA.D_E_L_E_T_ = '' "
If !Empty(dDtIni) .And. !Empty(dDtFim)
	cSA1NUQ += "AND NTA_DTFLWP BETWEEN '"+DTos(dDtIni)+"'  AND '"+DTos(dDtFim)+"' "
ElseIf	!Empty(dDtIni) .And. Empty(dDtFim)
	cSA1NUQ += "AND NTA_DTFLWP >= '"+DTos(dDtIni)+"' "
ElseIf	Empty(dDtIni) .And. !Empty(dDtFim)
	cSA1NUQ += "AND NTA_DTFLWP <= '"+DTos(dDtFim)+"' "			
Endif	
If !Empty(dDtOriI) .And. !Empty(dDtOriF)
	cSA1NUQ += "AND NTA_DTORIG BETWEEN '"+DTos(dDtOriI)+"'  AND '"+DTos(dDtOriF)+"' "
ElseIf	!Empty(dDtOriI) .And. Empty(dDtOriF)
	cSA1NUQ += "AND NTA_DTORIG >= '"+DTos(dDtOriI)+"' "
ElseIf	Empty(dDtOriI) .And. !Empty(dDtOriF)
	cSA1NUQ += "AND NTA_DTORIG <= '"+DTos(dDtOriF)+"' "			
Endif	             
If !Empty(cCajuri)
	cSA1NUQ += "AND NTA_CAJURI  = '"+cCajuri+"' "
Endif	
If !Empty(cTpNQS)
	cSA1NUQ += "AND NTA_CTIPO  = '"+cTpNQS+"' "
Endif	
If !Empty(cPrep)
	cSA1NUQ += "AND NTA_CPREPO = '"+cPrep+"' "
Endif    
If !Empty(cAdvog)
	cSA1NUQ += "AND NTA_CADVCR = '"+cAdvog+"' "
Endif    
If !Empty(cResult)
	cSA1NUQ += "AND NTA_CRESUL = '"+cResult+"' "	  
Endif	
If !Empty(cDescr)
	cSA1NUQ += "AND UPPER(COALESCE(CONVERT(VARCHAR(8000),CONVERT(BINARY(8000), NTA_DESC)),''))  LIKE UPPER('%"+Alltrim(cDescr)+"%') "	  	  
Endif              
cSA1NUQ += "INNER JOIN "+RetSqlName("SA1")+" SA1 ON "
cSA1NUQ += "NSZ_CCLIEN = A1_COD "
cSA1NUQ += "AND NSZ_LCLIEN = A1_LOJA "
cSA1NUQ += "AND SA1.D_E_L_E_T_ = '' " 
cSA1NUQ += "WHERE  NSZ.D_E_L_E_T_ = '' "
If !Empty(cCaso) 
	cSA1NUQ += "AND NSZ_NUMCAS = '"+StrZero(Val(cCaso),6)+"' "	  	  
Endif	
If !Empty(cSituac) .And. cSituac<>"3"
	cSA1NUQ += "AND NSZ_SITUAC = '"+cSituac+"' "
Endif            
If !Empty(cPart) 
	cSA1NUQ += "AND (NSZ_CPART1 = '"+cPart+"' OR NSZ_CPART2='"+cPart+"' OR NSZ_CPART3='"+cPart+"') "
Endif            


If Select("TRB")>0
	DbSelectArea("TRB")	
	TRB->(DbCloseArea())
Endif

cSA1NUQ := ChangeQuery(cSA1NUQ)
dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSA1NUQ ) ,"TRB", .T., .F.)
aSa1Nuq:={}

aAdd( aSa1Nuq, { lMark, "","",""})

DbSelectArea("TRB")
TRB->(dbGoTop())      
If TRB->(!Eof())
	aSa1Nuq:={}
	Do While TRB->(!Eof())
		aAdd( aSa1Nuq, { lMark, TRB->NSZ_CCLIEN,TRB->NSZ_LCLIEN,Substr(Alltrim(TRB->A1_NREDUZ),1,30),TRB->NSZ_CCLIEN+TRB->NSZ_LCLIEN})
		TRB->(DbSkip())
	End             
Endif

If Len( aSa1Nuq )> 0
	aVetor:={}
	aVetor:=aSa1Nuq
Endif

DEFINE MSDIALOG oDlg TITLE STR0073 FROM 0,0 TO 300,500 PIXEL STYLE DS_MODALFRAME//"Clientes "
@ 10,010 Say STR0074    											Size 050,010 	PIXEL OF oDlg//"Codigo+Loja"
@ 10,060 MsGet oPesq   		Var cPesq   Picture "@!"				Size 090,010 	PIXEL OF oDlg
@ 10,160 BUTTON oBtPesq PROMPT STR0075   					OF oDlg 				PIXEL ACTION (Iif(Ascan(aVetor,{|x|AllTrim(x[5])==Alltrim(cPesq)})>0,;
oLbx:nAt:=Ascan(aVetor,{|x| AllTrim(x[5])==Alltrim(cPesq)}),;
Iif(Empty(SubStr(cPesq,7,2)),oLbx:nAt:=Ascan(aVetor,{|x|AllTrim(x[2])==Alltrim(cPesq)}),oLbx:nAt:=1)),oLbx:Refresh())//"Pesquisar"
@ 30,010 LISTBOX oLbx VAR cVar FIELDS HEADER ;
" ", STR0076,STR0077,STR0078,;//"Codigo"#"Loja"#"Razao Social"
SIZE 230,095 OF oDlg PIXEL ON dblClick(aVetor[oLbx:nAt,1] := !aVetor[oLbx:nAt,1],VldMarc(@nMarcados,oLbx,aVetor))
oLbx:bChange := {||}
oLbx:SetArray( aVetor )
oLbx:bLine := {|| {Iif(aVetor[oLbx:nAt,1],oOk,oNo),;
aVetor[oLbx:nAt,2],;
aVetor[oLbx:nAt,3],;
aVetor[oLbx:nAt,4]}}


TButton():New(135,010,'<<' ,oDlg,{|| oLbx:GoTop()}   ,20,10,,,,.T.)
TButton():New(135,030,'<'  ,oDlg,{|| oLbx:GoUp()}    ,20,10,,,,.T.)
TButton():New(135,050,'>'  ,oDlg,{|| oLbx:GoDown()}  ,20,10,,,,.T.)
TButton():New(135,070,'>>' ,oDlg,{|| (oLbx:nAt:=Len(aVetor),oLbx:Refresh())},20,10,,,,.T.)


DEFINE SBUTTON FROM 135,213 TYPE 1 ACTION (lConf:=.T.,oDlg:End()) ENABLE OF oDlg
DEFINE SBUTTON FROM 135,180 TYPE 2 ACTION (oDlg:End()) 			  ENABLE OF oDlg

oDlg:lEscClose:=.F.
ACTIVATE MSDIALOG oDlg CENTER



If lConf
	For nCont:=1 To Len(aVetor)
		If aVetor[nCont][1]
			cClient:=aVetor[nCont][2]
			cLoja:=aVetor[nCont][3]
			Exit
		Endif
	Next
Endif
oClient:Refresh()
oLoja:Refresh()
Return cClient+cLoja

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VldMarc   ºAutor  ³marcos Kato         º Data ³10/02/2010   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Forca a selecao de apenas um  arquivo importado             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³JURIDICO                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VldMarc(nMarcados,oLbx,aVetor)
Local nAt := oLbx:nAt //Linha Atual
Local i:=1
// Verifica se o registro foi marcado
Do Case
	Case aVetor[oLbx:nAt,1] .And. nMarcados < 1
		nMarcados += 1
	Case aVetor[oLbx:nAt,1] .And. nMarcados >=1
		For i:=1 to Len(aVetor)
			aVetor[i,1]:=.F.
		Next i
		aVetor[nAt,1]:=.T.
	Case !aVetor[oLbx:nAt,1]
		nMarcados -= 1
EndCase
// Refresh do objeto
oLbx:Refresh()
Return
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Jura076NQC ³ Autor ³ Marcos Kato          ³ Data ³01/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ Juridico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Consultachamada no SXB para filtrar localizacao 2 nivel    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function JURA076NQC()
Local lRet := .F.
Default cComarc:=""
If !Empty(cComarc)
	lRet := ( NQC->NQC_CCOMAR == cComarc )
Endif	
Return lRet
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Jura076NQE  ³ Autor ³ Marcos Kato         ³ Data ³01/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ Juridico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Consulta chamada no SXB para filtrar localizacao 3 nivel   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function JURA076NQE()
Local lRet := .F.
Default cForo:=""
If !Empty(cForo)
	lRet := ( NQE->NQE_CLOC2N == cForo )
Endif	
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Jura076NQE  ³ Autor ³ Marcos Kato         ³ Data ³01/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ Juridico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Consulta chamada no SXB para filtrar numero de caso por    ³±±
±±³          ³ Cliente                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function JURA076NVE()
Local cRet     := "@#@#"
Default cClient:=""   
Default cLoja  :=""   
If !Empty(cClient) .And. !Empty(cLoja) 
	cRet := "@#NVE->NVE_CCLIEN == '"+cClient+"' .AND. NVE->NVE_LCLIEN == '"+cLoja+"'@#"
ElseIf !Empty(cClient) .And. Empty(cLoja)
	cRet := "@#NVE->NVE_CCLIEN == '"+cClient+"'@#"
Endif	
Return cRet                                                               

//-------------------------------------------------------------------
/*/{Protheus.doc} JA076Cas(cCliente, cLoja, cCaso)
Valida as informações de cliente loja e número do caso
Uso no cadastro de Envolvidos.
@author Clóvis Eduardo Teixeira     
@param cCliente - Código do Cliente
@param cLoja - Código da Loja
@param cCaso - Número do Caso
@return lRet
@since 07/05/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA076Cas(cCliente, cLoja, cNumCaso)
Local lRet := .T.

if SuperGetMV("MV_JCASO1",, "1") == "1" 
  if Empty(cCliente) .Or. Empty(cLoja)
    JurMsgErro(STR0079)
    lRet := .F. 
  Else  
    lRet := ExistCpo('NVE',cCliente + cLoja + cNumCaso,2)    
  Endif  
Else
  lRet := ExistCpo('NVE',cNumCaso,4) 
Endif   

Return lRet               

//-------------------------------------------------------------------
/*/{Protheus.doc} JA106SU5            
Monta a query de advogado a partir de parâmetro para filtro de
Uso no cadastro de Follow-up.

@param cAssJur	    Campo de código de Assunto Jurídico
@Return cQuery	 	Query montada
@author Clóvis Eduardo Teixeira
@since 29/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA076SU5(cCorresp, cLoja)
Local cQuery   := ""   

cQuery += "SELECT DISTINCT U5_CODCONT, U5_CONTAT, SU5.R_E_C_N_O_ SU5RECNO "
cQuery += " FROM "+RetSqlName("SU5")+" SU5,"+RetSqlName("SA2")+" SA2,"+RetSqlName("AC8")+" AC8"
cQuery += " WHERE U5_FILIAL = '"+xFilial("SU5")+"'"
cQuery += " AND A2_FILIAL = '"+xFilial("SA2")+"'"
cQuery += " AND AC8_FILIAL = '"+xFilial("AC8")+"'"
cQuery += " AND AC8_CODCON = U5_CODCONT"
cQuery += " AND AC8_ENTIDA = 'SA2'"
cQuery += " AND A2_COD     = SUBSTRING( AC8_CODENT, 1," + AllTrim( Str( TamSX3('A2_COD')[1] ) ) + ")"
cQuery += " AND A2_LOJA    = SUBSTRING( AC8_CODENT, 7," + AllTrim( Str( TamSX3('A2_LOJA')[1] ) ) + ")"
cQuery += " AND SU5.D_E_L_E_T_ = ' '"
cQuery += " AND SA2.D_E_L_E_T_ = ' '"
cQuery += " AND AC8.D_E_L_E_T_ = ' '" 

If !Empty(cCorresp) .And. !Empty(cLoja)  
  cQuery += " AND AC8.AC8_CODENT = '"+cCorresp+"'+'"+cLoja+"'" 
EndIf

Return cQuery                                                                                                                  

//-------------------------------------------------------------------
/*/{Protheus.doc} JA076F3SU5             
Customiza a consulta padrão de advogado credenciado para verificar o
escritório credenciado do assunto jurídico
Uso no cadastro de Follow-ups.

@param 	cClient - Cód. Cliente
@Return cLoja	- Cód. Loja
@Return lRet	- .T./.F. As informações são válidas ou não
@author Clóvis Eduardo Teixeira                                                                   

 
@since 22/07/09
@version 1.0
/*/
//--------------------------------------------------------------------
Function JA076F3SU5()
Local lRet     := .F.
Local cQuery   := ''   
Local aPesq    := {"U5_CODCONT","U5_CONTAT"}

cQuery   := JA076SU5(cCodCorr, cLojCorr)

cQuery   := ChangeQuery(cQuery, .F.)
uRetorno := ''

If JurF3Qry( cQuery, 'JURA106F3', 'SU5RECNO', @uRetorno, , aPesq )
  SU5->( dbGoto( uRetorno ) )
  lRet := .T.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA076F3NSZ            
Customiza a consulta padrão JURNSZ para filtrar os casos vinculados ao assunto e ao perfil selecionado
Uso na pesquisa de Follow-ups.
@Return cfilz  - filtro para tipo de assunto
@author Paulo Borges
@since 02/02/11
@version 1.0
/*/

Function JA076F3NSZ()
Local lRet := .T.



If __CUSERID <> "000000"
	If type("cfiltro") == "U"
		JS1QRYF3()
		lRet:=NSZ->NSZ_COD $ cFiltro
	Else
		lRet:=NSZ->NSZ_COD $ cFiltro
	Endif				
Endif	
Return lRet

Function JS1QRYF3()
Local nFlt:=0
Public cFiltro:=""

cQry:="SELECT DISTINCT NSZ_COD, NSZ_CCLIEN+NSZ_LCLIEN FROM " + RetSqlName( 'NSZ' ) + " NSZ" 
cQry+=" WHERE NSZ_FILIAL = '" +xFilial("NSZ")+"' AND NSZ.D_E_L_E_T_ = ' ' "
//cQry+=" AND NSZ_TIPOAS IN ("+ JurTpAsJr(__CUSERID)+")"
	
cQry := ChangeQuery(cQry)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"FILTRO",.T.,.F.)
	
dbSelectArea("FILTRO")  	   
DBGOTOP()
WHILE !EOF()
	If nflt > 0
		cFiltro+=","
		nflt++
	Endif	
	cFiltro+="'"+FILTRO->NSZ_COD+"'"
	dbSkip()
EndDo	
FILTRO->(DbCloseArea())
Return
	
	



	
