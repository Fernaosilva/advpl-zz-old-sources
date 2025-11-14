#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

#DEFINE CAMPOSCAB 'NSZ_NUMPRO|NSZ_DCLIEN|NSZ_PATIVO|NSZ_PPASSI|NSZ_PASTA|NSZ_DCOMAR|NSZ_DLOC2N|NSZ_DLOC3N|NSZ_DPART2|NSZ_DESCRI|NSZ_DAREAJ|NSZ_DTENTR|NSZ_SITUAC'
//-------------------------------------------------------------------
/*/{Protheus.doc} JS1A095
Tela de consulta MVC

@author Sandro Constancio Ferreira
@since 05/10/2009
@version P10
/*/
//-------------------------------------------------------------------
Function JS1A095()
//Local bOk :={||.T.}
FWExecView('Pesquisa',"JS1A095", 3,,{||.T.},{||BtConf()} )
Return NIL

Static Function BtConf()
Local lRet:= .F.

Alert("Para encerrar a rotina selecione a opção FECHAR")

Return lRet                

//-------------------------------------------------------------------
Static Function ModelDef()
// Cria a estrutura a ser usada no Modelo de Dados
Local oStruPar := FWFormModelStruct():New()
Local oStruNSZ := FWFormStruct( 1, "NSZ", { | cCampo | AllTrim( cCampo ) + '|' $ CAMPOSCAB } ) 
Local oModel


//[01] Titulo do campo
//[02] ToolTip do campo
//[03] Id do Field
//[04] Tipo do campo
//[05] Tamanho do campo
//[06] Decimal do campo
//[07] Code-block de validação do campo
//[08] Code-block de validação When do campo
//[09] Lista de valores permitido do campo
//[10] Indica se o campo tem preenchimento obrigatório
//[11] Code-block de inicializacao do campo
//[12] Indica se trata-se de um campo chave
//[13] Indica se o campo não pode receber valor em uma operação de update.
//[14] Indica se o campo é virtual

oStruPar:AddField("Cód. Cliente","Cód. Cliente","CCLI","C",TamSX3('NSZ_CCLIEN')[1],TamSX3('NSZ_CCLIEN')[1],,,,.F.)
oStruPar:AddField("Loja","Loja","LCLI","C",TamSX3('NSZ_LCLIEN')[1],TamSX3('NSZ_LCLIEN')[1],,,,.F.)
oStruPar:AddField("Razão Social","Razão Social","DCLI","C",TamSX3('NSZ_DCLIEN')[1],TamSX3('NSZ_DCLIEN')[1],,,,.T.)
oStruPar:AddField("Num. Processo","Num. Processo","NUMPRO","C",TamSX3('NSZ_NUMPRO')[1],TamSX3('NSZ_NUMPRO')[1],,,,.F.)
oStruPar:AddField("Num. Pasta","Num. Pasta","PASTA","C",TamSX3('NSZ_PASTA')[1],TamSX3('NSZ_PASTA')[1],,,,.F.)
oStruPar:AddField("Situação","Situação","SITUAC","C",TamSX3('NSZ_SITUAC')[1],TamSX3('NSZ_SITUAC')[1],,,,.F.,{||"3"})
oStruPar:AddField("Comarca","Comarca","CCOMAR","C",TamSX3('NUQ_CCOMAR')[1],TamSX3('NUQ_CCOMAR')[1],,,,.F.)
oStruPar:AddField("Desc. Comarca","Desc. Comarca","DCOMAR","C",TamSX3('NUQ_DCOMAR')[1],TamSX3('NUQ_DCOMAR')[1],,,,.F.,,,,.T.)
oStruPar:AddField("Foro/Vara","Foro/Tribunal","CLOC2N","C",TamSX3('NUQ_CLOC2N')[1],TamSX3('NUQ_CLOC2N')[1],,,,.F.)
oStruPar:AddField("Desc. Foro/Tribunal","Desc. Foro/Tribunal","DLOC2N","C",TamSX3('NUQ_DLOC2N')[1],TamSX3('NUQ_DLOC2N')[1],,,,.F.,,,,.T.)
oStruPar:AddField("Vara/Camara","Vara/Camara","CLOC3N","C",TamSX3('NUQ_CLOC3N')[1],TamSX3('NUQ_CLOC3N')[1],,,,.F.)
oStruPar:AddField("Desc. Vara/Camara","Desc. Vara/Camara","DLOC3N","C",TamSX3('NUQ_DLOC3N')[1],TamSX3('NUQ_DLOC3N')[1],,,,.F.,,,,.T.)
oStruPar:AddField("Parte Contraria","Parte Contraria","NOME","C",TamSX3('NT9_NOME')[1],TamSX3('NT9_NOME')[1],,,,.F.,,,,.F.)
oStruPar:AddField("Cód. Área jurídica","Cód. Área jurídica","CAREAJ","C",TamSX3('NSZ_CAREAJ')[1],TamSX3('NSZ_CAREAJ')[1],,,,.F.,,,,.F.)
oStruPar:AddField("Subárea jurídica","Subárea jurídica","CSUBAR","C",TamSX3('NSZ_CSUBAR')[1],TamSX3('NSZ_CSUBAR')[1],,,,.F.,,,,.F.)
oStruPar:AddField("UF"                  ,"UF"                   ,"CUF","C",TamSX3('A8_SIGLA')[1],TamSX3('A8_SIGLA')[1],,,,.F.,,,,.F.)


