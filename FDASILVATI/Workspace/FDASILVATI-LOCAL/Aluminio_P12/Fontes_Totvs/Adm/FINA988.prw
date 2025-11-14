#Include 'Protheus.ch'
#Include "ApWizard.ch"  

Static __lDefTop	:= IfDefTopCTB()

//-------------------------------------------------------------------
/*/{Protheus.doc} FINA988 
Wizard de exportação do REINF

@author Karen Honda
@since 28/07/2016
@version P11
/*/
//-------------------------------------------------------------------
Function FINA988()
Local oWizard 	:= Nil
Local aArea		:= GetArea()
Local oBold
Local aFils := {}
Local oFil 			:= Nil		//Objeto Filiais
Local lGestao   := FWSizeFilial() > 2	// Indica se usa Gestao Corporativa
Local oOk			:= Nil		//Botão OK				
Local oNo			:= Nil		//Botão No
Local aFiliais 	:= {}

//Perguntas do wizard 2
Private aPerWiz2 	:= {} 
Private aResWiz2	:= {}
//Perguntas do wizard 3
Private aPerWiz3 	:= {} 
Private aResWiz3	:= {}
//Perguntas do wizard 4
Private aPerWiz4 	:= {} 
Private aResWiz4	:= {}
//Perguntas do wizard 5
Private aPerWiz5 	:= {} 
Private aResWiz5	:= {}

//---------------------------------------------
//Verifica ambiente
//---------------------------------------------
If !__lDefTop
	Alert('Rotina disponível somemente para ambiente TOPCONNECT')
	Return
EndIf

If !AliasinDic("FKF")
	Alert('Ambiente sem a atualização do REINF. Necessário rodar o update "UPDREINF"!')
	Return
EndIf

If CCF->(FieldPos("CCF_UF")) == 0
	Alert('Ambiente sem a atualização do FISCAL. Necessário rodar o update "UPDSIGAFIS"!')
	Return
EndIf

//---------------------------------------------
//Carrega todas as filiais existentes
//---------------------------------------------
aHeader	:= ARRAY(4)
aHeader[1]	:= ""  		
aHeader[2]	:= IIF(lGestao,"Filial","Empresa/Unidade/Filial")
aHeader[3]	:= "Razão Social"
aHeader[4]	:= "CNPJ"
aFiliais	:= AdmGetFil(,,"SE1",,,.F.)
aEval(aFiliais, {|x| aAdd(aFils, {.F., x[1],x[2],x[3] } ) })

//---------------------------------------------
//Carrega imagens dos botoes
//---------------------------------------------
oOk 		:= LoadBitmap( GetResources(), "LBOK")
oNo			:= LoadBitmap( GetResources(), "LBNO")

//---------------------------------------------
//³ Montagem da Wizard                      
//---------------------------------------------
DEFINE FONT oBold NAME "Arial" SIZE 0, -13 BOLD

DEFINE WIZARD oWizard TITLE "EFD-REINF";
       HEADER "Exportação de Dados" ;
       MESSAGE "Parâmetros Iniciais..." 	 ;
       TEXT "Essa rotina tem o objetivo exportar os dados do financeiro para o ambiente TAF";
       NEXT {||.T.} ;
       FINISH {|| .F. } ;
       PANEL

//Wizard 1 - Seleção de Filiais
CREATE PANEL oWizard ;
		HEADER "Seleção de Filiais"; 
		MESSAGE "Selecione as filiais que deseja exportar os títulos"; 
		BACK {|| .T. } ;
		NEXT {|| ValidaFil(aFils) } ;
		PANEL
		
		oFil := TWBrowse():New( 0.5, 0.5 , 280, 100,Nil,aHeader, Nil, oWizard:GetPanel(2), Nil, Nil, Nil,Nil,;
					      {|| oFil:Refresh() })      

		oFil:SetArray( aFils )

		oFil:bHeaderClick := {|oFil,nCol| If( nCol==1, fMarkAll(@aFils),Nil), oFil:Refresh()}

		oFil:bLine := {|| {;
					If( aFils[oFil:nAt,1] , oOk , oNo ),;
						aFils[oFil:nAt,2],;
						aFils[oFil:nAt,3],;
						aFils[oFil:nAt,4];
					}}
		oFil:bLDblClick := {|| aFils[oFil:nAt][1] := !aFils[oFil:nAt][1],oFil:DrawSelect()} 


