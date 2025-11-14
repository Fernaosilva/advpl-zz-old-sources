#Include 'Totvs.ch'
#INCLUDE "UPDMDTCH2.ch"

#Define UPDVERSAO 1
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDTC4
Cria os campos para definição do Laudo Ergonômico 

@return Nil

@sample U_UPDMDTC4()

@author Jackson Machado
@since 29/09/2014
@version 1.0
/*/ 
//---------------------------------------------------------------------
User Function UPDMDTC4()
	
	Local cModulo := "MDT" 
	Local bPrepar := { | | fInicio() }
	Local nVersao := UPDVERSAO
	Local bFinish := { | | fFinish() } 
	Local bVerEmp := { | | fVerEmp() }
	
	NGCriaUpd( cModulo , bPrepar , nVersao , bFinish , bVerEmp )
	
Return
//---------------------------------------------------------------------
/*/{Protheus.doc} fInicio
Funcao que carrega variaveis para alteracao do dicionario.

@return Nil

@sample fInicio()

@author Jackson Machado
@since 29/09/2015
/*/
//---------------------------------------------------------------------
Static Function fInicio()
	
	aSX2 := {}
	aSX3 := {}
	aSIX := {}
	aSX7 := {}
	aSX9 := {}
	aHelp := {}
	
	//Tabelas utilizadas
	aAdd( aSX2 , { "TMA" } )
	aAdd( aSX2 , { "TN0" } )
	aAdd( aSX2 , { "TN5" } )
	
	//TMA - Agentes
	aAdd( aSX3 , {	"TMA" , Nil , "TMA_PATSYP" , "C" , 6 , 0 ,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0250 , STR0250 , STR0250 , ; //Tit. Port.,Tit.Esp.,Tit.Ing.//"Patogêneses"
						STR0250 , STR0250 , STR0250 , ; //Tit. Port.,Tit.Esp.,Tit.Ing.
						"@!" , ;//Picture
						"" , ;//Valid
						X3_NAOUSADO_USADO , ;//Usado
						"" , ;//Relacao
						"" , 1 , X3_NAOUSADO_RESERV , "" , "" , ;//F3,Nivel,Reserv,Check,Trigger
						"S" , "N" , "A" , "R" , "" , ;//Propri,Browse,Visual,Context,Obrigat
						"" , ;	//VldUser
						"" , "" , "" , ;//Box Port.,Box Esp.,Box Ing.
						"" , "" , "" , "" , "" , ;//PictVar,When,Ini BRW,GRP SXG,Folder
						"N" , "" , "" , "" , "" , "" } )//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
   	aAdd( aSX3 , {	"TMA" , Nil , "TMA_MPATOG" , "M" , 10 , 0 ,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0250 , STR0250 , STR0250 , ; //Tit. Port.,Tit.Esp.,Tit.Ing.
						STR0250 , STR0250 , STR0250 , ; //Tit. Port.,Tit.Esp.,Tit.Ing.
						"" , ;//Picture
						"" , ;//Valid
						X3_EMUSO_USADO , ;//Usado
						"IF( INCLUI , '' , MSMM( TMA_PATSYP , 80 ) ) " , ;//Relacao
						"" , 1 , X3_USADO_RESERV , "" , "" , ;//F3,Nivel,Reserv,Check,Trigger
						"S" , "N" , "A" , "V" , "" , ;//Propri,Browse,Visual,Context,Obrigat
						"" , ;	//VldUser
						"" , "" , "" , ;//Box Port.,Box Esp.,Box Ing.
						"" , "M->TMA_GRISCO == '4'" , "" , "" , "" , ;//PictVar,When,Ini BRW,GRP SXG,Folder
						"N" , "" , "" , "" , "" , "" } )//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
						
	aAdd( aSX3 , {	"TMA" , Nil , "TMA_SINSYP" , "C" , 6 , 0 ,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0251 , STR0251 , STR0251 , ; //Tit. Port.,Tit.Esp.,Tit.Ing.//"Sintomat."
						STR0252 , STR0252 , STR0252 , ; //Tit. Port.,Tit.Esp.,Tit.Ing.//"Sintomatologia"
						"@!" , ;//Picture
						"" , ;//Valid
						X3_NAOUSADO_USADO , ;//Usado
						"" , ;//Relacao
						"" , 1 , X3_NAOUSADO_RESERV , "" , "" , ;//F3,Nivel,Reserv,Check,Trigger
						"S" , "N" , "A" , "R" , "" , ;//Propri,Browse,Visual,Context,Obrigat
						"" , ;	//VldUser
						"" , "" , "" , ;//Box Port.,Box Esp.,Box Ing.
						"" , "" , "" , "" , "" , ;//PictVar,When,Ini BRW,GRP SXG,Folder
						"N" , "" , "" , "" , "" , "" } )//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
   	aAdd( aSX3 , {	"TMA" , Nil , "TMA_MSINTO" , "M" , 10 , 0 ,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0251 , STR0251 , STR0251 , ; //Tit. Port.,Tit.Esp.,Tit.Ing.
						STR0252 , STR0252 , STR0252 , ; //Tit. Port.,Tit.Esp.,Tit.Ing.
						"" , ;//Picture
						"" , ;//Valid
						X3_EMUSO_USADO , ;//Usado
						"IF( INCLUI , '' , MSMM( TMA_SINSYP , 80 ) ) " , ;//Relacao
						"" , 1 , X3_USADO_RESERV , "" , "" , ;//F3,Nivel,Reserv,Check,Trigger
						"S" , "N" , "A" , "V" , "" , ;//Propri,Browse,Visual,Context,Obrigat
						"" , ;	//VldUser
						"" , "" , "" , ;//Box Port.,Box Esp.,Box Ing.
						"" , "M->TMA_GRISCO == '4'" , "" , "" , "" , ;//PictVar,When,Ini BRW,GRP SXG,Folder
						"N" , "" , "" , "" , "" , "" } )//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	//TN0 - Risco					
	aAdd( aSX3 , {	"TN0" , Nil , "TN0_SITSYP" , "C" , 6 , 0 ,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0253 , STR0253 , STR0253 , ; //Tit. Port.,Tit.Esp.,Tit.Ing.//"Sit. Encont."
						STR0254 , STR0254 , STR0254 , ; //Tit. Port.,Tit.Esp.,Tit.Ing.//"Sit. Ergonomica Encontrada"
						"@!" , ;//Picture
						"" , ;//Valid
						X3_NAOUSADO_USADO , ;//Usado
						"" , ;//Relacao
						"" , 1 , X3_NAOUSADO_RESERV , "" , "" , ;//F3,Nivel,Reserv,Check,Trigger
						"S" , "N" , "A" , "R" , "" , ;//Propri,Browse,Visual,Context,Obrigat
						"" , ;	//VldUser
						"" , "" , "" , ;//Box Port.,Box Esp.,Box Ing.
						"" , "NGSEEK('TMA',M->TN0_AGENTE,1,'TMA_GRISCO') == '4'" , "" , "" , "" , ;//PictVar,When,Ini BRW,GRP SXG,Folder
						"N" , "" , "" , "" , "" , "" } )//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
   	aAdd( aSX3 , {	"TN0" , Nil , "TN0_MSITUA" , "M" , 10 , 0 ,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0253 , STR0253 , STR0253 , ; //Tit. Port.,Tit.Esp.,Tit.Ing.
						STR0254 , STR0254 , STR0254 , ; //Tit. Port.,Tit.Esp.,Tit.Ing.
						"" , ;//Picture
						"" , ;//Valid
						X3_EMUSO_USADO , ;//Usado
						"IF( INCLUI , '' , MSMM( TN0_SITSYP , 80 ) ) " , ;//Relacao
						"" , 1 , X3_USADO_RESERV , "" , "" , ;//F3,Nivel,Reserv,Check,Trigger
						"S" , "N" , "A" , "V" , "" , ;//Propri,Browse,Visual,Context,Obrigat
						"" , ;	//VldUser
						"" , "" , "" , ;//Box Port.,Box Esp.,Box Ing.
						"" , "NGSEEK('TMA',M->TN0_AGENTE,1,'TMA_GRISCO') == '4'" , "" , "" , "" , ;//PictVar,When,Ini BRW,GRP SXG,Folder
						"N" , "" , "" , "" , "" , "" } )//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	aAdd( aSX3 , {	"TN0" , Nil , "TN0_SI2SYP" , "C" , 6 , 0 ,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0255 , STR0255 , STR0255 , ; //Tit. Port.,Tit.Esp.,Tit.Ing.//"Sit. Desej."
						STR0256 , STR0256 , STR0256 , ; //Tit. Port.,Tit.Esp.,Tit.Ing.//"Sit. Ergonomica Desejada"
						"@!" , ;//Picture
						"" , ;//Valid
						X3_NAOUSADO_USADO , ;//Usado
						"" , ;//Relacao
						"" , 1 , X3_NAOUSADO_RESERV , "" , "" , ;//F3,Nivel,Reserv,Check,Trigger
						"S" , "N" , "A" , "R" , "" , ;//Propri,Browse,Visual,Context,Obrigat
						"" , ;	//VldUser
						"" , "" , "" , ;//Box Port.,Box Esp.,Box Ing.
						"" , "NGSEEK('TMA',M->TN0_AGENTE,1,'TMA_GRISCO') == '4'" , "" , "" , "" , ;//PictVar,When,Ini BRW,GRP SXG,Folder
						"N" , "" , "" , "" , "" , "" } )//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
   	aAdd( aSX3 , {	"TN0" , Nil , "TN0_MSITU2" , "M" , 10 , 0 ,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0255 , STR0255 , STR0255 , ; //Tit. Port.,Tit.Esp.,Tit.Ing.
						STR0256 , STR0256 , STR0256 , ; //Tit. Port.,Tit.Esp.,Tit.Ing.
						"" , ;//Picture
						"" , ;//Valid
						X3_EMUSO_USADO , ;//Usado
						"IF( INCLUI , '' , MSMM( TN0_SI2SYP , 80 ) ) " , ;//Relacao
						"" , 1 , X3_USADO_RESERV , "" , "" , ;//F3,Nivel,Reserv,Check,Trigger
						"S" , "N" , "A" , "V" , "" , ;//Propri,Browse,Visual,Context,Obrigat
						"" , ;	//VldUser
						"" , "" , "" , ;//Box Port.,Box Esp.,Box Ing.
						"" , "NGSEEK('TMA',M->TN0_AGENTE,1,'TMA_GRISCO') == '4'" , "" , "" , "" , ;//PictVar,When,Ini BRW,GRP SXG,Folder
						"N" , "" , "" , "" , "" , "" } )//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
   	aAdd( aSX3 , {	"TN0" , Nil , "TN0_SITUAC" , "C" , 1 , 0 ,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0257 , STR0257 , STR0257 , ; //Tit. Port.,Tit.Esp.,Tit.Ing.//"Status"
						STR0258 , STR0258 , STR0258 , ; //Tit. Port.,Tit.Esp.,Tit.Ing.//"Status da Situação"
						"" , ;//Picture
						"" , ;//Valid
						X3_EMUSO_USADO , ;//Usado
						"" , ;//Relacao
						"" , 1 , X3_USADO_RESERV , "" , "" , ;//F3,Nivel,Reserv,Check,Trigger
						"S" , "N" , "A" , "R" , "" , ;//Propri,Browse,Visual,Context,Obrigat
						"" , ;	//VldUser
						"1="+STR0259+";2="+STR0260+";" , "1="+STR0259+";2="+STR0260+";" , "1="+STR0259+";2="+STR0260+";" , ;//Box Port.,Box Esp.,Box Ing.//"Adequada"//"Inadequada"
						"" , "NGSEEK('TMA',M->TN0_AGENTE,1,'TMA_GRISCO') == '4'" , "" , "" , "" , ;//PictVar,When,Ini BRW,GRP SXG,Folder
						"N" , "" , "" , "" , "" , "" } )//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	//TN5 - Tarefa
   	aAdd( aSX3 , {	"TN5" , Nil , "TN5_HRDIA" , "C" , 5 , 0 ,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0261 , STR0261 , STR0261 , ; //Tit. Port.,Tit.Esp.,Tit.Ing.//"Horas Trab."
						STR0262 , STR0262 , STR0262 , ; //Tit. Port.,Tit.Esp.,Tit.Ing.//"Horas Trabalhadas"
						"99:99" , ;//Picture
						"VALHORA(M->TN5_HRDIA)" , ;//Valid
						X3_EMUSO_USADO , ;//Usado
						"" , ;//Relacao
						"" , 1 , X3_USADO_RESERV , "" , "" , ;//F3,Nivel,Reserv,Check,Trigger
						"S" , "N" , "A" , "R" , "" , ;//Propri,Browse,Visual,Context,Obrigat
						"" , ;	//VldUser
						"" , "" , "" , ;//Box Port.,Box Esp.,Box Ing.
						"" , "" , "" , "" , "" , ;//PictVar,When,Ini BRW,GRP SXG,Folder
						"N" , "" , "" , "" , "" , "" } )//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	aAdd( aSX3 , {	"TN5" , Nil , "TN5_VESSYP" , "C" , 6 , 0 ,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0263 , STR0263 , STR0263 , ; //Tit. Port.,Tit.Esp.,Tit.Ing.//"Vestimenta"
						STR0264 , STR0264 , STR0264 , ; //Tit. Port.,Tit.Esp.,Tit.Ing.//"Vestimenta Utilizada"
						"@!" , ;//Picture
						"" , ;//Valid
						X3_NAOUSADO_USADO , ;//Usado
						"" , ;//Relacao
						"" , 1 , X3_NAOUSADO_RESERV , "" , "" , ;//F3,Nivel,Reserv,Check,Trigger
						"S" , "N" , "A" , "R" , "" , ;//Propri,Browse,Visual,Context,Obrigat
						"" , ;	//VldUser
						"" , "" , "" , ;//Box Port.,Box Esp.,Box Ing.
						"" , "" , "" , "" , "" , ;//PictVar,When,Ini BRW,GRP SXG,Folder
						"N" , "" , "" , "" , "" , "" } )//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
   	aAdd( aSX3 , {	"TN5" , Nil , "TN5_MVESTI" , "M" , 10 , 0 ,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
						STR0263 , STR0263 , STR0263 , ; //Tit. Port.,Tit.Esp.,Tit.Ing.
						STR0264 , STR0264 , STR0264 , ; //Tit. Port.,Tit.Esp.,Tit.Ing.
						"" , ;//Picture
						"" , ;//Valid
						X3_EMUSO_USADO , ;//Usado
						"IF( INCLUI , '' , MSMM( TN5_VESSYP , 80 ) ) " , ;//Relacao
						"" , 1 , X3_USADO_RESERV , "" , "" , ;//F3,Nivel,Reserv,Check,Trigger
						"S" , "N" , "A" , "V" , "" , ;//Propri,Browse,Visual,Context,Obrigat
						"" , ;	//VldUser
						"" , "" , "" , ;//Box Port.,Box Esp.,Box Ing.
						"" , "" , "" , "" , "" , ;//PictVar,When,Ini BRW,GRP SXG,Folder
						"N" , "" , "" , "" , "" , "" } )//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	
	
	//Alteração de Campo
	aAdd( aSX3Alter , { "TMA" , "TMA_GRISCO" , "X3_TRIGGER" , "S" } )
	
	//Criação dos Gatilhos
	aAdd( aSX7 , { "TMA_GRISCO"	, "001" , "Space( Len( M->TMA_PATSYP ) )" 	, "TMA_PATSYP" , "P" , "N" , "" , 0 , "" , "M->TMA_GRISCO <> '4'" , "S" } )
	aAdd( aSX7 , { "TMA_GRISCO"	, "002" , "Space( Len( M->TMA_SINSYP ) )" 	, "TMA_SINSYP" , "P" , "N" , "" , 0 , "" , "M->TMA_GRISCO <> '4'" , "S" } )
	aAdd( aSX7 , { "TMA_GRISCO"	, "003" , "MSMM( M->TMA_PATSYP , 80 )" 		, "TMA_MPATOG" , "P" , "N" , "" , 0 , "" , "M->TMA_GRISCO <> '4'" , "S" } )
	aAdd( aSX7 , { "TMA_GRISCO"	, "004" , "MSMM( M->TMA_SINSYP , 80 )" 		, "TMA_MSINTO" , "P" , "N" , "" , 0 , "" , "M->TMA_GRISCO <> '4'" , "S" } )
	
	aAdd( aSX7 , { "TN0_AGENTE"	, "003" , "Space( Len( M->TN0_SITSYP ) )" 	, "TN0_SITSYP" , "P" , "N" , "" , 0 , "" , "MDT180SX7(1)" , "S" } )
	aAdd( aSX7 , { "TN0_AGENTE"	, "004" , "Space( Len( M->TN0_SI2SYP ) )" 	, "TN0_SI2SYP" , "P" , "N" , "" , 0 , "" , "MDT180SX7(1)" , "S" } )
	aAdd( aSX7 , { "TN0_AGENTE"	, "005" , "MSMM( M->TN0_SITSYP , 80 )" 		, "TN0_MSITUA" , "P" , "N" , "" , 0 , "" , "MDT180SX7(1)" , "S" } )
	aAdd( aSX7 , { "TN0_AGENTE"	, "006" , "MSMM( M->TN0_SI2SYP , 80 )" 		, "TN0_MSITU2" , "P" , "N" , "" , 0 , "" , "MDT180SX7(1)" , "S" } )
	aAdd( aSX7 , { "TN0_AGENTE"	, "007" , "Space( 1 )" 						, "TN0_SITUAC" , "P" , "N" , "" , 0 , "" , "MDT180SX7(1)" , "S" } )
	
	//Definição de Help's
	aAdd( aHelp , { "TMA_PATSYP" , STR0265 } )//"Descrição das possíveis Patogêneses do Agente."
	aAdd( aHelp , { "TMA_MPATOG" , STR0265 } )//"Descrição das possíveis Patogêneses do Agente."
	aAdd( aHelp , { "TMA_SINSYP" , STR0266 } )//"Descrição dos possíveis Sintomas causados pelo Agente."
	aAdd( aHelp , { "TMA_MSINTO" , STR0266 } )//"Descrição dos possíveis Sintomas causados pelo Agente."
	aAdd( aHelp , { "TN0_SITSYP" , STR0267 } )//"Situação do Local antes da aplicação da medida de controle."
	aAdd( aHelp , { "TN0_MSITUA" , STR0267 } )//"Situação do Local antes da aplicação da medida de controle."
	aAdd( aHelp , { "TN0_SI2SYP" , STR0268 } )//"Situação desejada para o local."
	aAdd( aHelp , { "TN0_MSITU2" , STR0268 } )//"Situação desejada para o local."
	aAdd( aHelp , { "TN0_SITUAC" , STR0269 } )//"Indica se a situação é adequada ou inadequada."
	aAdd( aHelp , { "TN5_HRDIA"  , STR0270 } )//"Indica a quantidade de horas trabalhadas por dia."
	aAdd( aHelp , { "TN5_VESSYP" , STR0271 } )//"Descrição da vestimenta de trabalho."
	aAdd( aHelp , { "TN5_MVESTI" , STR0271 } )//"Descrição da vestimenta de trabalho."
																			
Return
//---------------------------------------------------------------------
/*/{Protheus.doc} fFinish
Define as mudancas a serem realizadas apos o termino do update.

@return Nil

@sample fFinal()

@author Jackson Machado
@since 29/09/2015
/*/
//---------------------------------------------------------------------
Static Function fFinish()

Return
//---------------------------------------------------------------------
/*/{Protheus.doc} fVerEmp
Verifica as aplicações necessárias para execução do Update

@return Lógico - Retorna verdadeiro caso todas as condições sejam aplicadas

@sample fVerEmp()

@author Jackson Machado	
@since 29/09/2015
/*/    
//---------------------------------------------------------------------
Static Function fVerEmp()
	
	Local lRet := .T.
	/*	
	If !NGCADICBASE( "TKL_FILIAL" , "A" , "TKL" , .F. )//Valida pelo campo de Brigada pois é o UPDATE que criou o parâmetro
		NGUpdObserv(	"Para utilizar este processo é necessário executar a função " + " UPDMDT38" + CRLF + ;
						"Para maiores informações consulte o Boletim Técnico de número: " + " TDGQ95." , .F. )
		lRet := .F.
	EndIf*/

Return lRet