oStruPar:AddField( ;
"Pesquisar"                     , ;               // [01] Titulo do campo
"Pesquisar"                     , ;               // [02] ToolTip do campo
'BOTAO'                        , ;               // [03] Id do Field
'BT'                           , ;               // [04] Tipo do campo
1                              , ;               // [05] Tamanho do campo
0                              , ;               // [06] Decimal do campo
{ |oMdl| Carrega( oMdl ), .T. }  )               // [07] Code-block de validação do campo   



//oStruZA1:SetProperty ( 'ZA1_MUSICA', MODEL_FIELD_VALID, FWBuildFeature( 1, '.T.' ) )
//oStruZA1:SetProperty ( 'ZA1_MUSICA', MODEL_FIELD_INIT , NIL )

oModel := MPFormModel():New( 'MDTESTE' , , { | oMdl | NIL } )

oModel:AddFields( 'PARAMETROS', NIL, oStruPar )
oModel:AddGrid( 'NSZDETAIL', 'PARAMETROS', oStruNSZ )

//oModel:AddCalc( 'CALCULOS', 'PARAMETROS', 'ZA1DETAIL', 'ZA1_MUSICA', 'ZA1__TOT01', 'COUNT', { | oFW | TOTAIS( oFW, .T. ) }, , "TOTAL 01" )
//oModel:AddCalc( 'CALCULOS', 'PARAMETROS', 'ZA1DETAIL', 'ZA1_MUSICA', 'ZA1__TOT02', 'COUNT', { | oFW | TOTAIS( oFW, .F. ) }, , "TOTAL 02" )


//oModel:GetModel( 'NUQDETAIL' ):SetUniqueLine( { 'ZA2_AUTOR' } )

oModel:SetDescription( 'Processos' )
oModel:GetModel( 'PARAMETROS' ):SetDescription( 'PARAMETROS' )
oModel:GetModel( 'NSZDETAIL' ):SetDescription( 'Processos' )

oModel:SetPrimaryKey( {} )

//oStruNSZ:SetProperty( 'NSZ_DCLIEN' ,MODEL_FIELD_INIT ,{||''})
oStruNSZ:SetProperty( 'NSZ_DCOMAR' ,MODEL_FIELD_INIT ,{||''})
oStruNSZ:SetProperty( 'NSZ_DTENTR' ,MODEL_FIELD_INIT ,{||CTOD('')})

Return oModel


//-------------------------------------------------------------------
Static Function ViewDef()
// Cria a estrutura a ser usada na View
Local oStruPar := FWFormViewStruct():New()
Local oStruNSZ := FWFormStruct( 2, "NSZ", { | cCampo | AllTrim( cCampo ) + '|' $ CAMPOSCAB } ) 
Local oModel   := FWLoadModel( 'JS1A095' )
Local oView