//Wizard 2 - Seleção de títulos a Receber 
CREATE PANEL oWizard ;
		HEADER "Seleção de títulos a Receber"; 
		MESSAGE "Defina os parâmetros para exportação dos títulos a Receber com retenção de INSS e FUNRURAL"; 
		BACK {|| .T. } ;
		NEXT {|| .T. } ;
		PANEL
		
		//Define os Paremtros
		ParamREINF( "02" )
			
		ParamBox(aPerWiz2,"Parâmetros...",@aResWiz2,,,,,,oWizard:GetPanel(3))

//Wizard 3 - Seleção de títulos a pagar e pagamentos efetuados 
CREATE PANEL oWizard ;
		HEADER "Seleção de títulos a Pagar e Pagamentos efetuados"; 
		MESSAGE "Defina os parâmetros para exportação dos títulos a Pagar e baixas com retenção de " + CHR(10) + CHR(13) + "INSS/IR/PIS/COFINS/CSLL"; 
		BACK {|| .T. } ;
		NEXT {|| .T. } ;
		PANEL
		
		//Define os Paremtros
		ParamREINF( "03" )
			
		ParamBox(aPerWiz3,"Parâmetros...",@aResWiz3,,,,,,oWizard:GetPanel(4))

//Wizard 4 - Seleção exportação 
CREATE PANEL oWizard ;
		HEADER "Seleção Tipo Exportação"; 
		MESSAGE "Defina a forma de exportação dos dados para o TAF"; 
		BACK {|| .T. } ;
		NEXT {|| ValidaArq() } ;
		PANEL
		
		//Define os Paremtros
		ParamREINF( "04" )
			
		ParamBox(aPerWiz4,"Parâmetros...",@aResWiz4,,,,,,oWizard:GetPanel(5))

//Wizard 5 - Seleção Layout 
CREATE PANEL oWizard ;
		HEADER "Seleção Layout de Exportação"; 
		MESSAGE "Marque os layouts a serem considerados no processamento. É importante que "+;
		Chr(10)+Chr(13) +"os cadastros relacionados ao título sejam enviados ao processar pela primeira vez.";  
		BACK {|| .T. } ;
		NEXT {|| ValidaLay() } ;
		PANEL
		
		//Define os Paremtros
		ParamREINF( "05" )
			
		ParamBox(aPerWiz5,"Parâmetros...",@aResWiz5,,,,,,oWizard:GetPanel(6))

//Wizard 6 - Tela de confirmação
CREATE PANEL oWizard  ;
	HEADER "Etapa de Configuração Finalizada!";
	MESSAGE ""	;
	BACK {|| .T.} ;
	FINISH {|| REINFProc( aFils,aResWiz2,aResWiz3,aResWiz4,aResWiz5)  };
	PANEL

	@ 050,010 SAY "Clique no botão finalizar para fechar o wizard e iniciarmos a exportação dos dados do REINF para o TAF." SIZE 270,020 FONT oBold PIXEL OF oWizard:GetPanel(7)

ACTIVATE WIZARD oWizard CENTERED

RestArea( aArea )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ParamREINF 
Define os arrays dos perguntes e respostas do wizard

@param cPasso Define qual array do wizard que irá preencher