oStruPar:AddField('CCLI'  ,'01','Cód. Cliente'       ,'Código do Cliente'         ,,'G',"@!",,'SA1CON')
oStruPar:AddField('LCLI'  ,'02','Loja'               ,'Loja do Cliente'           ,,'G',"@!",,        ,.F.,,,                            ,,,.T.)
oStruPar:AddField('DCLI'  ,'03','Razão Social'       ,'Razão Social do Cliente'   ,,'G',"@!",,        ,.F.,,,                            ,,,.T.)
oStruPar:AddField('NUMPRO','04','Num. Processo'      ,'Numero do Processo'        ,,'G',"@!",,        )
oStruPar:AddField('PASTA' ,'05','Num. Pasta'         ,'Numero da Pasta'           ,,'G',"@!",,        )
oStruPar:AddField('SITUAC','06','Situação'           ,'Situação do Processo'      ,,'C',"@!",,        ,.T.,,,{"1=Em andamento","2=Encerrado","3=Todos"},,,.F.)
oStruPar:AddField('CCOMAR','07','Comarca'            ,'Código da Comarca'         ,,'G',"@!",,'NQ6CON'   ,.T.,,,                            ,,,.F.)
oStruPar:AddField('DCOMAR','08','Desc. Comarca'      ,'Descrição da Comarca'      ,,'G',"@!",,        ,.F.,,,                            ,,,.T.)
oStruPar:AddField('CLOC2N','09','Cod. Foro/Tribunal' ,'Código do Foro/Tribunal'   ,,'G',"@!",,'NQCCON'   ,.T.,,,                            ,,,.F.)
oStruPar:AddField('DLOC2N','10','Desc. Foro/Tribunal','Descrição do Foro/Tribunal',,'G',"@!",,        ,.F.,,,                            ,,,.T.)
oStruPar:AddField('CLOC3N','11','Cod. Vara/Camara'   ,'Código da Vara/Camara'     ,,'G',"@!",,'NQECON'   ,.T.,,,                            ,,,.F.)
oStruPar:AddField('DLOC3N','12','Desc. Vara/Camara'  ,'Descrição da Vara/Camara'  ,,'G',"@!",,        ,.F.,,,                            ,,,.T.)
oStruPar:AddField('NOME'  ,'13','Parte Contraria'         ,'Nome do Envolvido'         ,,'G',"@!",,        ,.T.,,,                            ,,,.F.)
oStruPar:AddField('CAREAJ','14','Cód. Área jurídica' ,'Cód. Área jurídica'        ,,'G',"@!",,'NRB'    ,.T.,,,                             ,,,.F.)
oStruPar:AddField('CSUBAR','15','Subárea jurídica'   ,'Subárea jurídica'          ,,'G',"@!",,'NRL2'    ,.T.,,,                             ,,,.F.)
oStruPar:AddField('CUF'   ,'16','UF'                   ,'UF'                            ,,'G',"@!",,'SA8'    ,.T.,,,                             ,,,.F.)

oStruPar:AddField( ;
'BOTAO'          , ;             // [01] Campo
"17"             , ;             // [02] Ordem
"Pesquisar"       , ;             // [03] Titulo
"Pesquisar"       , ;             // [04] Descricao
NIL              , ;             // [05] Help
'BT'             )               // [06] Tipo do campo   COMBO, Get ou CHECK






oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( 'VIEW_PAR' , oStruPar, 'PARAMETROS'   )
oView:AddGrid(  'VIEW_NSZ' , oStruNSZ, 'NSZDETAIL'    )
oView:AddOtherObject("OTHER_PANEL", {|oPanel| COMP23BUT(oPanel)})


oView:CreateHorizontalBox( "BOX1",  35 )
oView:CreateHorizontalBox( "BOX2",  50 )
oView:CreateHorizontalBox( "BOX3",  15 )


oView:SetOwnerView( 'VIEW_PAR' , "BOX1" )
oView:SetOwnerView( 'VIEW_NSZ' , "BOX2" )
oView:SetOwnerView("OTHER_PANEL",'BOX3')      


oView:EnableTitleView('VIEW_PAR','Parametros de Pesquisa')
oView:EnableTitleView('VIEW_NSZ','Processos')

oStruNSZ:SetProperty( 'NSZ_NUMPRO' ,MVC_VIEW_ORDEM ,'01')
oStruNSZ:SetProperty( 'NSZ_PATIVO' ,MVC_VIEW_ORDEM ,'02')
oStruNSZ:SetProperty( 'NSZ_PPASSI' ,MVC_VIEW_ORDEM ,'03')
oStruNSZ:SetProperty( 'NSZ_DCOMAR' ,MVC_VIEW_ORDEM ,'04')
oStruNSZ:SetProperty( 'NSZ_DLOC2N' ,MVC_VIEW_ORDEM ,'05')
oStruNSZ:SetProperty( 'NSZ_DLOC3N' ,MVC_VIEW_ORDEM ,'06')
oStruNSZ:SetProperty( 'NSZ_DPART2' ,MVC_VIEW_ORDEM ,'07')
oStruNSZ:SetProperty( 'NSZ_DESCRI' ,MVC_VIEW_ORDEM ,'08')
oStruNSZ:SetProperty( 'NSZ_DAREAJ' ,MVC_VIEW_ORDEM ,'09')
oStruNSZ:SetProperty( 'NSZ_DTENTR' ,MVC_VIEW_ORDEM ,'10')
oStruNSZ:SetProperty( 'NSZ_DCLIEN' ,MVC_VIEW_ORDEM ,'11')              

oStruNSZ:SetProperty( 'NSZ_NUMPRO' ,MVC_VIEW_CANCHANGE ,.F.)
oStruNSZ:SetProperty( 'NSZ_PATIVO' ,MVC_VIEW_CANCHANGE ,.F.)
oStruNSZ:SetProperty( 'NSZ_PPASSI' ,MVC_VIEW_CANCHANGE ,.F.)
oStruNSZ:SetProperty( 'NSZ_DCOMAR' ,MVC_VIEW_CANCHANGE ,.F.)
oStruNSZ:SetProperty( 'NSZ_DLOC2N' ,MVC_VIEW_CANCHANGE ,.F.)
oStruNSZ:SetProperty( 'NSZ_DLOC3N' ,MVC_VIEW_CANCHANGE ,.F.)
oStruNSZ:SetProperty( 'NSZ_DPART2' ,MVC_VIEW_CANCHANGE ,.F.)
oStruNSZ:SetProperty( 'NSZ_DESCRI' ,MVC_VIEW_CANCHANGE ,.F.)
oStruNSZ:SetProperty( 'NSZ_DAREAJ' ,MVC_VIEW_CANCHANGE ,.F.)
oStruNSZ:SetProperty( 'NSZ_DTENTR' ,MVC_VIEW_CANCHANGE ,.F.)
oStruNSZ:SetProperty( 'NSZ_DCLIEN' ,MVC_VIEW_CANCHANGE ,.F.)              

Return oView


//-------------------------------------------------------------------
Static Function Carrega( oMdl )
Local aArea      := GetArea()
Local oModel     := FWModelActive()

cCliente := oModel:GetValue( 'PARAMETROS', 'CCLI' )           
cNumPro  := oModel:GetValue( 'PARAMETROS', 'NUMPRO' )           
cPasta   := oModel:GetValue( 'PARAMETROS', 'PASTA' )           
cSituac  := oModel:GetValue( 'PARAMETROS', 'SITUAC' )           
cComarc  := oModel:GetValue( 'PARAMETROS', 'CCOMAR' )           
cLoc2n   := oModel:GetValue( 'PARAMETROS', 'CLOC2N' )           
cLoc3n   := oModel:GetValue( 'PARAMETROS', 'CLOC3N' )           
cEnvol   := oModel:GetValue( 'PARAMETROS', 'NOME' )     
cAreaJ   := oModel:GetValue( 'PARAMETROS', 'CAREAJ' ) 
cSubar   := oModel:GetValue( 'PARAMETROS', 'CSUBAR' )    
cUF      := oModel:GetValue( 'PARAMETROS', 'CUF' )     

cQryCLT:= "SELECT DISTINCT NSZ_PASTA, NSZ_CCLIEN, NSZ_LCLIEN, NSZ_NUMPRO, NSZ_SITUAC, NSZ_CESCRI, NSZ_CAREAJ, NSZ_CSUBAR, NSZ_CPART2, NUQ_INSTAN, NUQ_CCOMAR,"
cQryCLT+= " NUQ_CLOC2N, NUQ_CLOC3N, NSZ_DTENTR, NSZ_COD"
cQryCLT+= " FROM "+RetSqlname('NSZ')+" NSZ, "+RetSqlname('NUQ')+" NUQ, "+RetSqlname('NT9')+" NT9," +RetSqlname('NQ6')+" NQ6"
cQryCLT+= " WHERE "
cQryCLT+= " NSZ_FILIAL         = NUQ_FILIAL"
cQryCLT+= " AND NSZ_COD        = NUQ_CAJURI"
cQryCLT+= " AND NSZ_FILIAL     = NT9_FILIAL"
cQryCLT+= " AND NSZ_COD        = NT9_CAJURI"
cQryCLT+= " AND NUQ_FILIAL     = NQ6_FILIAL"
cQryCLT+= " AND NUQ_CCOMAR     = NQ6_COD"
cQryCLT+= " AND NSZ_FILIAL     = '" +xFilial("NSZ")+"' " 
cQryCLT+= " AND NUQ_FILIAL     = '" +xFilial("NUQ")+"' "
cQryCLT+= " AND NT9_FILIAL     = '" +xFilial("NT9")+"' "
cQryCLT+= " AND NQ6_FILIAL     = '" +xFilial("NQ6")+"' "
cQryCLT+= " AND NSZ.D_E_L_E_T_ = ' ' "
cQryCLT+= " AND NUQ.D_E_L_E_T_ = ' ' "
cQryCLT+= " AND NT9.D_E_L_E_T_ = ' ' "     
cQryCLT+= " AND NQ6.D_E_L_E_T_ = ' ' "     
cQryCLT+= " AND NUQ_INSATU     = '1'"
If !Empty(cCliente)
	cQryCLT+=" AND NSZ_CCLIEN = '"+cCliente+"' "