@author Karen Honda
@since 28/07/2016
@version P11
/*/
//-------------------------------------------------------------------
Static Function ParamREINF( cPasso )
Local aDataEmi 	:= {"Emissão Digita. (EMIS1)", "Emissão Real (EMISSAO)"}
Local aDataPgto 	:= {"Data Vencto Real (VENCREA)", "Data Vencto (VENCTO)", "Data baixa (BAIXA)"}
Local aPessoa 	:= {"Pessoa Física","Pessoa Jurídica","Estrangeiro","Todas"}
Local aSaida		:= {"Arquivo TXT", "Banco-a-Banco"} 
Local nTamCli		:= TamSX3("A1_COD")[1]
Local nTamFor		:= TamSX3("A2_COD")[1]
Local nTamE1Pref	:= TamSX3("E1_PREFIXO")[1]
Local nTamE1Num	:= TamSX3("E1_NUM")[1] 
Local nTamE2Pref	:= TamSX3("E2_PREFIXO")[1]
Local nTamE2Num	:= TamSX3("E2_NUM")[1] 

If cPasso == '02'	
	//Cria Perguntas
	aAdd(aPerWiz2 ,{3,"Considera Data"	,1,aDataEmi			,90,"",.T.,.T.})		//1
	aAdd(aPerWiz2 ,{1,"Data de"			,CTOD("  /  /    ")	,""	,"",""	,,60,.F.})	//2
	aAdd(aPerWiz2 ,{1,"Data até"		,CTOD("  /  /    ")	,""	,"",""	,,60,.F.})	//3	
	aAdd(aPerWiz2 ,{3,"Tipo de Pessoa"	,3,aPessoa		,90,"",.T.,.T.})				//4
	aAdd(aPerWiz2 ,{1,"Cliente de"		,Space(nTamCli)    	,"@!"	,"","CLI"	,,60,.F.})	//5
	aAdd(aPerWiz2 ,{1,"Cliente até"		,Space(nTamCli)		,"@!"	,"","CLI"	,,60,.F.})	//6	 
	aAdd(aPerWiz2 ,{1,"Prefixo de"		,Space(nTamE1Pref)  	,"@!"	,"",""	,,60,.F.})	//7
	aAdd(aPerWiz2 ,{1,"Prefix até"		,Space(nTamE1Pref)	,"@!"	,"",""	,,60,.F.})	//8 
	aAdd(aPerWiz2 ,{1,"Número de"		,Space(nTamE1Num)   	,"@!"	,"",""	,,60,.F.})	//9 
	aAdd(aPerWiz2 ,{1,"Número até"		,Space(nTamE1Num)		,"@!"	,"",""	,,60,.F.})	//10	 
	
	//Seta a resposta padrão
	aResWiz2		:= Array(Len(aPerWiz2))
	aResWiz2[1]	:= 1
	aResWiz2[2]	:= FirstDay( FirstDay( dDataBase ) - 1 )
	aResWiz2[3]	:= LastDay( FirstDay( dDataBase ) - 1 )
	aResWiz2[4]	:= 4
	aResWiz2[5]	:= Space(nTamCli)
	aResWiz2[6]	:= Space(nTamCli)					
	aResWiz2[7]	:= Space(nTamE1Pref)
	aResWiz2[8]	:= Space(nTamE1Pref)			
	aResWiz2[9]	:= Space(nTamE1Num)
	aResWiz2[10]	:= Space(nTamE1Num)			

EndIf

If cPasso == '03'	
	//Cria Perguntas
	aAdd(aPerWiz3 ,{3,"Considera Data Emissão"	,1,aDataEmi	,90,"",.T.,.T.})	//1
	aAdd(aPerWiz3 ,{1,"Data de"			,CTOD("  /  /    ")	,""	,"",""	,,60,.F.})	//2	
	aAdd(aPerWiz3 ,{1,"Data até"		,CTOD("  /  /    ")	,""	,"",""	,,60,.F.})	//3
	aAdd(aPerWiz3 ,{3,"Considera Data Pagamento" 	,3,aDataPgto	,90,"",.T.,.T.})	//4
	aAdd(aPerWiz3 ,{1,"Pagamentos até"		,CTOD("  /  /    ")	,""	,"",""	,,60,.F.})	//5
	aAdd(aPerWiz3 ,{3,"Tipo de Pessoa"	,3,aPessoa		,90,"",.T.,.T.})	 			//6
	aAdd(aPerWiz3 ,{1,"Fornecedor de"	,Space(nTamFor)    	,"@!"	,"","SA2"	,,60,.F.})	//7
	aAdd(aPerWiz3 ,{1,"Fornecedor até"	,Space(nTamFor)		,"@!"	,"","SA2"	,,60,.F.})	//8 
	aAdd(aPerWiz3 ,{1,"Prefixo de"		,Space(nTamE2Pref)   ,"@!"	,"",""	,,60,.F.})	//9
	aAdd(aPerWiz3 ,{1,"Prefix até"		,Space(nTamE2Pref)	,"@!"	,"",""	,,60,.F.})	//10	 
	aAdd(aPerWiz3 ,{1,"Número de"		,Space(nTamE2Num)    ,"@!"	,"",""	,,60,.F.})	//11
	aAdd(aPerWiz3 ,{1,"Número até"		,Space(nTamE2Num) 	,"@!"	,"",""	,,60,.F.})	//12	 
	
	//Seta a resposta padrão
	aResWiz3	:= Array(Len(aPerWiz3))
	aResWiz3[1]	:= 1
	aResWiz3[2]	:= FirstDay( FirstDay( dDataBase ) - 1 )
	aResWiz3[3]	:= LastDay( FirstDay( dDataBase ) - 1 )
	aResWiz3[4]	:= 3
	aResWiz3[5]	:= dDataBase
	aResWiz3[6]	:= 4
	aResWiz3[7]	:= Space(nTamFor)
	aResWiz3[8]	:= Space(nTamFor)					
	aResWiz3[9]	:= Space(nTamE2Pref)
	aResWiz3[10]	:= Space(nTamE2Pref)			
	aResWiz3[11]	:= Space(nTamE2Num)
	aResWiz3[12]	:= Space(nTamE2Num)			
	
EndIf

If cPasso == '04'

	aAdd(aPerWiz4 ,{3,"Tipo de saída"		,2,aSaida		,90,"",.T.,.T.})
	aAdd(aPerWiz4 ,{1,"Diretório Arquivo Destino"	,"",""	,"",""	,,60,.F.})
	aAdd(aPerWiz4 ,{1,"Nome do arquivo destino"	,"",""	,"",""	,,20,.F.})	
		 
	//Seta a resposta padrão
	aResWiz4	:= Array(Len(aPerWiz4))
	aResWiz4[1]	:= 2
	aResWiz4[2]	:= Padr("\EXTFINTAF\",60)
	aResWiz4[3]	:= Padr("fintaf.txt",20)

EndIF

If cPasso == '05'
	aAdd(aPerWiz5 ,{5,"T001AB-PROCESSOS REFERENCIADOS"		,.T.,120,"",.T.,.F.})
	aAdd(aPerWiz5 ,{5,"T003-CADASTRO DE PARTICIPANTES"		,.T.,120,"",.T.,.F.})
	aAdd(aPerWiz5 ,{5,"T154-CADASTRO DE TITULOS A RECEBER"	,.T.,120,"",.T.,.F.})
	aAdd(aPerWiz5 ,{5,"T154-CADASTRO DE TITULOS A PAGAR"		,.T.,120,"",.T.,.F.})
	aAdd(aPerWiz5 ,{5,"T154AA-PAGAMENTOS DE TITULOS"			,.T.,120,"",.T.,.F.})
	aAdd(aPerWiz5 ,{5,"T154AB-TRIBUTOS DE PAGAMENTOS DE TITULOS",.T.,150,"",.T.,.F.})	
	aResWiz5 := Array(Len(aPerWiz5))
	aResWiz5[1] := .T.
	aResWiz5[2] := .T.
	aResWiz5[3] := .T.
	aResWiz5[4] := .T.
	aResWiz5[5] := .T.
	aResWiz5[6] := .T.
	
EndIf
Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} fMarkAll 
Marca/Desmarca todas filiais

@param aFils Array com as filiais para seleção

@author Karen Honda
@since 28/07/2016
@version P11
/*/
//-------------------------------------------------------------------