Endif
If !Empty(cNumpro)	
	cQryCLT+=" AND (UPPER(NSZ_NUMPRO) LIKE '%"+AllTrim(cNumpro)+"%' OR convert(varchar(255),convert(varbinary(255),NSZ_OBSERV)) LIKE '%"+RTRIM(LTRIM(cNumPro))+"%' )"
Endif
If !Empty(cPasta)	
	cQryCLT+=" AND NSZ_PASTA = '"+cPasta+"' "
Endif
If cSituac <> "3"		
	cQryCLT+=" AND NSZ_SITUAC = '"+cSituac+"' "
Endif
If !Empty(cComarc)		
	cQryCLT+=" AND NUQ_CCOMAR = '"+cComarc+"' "
Endif
If !Empty(cLoc2n)		
	cQryCLT+=" AND NUQ_CLOC2N = '"+cLoc2n+"' "
Endif
If !Empty(cLoc3n)		
	cQryCLT+="	AND NUQ_CLOC3N = '"+cLoc3n+"' "
Endif
If !Empty(cEnvol)  
	cQryCLT+=" AND UPPER(NT9_NOME) LIKE '%"+RTRIM(cEnvol)+"%' "
Else
	cQryCLT+=" AND NT9_PRINCI = '1'	"
Endif
If !Empty(cAreaJ)  
	cQryCLT+="	AND NSZ_CAREAJ = '"+cAreaJ+"' "
Endif
If !Empty(cSubar)  
	cQryCLT+="	AND NSZ_CSUBAR = '"+cSubar+"' "
Endif
If !Empty(cUF)  
	cQryCLT+="	AND NQ6_UF = '"+cUF+"' "
Endif

cQryCLT+=" ORDER BY NSZ_COD"

cQryCLT := ChangeQuery(cQryCLT)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryCLT),"PRC",.T.,.F.)

dbSelectArea("PRC")  	   
DBGOTOP()

If  ("PRC")->( EOF() )
	Alert("Processo não encontrado!!!")
Else	
	Processa({||ProcData(oModel)})
Endif
("PRC")->( dbCloseArea() )

RestArea( aArea )

Return NIL

//**************************
Static Function COMP23BUT( oPanel )
Local lOk        := .F.
Local oModel1     := FWModelActive()

@ 10, 10 Button 'Visualizar' Size 36, 13 Message 'Visualiza o Processo' Pixel Action JS95ACAO(1,oModel1) of oPanel
@ 10, 80 Button 'Alterar' Size 36, 13 Message 'Altera o Processo' Pixel Action JS95ACAO(2,oModel1) of oPanel

Return NIL


//***************************
Static Function JS95ACAO(nOpc,oModel1)        
Local oModelNSZ  := oModel1:GetModel( 'NSZDETAIL' )
Local oMdlNSZ    := FWLoadModel('JURA095')

INCLUI           :=.F.

nLin             := oModelNSZ:nLine
cCod             := oModelNSZ:Acols[nLin][1]

DBSELECTAREA("NSZ")
DBSETORDER(1)
If DBSEEK(XFILIAL("NSZ")+cCod)

	If nOpc == 1
		FWExecView('Visualização','JURA095', 1, , { || .T. } )
	Else 
	    ALTERA :=.T.    
	
	    RegToMemory("NSZ")
	   
	    oMdlNSZ:SetOperation( 4 )
		//oMdlNSZ:Activate()                                    
	  	
	  	FWExecView("ALTERAR",'JURA095', MODEL_OPERATION_UPDATE, ,{ || .T. })// , , , , , , , oMdlNSZ)
		
	Endif                       
EndIf


Return


Static Function ProcData(oModel)
Local oModelNSZ  := oModel:GetModel( 'NSZDETAIL' )                
Local oView      := FWViewActive()
Local nLinhaNSZ  := 1
 
oModelNSZ:DeActivate()
oModelNSZ:Activate()

//**********************************************
//Traamento provisório devido ao problema do MVC.
aBkp  :={}                
aBkp1 :={}
AAdd(aBkp,oModelNSZ:Acols[1])
AAdd(aBkp1,oModelNSZ:ADATAMODEL[1])

oModelNSZ:Acols:={}   
oModelNSZ:aDataModel:={}       

AAdd(oModelNSZ:Acols,aBkp[1])
AAdd(oModelNSZ:ADATAMODEL,aBkp1[1])

ProcRegua(("PRC")->( Reccount() ))

//************************************************	
While !("PRC")->( EOF() )
	IncProc()
    If nLinhaNSZ > 1
		If oModelNSZ:AddLine() <> nLinhaNSZ
			Help( ,, 'HELP',, 'Nao incluiu linha NSZ' + CRLF + oModel:getErrorMessage()[6], 1, 0)   
			("PRC")->( dbSkip() )
			Loop			
		EndIf
	EndIf

	oModelNSZ:SetValue( 'NSZ_DCLIEN',POSICIONE("SA1",1,xFilial("SA1")+PRC->NSZ_CCLIEN,"A1_NOME"))
	oModelNSZ:SetValue( 'NSZ_NUMPRO',PRC->NSZ_NUMPRO)
	oModelNSZ:SetValue( 'NSZ_DESCRI',POSICIONE("NS7",1,xFilial("NS7")+PRC->NSZ_CESCRI,"NS7->NS7_NOME"))
	oModelNSZ:SetValue( 'NSZ_DAREAJ',POSICIONE("NRB",1,xFilial("NRB")+PRC->NSZ_CAREAJ,"NRB->NRB_DESC"))
	oModelNSZ:SetValue( 'NSZ_DPART2',POSICIONE("RD0",1,xFilial("RD0")+PRC->NSZ_CPART2,"RD0->RD0_NOME"))
	oModelNSZ:SetValue( 'NSZ_PATIVO',POSICIONE("NT9",3,XFILIAL("NT9")+PRC->NSZ_COD+"1"+"1","NT9_NOME"))
	oModelNSZ:SetValue( 'NSZ_PPASSI',POSICIONE("NT9",3,XFILIAL("NT9")+PRC->NSZ_COD+"2"+"1","NT9_NOME"))
	oModelNSZ:SetValue( 'NSZ_PASTA' ,PRC->NSZ_PASTA)
	cComar := POSICIONE("NUQ",2,XFILIAL("NUQ")+PRC->NSZ_COD+"1","NUQ_CCOMAR")
	cLoc2n := POSICIONE("NUQ",2,XFILIAL("NUQ")+PRC->NSZ_COD+"1","NUQ_CLOC2N")
	cLoc3n := POSICIONE("NUQ",2,XFILIAL("NUQ")+PRC->NSZ_COD+"1","NUQ_CLOC3N")
	oModelNSZ:SetValue( 'NSZ_DCOMAR',POSICIONE("NQ6",1,XFILIAL("NQ6")+CCOMAR,"NQ6_DESC"))
	oModelNSZ:SetValue( 'NSZ_DLOC2N',POSICIONE("NQC",5,XFILIAL("NQC")+CLOC2N+CCOMAR,"NQC_DESC"))
	oModelNSZ:SetValue( 'NSZ_DLOC3N',POSICIONE("NQE",4,XFILIAL("NQE")+CLOC3N+CLOC2N+CCOMAR,"NQE_DESC"))
	oModelNSZ:SetValue( 'NSZ_DTENTR',STOD(PRC->NSZ_DTENTR))
	oModelNSZ:LoadValue( 'NSZ_COD',PRC->NSZ_COD)

	nLinhaNSZ++

	("PRC")->( dbSkip() )
End
oModelNSZ:GoLine( 1 )   
oView:Refresh('VIEW_NSZ')	        
      
Return