Static Function fMarkAll(aFils)

Local nI := 0

If Len(aFils) > 0
	For nI := 1 to Len(aFils)
		If aFils[nI][1]
			aFils[nI][1] := .F.
		Else
			aFils[nI][1] := .T.
		EndIf
	Next
EndIf

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} ValidaFil 
Valida na tela do Wizard se selecionou pelo menos uma filial

@param aFils Array com as filiais para seleção
@return Retorna .T. se selecionou pelo menos uma filial 

@author Karen Honda
@since 28/07/2016
@version P11
/*/
//-------------------------------------------------------------------

Static Function ValidaFil(aFils)
Local lRet := .F.
Local nI := 1
For nI := 1 to Len( aFils )
	IF aFils[nI][1]
		lRet := .T.
	Endif
Next
If !lRet
	Help(" ",1,"ADMFILIAL",,"Por favor selecionar pelo menos uma filial",1,0)	
EndIf 
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ValidaArq 
Valida se selecionou arquivo, se os campos estao preenchidos

@return Retorna .T. se estão preenchidos as informações de arquivo 

@author Karen Honda
@since 28/07/2016
@version P11
/*/
//-------------------------------------------------------------------
Static Function ValidaArq()
Local lRet := .T.


If aResWiz4[1] == 1
	If Empty(aResWiz4[2]) .or. Empty(aResWiz4[3])
		lRet := .F.
	EndIf
EndIf

If !lRet
	Help(" ",1,"NOMEVAZIO",,"Por favor preencha os dados de diretório e nome do arquivo!",1,0)	
EndIf 
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ValidaLay 
Valida a seleção de layout, nao permite selecionar layout filho sem selecionar o pai

@return Retorna .T. se seleção de layout esta ok 

@author Karen Honda
@since 28/07/2016
@version P11
/*/
//-------------------------------------------------------------------
Static Function ValidaLay()
Local lRet := .F.
aScan(aResWiz5, {|x| lRet := lRet .or. x  })

If !lRet
	Help(" ",1,"SEMLAYOUT",,"É necessário selecionar ao menos um layout!",1,0)	
EndIf 

If lRet 
	If (aResWiz5[3] .or. aResWiz5[4] .or. aResWiz5[5] .or. aResWiz5[6]) .and. (!aResWiz5[1] .or. !aResWiz5[2])
		If !MsgYesNo("É importante que os cadastros de Participantes e Processos Referenciados sejam migrados junto ao título. Deseja continuar?","Atenção")
			lRet := .F.
		EndIf
	ElseIf ( aResWiz5[5] .or. aResWiz5[6]) .and. !aResWiz5[4]
		MsgStop("É importante que o cadastro de título a pagar seja migrado junto às movimentações e tributos.","Atenção")
		lRet := .F.
	ElseIf aResWiz5[6] .and. !aResWiz5[5]
		MsgStop("É importante que as movimentações de pagamentos sejam migradas junto com os tributos.","Atenção")
		lRet := .F.
	EndIf	
EndIf
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} REINFProc 
Realiza o processamento da migração para o TAF

@param aFils Array das filiais selecionadas
@param aResWiz2 Array das resposta do wizard 2
@param aResWiz3 Array das resposta do wizard 3
@param aResWiz4 Array das resposta do wizard 4
@param aResWiz5 Array das resposta do wizard 5

@return Retorna .T. para indicar fim de processamento

@author Karen Honda
@since 28/07/2016
@version P11
/*/
//-------------------------------------------------------------------
Static Function REINFProc( aFils,aResWiz2,aResWiz3,aResWiz4,aResWiz5)
Local oProcess
Local lRet

oProcess:= MsNewProcess():New( {|lEnd| FINA989(aFils,aResWiz2,aResWiz3,aResWiz4,aResWiz5,oProcess, @lEnd), lRet := lEnd} )
oProcess:Activate()
If lRet 
	Alert("Fim da atualização!")
Else	
	Alert("Erro na atualização!")
EndIf
Return .T.
