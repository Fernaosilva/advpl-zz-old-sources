#Include 'Totvs.ch'
#INCLUDE "UPDMDTCH2.ch"

#Define UPDVERSAO 1
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDTC3
Cria os campos para geração de treinamento 

@return Nil

@sample U_UPDMDTC3()

@author Jackson Machado
@since 28/09/2014
@version 1.0
/*/ 
//---------------------------------------------------------------------
User Function UPDMDTC3()
	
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
@since 28/09/2015
/*/
//---------------------------------------------------------------------
Static Function fInicio()
	
	aSX2 := {}
	aSX3 := {}
	aSIX := {}
	aSX7 := {}
	aSX9 := {}
	aHelp := {}
	
	aAdd( aSX2 , { "TY4" , NIL , ;
					STR0220 , ;//"Treinamento por Necessidade"
					STR0220 , ;//"Treinamento por Necessidade"
					STR0220 , ;//"Treinamento por Necessidade"
					"E" , ;
					"TY4_FILIAL+TY4_ID" } )
		
	//Criação dos Índices
	aAdd( aSIX , {	"TY4" , "1" , "TY4_FILIAL+TY4_ID" , ;
					STR0008 + " + " + "ID" , ;//"Filial"
					STR0008 + " + " + "ID" , ;//"Filial"
					STR0008 + " + " + "ID" , "S" , "   " , " " } )//"Filial"
	aAdd( aSIX , {	"TY4" , "2" , "TY4_FILIAL+TY4_TIPO+TY4_CC+TY4_CALEND+TY4_CURSO+TY4_TURMA" , ;
					STR0008 + " + " + STR0221 + " + " + STR0222 + " + " + STR0226 + " + " + STR0227 + " + " + STR0228 , ;//"Filial"//Tipo//Centro Custo//Calendário//Curso//Turma
					STR0008 + " + " + STR0221 + " + " + STR0222 + " + " + STR0226 + " + " + STR0227 + " + " + STR0228 , ;//"Filial"//Tipo//Centro Custo//Calendário//Curso//Turma
					STR0008 + " + " + STR0221 + " + " + STR0222 + " + " + STR0226 + " + " + STR0227 + " + " + STR0228 , "S" , "   " , " " } )//"Filial"//Tipo//Centro Custo//Calendário//Curso//Turma
	aAdd( aSIX , {	"TY4" , "3" , "TY4_FILIAL+TY4_TIPO+TY4_CODFUN+TY4_CALEND+TY4_CURSO+TY4_TURMA" , ;
					STR0008 + " + " + STR0221 + " + " + STR0223 + " + " + STR0226 + " + " + STR0227 + " + " + STR0228 , ;//"Filial"//Tipo//Função//Calendário//Curso//Turma
					STR0008 + " + " + STR0221 + " + " + STR0223 + " + " + STR0226 + " + " + STR0227 + " + " + STR0228 , ;//"Filial"//Tipo//Função//Calendário//Curso//Turma
					STR0008 + " + " + STR0221 + " + " + STR0223 + " + " + STR0226 + " + " + STR0227 + " + " + STR0228 , "S" , "   " , " " } )//"Filial"//Tipo//Função//Calendário//Curso//Turma
	aAdd( aSIX , {	"TY4" , "4" , "TY4_FILIAL+TY4_TIPO+TY4_TAREFA+TY4_CALEND+TY4_CURSO+TY4_TURMA" , ;
					STR0008 + " + " + STR0221 + " + " + STR0085 + " + " + STR0226 + " + " + STR0227 + " + " + STR0228 , ;//"Filial"//Tipo//Tarefa//Calendário//Curso//Turma
					STR0008 + " + " + STR0221 + " + " + STR0085 + " + " + STR0226 + " + " + STR0227 + " + " + STR0228 , ;//"Filial"//Tipo//Tarefa//Calendário//Curso//Turma
					STR0008 + " + " + STR0221 + " + " + STR0085 + " + " + STR0226 + " + " + STR0227 + " + " + STR0228 , "S" , "   " , " " } )//"Filial"//Tipo//Tarefa//Calendário//Curso//Turma
	aAdd( aSIX , {	"TY4" , "5" , "TY4_FILIAL+TY4_TIPO+TY4_NUMRIS+TY4_CALEND+TY4_CURSO+TY4_TURMA" , ;
					STR0008 + " + " + STR0221 + " + " + STR0224 + " + " + STR0226 + " + " + STR0227 + " + " + STR0228 , ;//"Filial"//Tipo//Risco//Calendário//Curso//Turma
					STR0008 + " + " + STR0221 + " + " + STR0224 + " + " + STR0226 + " + " + STR0227 + " + " + STR0228 , ;//"Filial"//Tipo//Risco//Calendário//Curso//Turma
					STR0008 + " + " + STR0221 + " + " + STR0224 + " + " + STR0226 + " + " + STR0227 + " + " + STR0228 , "S" , "   " , " " } )//"Filial"//Tipo//Risco//Calendário//Curso//Turma
	
	//Cria os campos Chaves da Integração
	//FILIAL
	aAdd( aSX3 , {	"TY4" , Nil , "TY4_FILIAL" , "C" , 2 , 0 , ;	//Arquivo//Ordem//Campo//Tipo//Tamanho//Decimal
					STR0008 , STR0008 , STR0008 , ;  				//Titulo//Titulo SPA//Titulo  ENG//"Filial"
					STR0229 , STR0229 , STR0229 ,;					//DESC//DESC//DESC//"Filial do Sistema"
					"@!" , "" , X3_NAOUSADO_RESERV , "" , ;  		//Picture//VALID//USADO//RELACAO
					"" , 1 , X3_NAOUSADO_USADO , "" , "" , "S" , ;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
					"N" , "" , "" , "" , "" , ;	                	//BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
					"" , " " , " " , ;                   			//CBOX//CBOX SPA//CBOX ENG
					"" , "" , " " , "033" , " " , "N" , " " , ; 	//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
					"" , "" , "" , "" } ) 							//ChkSQL,IdxSrv,Idx,Ortogra
	
	//TIPO
	aAdd( aSX3 , {	"TY4" , NIL , "TY4_ID" , "C" , 4 , 0 , ;		//Arquivo//Ordem//Campo//Tipo//Tamanho//Decimal
					"ID" , "ID" , "ID" , ;  						//Titulo//Titulo SPA//Titulo ENG
					"ID" , "ID" , "ID" , ;        					//DESC//DESC//DESC
					"@!" , "" , X3_EMUSO_USADO , "GetSXENum('TY4','TY4_ID')" , ;//Picture//VALID//USADO//RELACAO
					"" , 1 , X3_OBRIGAT_RESERV , "" , "" , "" , ; 	//F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
					"S" , "A" , "R" , X3_X3OBRIG , "" , ;			//BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
					"" , "" , "" , ;                   				//CBOX//CBOX SPA//CBOX ENG
					"" , "" , "" , "" , "" , "N" , " " , ; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
					"" , "S" , "N" , "N" } ) 						//ChkSQL,IdxSrv,Idx,Ortogra
	//TIPO
	aAdd( aSX3 , {	"TY4" , NIL , "TY4_TIPO" , "C" , 1 , 0 , ;		//Arquivo//Ordem//Campo//Tipo//Tamanho//Decimal
					STR0221 , STR0221 , STR0221 , ;  				//Titulo//Titulo SPA//Titulo ENG//Tipo
					STR0230 , STR0230 , STR0230 , ;        			//DESC//DESC//DESC//"Tipo da Relação"
					"@!" , "" , X3_EMUSO_USADO , " " , ;  			//Picture//VALID//USADO//RELACAO
					"" , 1 , X3_OBRIGAT_RESERV , "" , "" , "" , ; 	//F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
					"S" , "A" , "R" , X3_X3OBRIG , "" , ;			//BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
					"1="+STR0222+";2="+STR0223+";3="+STR0085+";4="+STR0224+";" , "1="+STR0222+";2="+STR0223+";3="+STR0085+";4="+STR0224+";" , "1="+STR0222+";2="+STR0223+";3="+STR0085+";4="+STR0224+";" , ;//CBOX//CBOX SPA//CBOX ENG//"Centro Custo"//"Função"//"Tarefa"//"Risco"
					"" , "" , "" , "" , "" , "N" , " " , ; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
					"" , "S" , "N" , "N" } ) 						//ChkSQL,IdxSrv,Idx,Ortogra
	
	//CENTRO CUSTO
	aAdd( aSX3 , {	"TY4" , NIL , "TY4_CC" , "C" , TAMSX3( "CTT_CUSTO" )[1] , 0 , ;//Arquivo//Ordem//Campo//Tipo//Tamanho//Decimal
					STR0222 , STR0222 , STR0222 , ;  				//Titulo//Titulo SPA//Titulo ENG//Centro Custo
					STR0080 , STR0080 , STR0080 , ;        			//DESC//DESC//DESC//"Centro de Custo"
					"@!" , "" , X3_EMUSO_USADO , " " , ;  			//Picture//VALID//USADO//RELACAO
					"CTT" , 1 , X3_USADO_RESERV , "" , "" , "" , ; 	//F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
					"S" , "A" , "R" , "" , "" , ;					//BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
					"" , "" , "" , ;                   				//CBOX//CBOX SPA//CBOX ENG
					"" , "" , "" , "004" , "" , "N" , " " , ; 		//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
					"" , "S" , "N" , "N" } ) 						//ChkSQL,IdxSrv,Idx,Ortogra
					
	//FUNÇÃO
	aAdd( aSX3 , {	"TY4" , NIL , "TY4_CODFUN" , "C" , 5 , 0 , ;	//Arquivo//Ordem//Campo//Tipo//Tamanho//Decimal
					STR0223 , STR0223 , STR0223 , ;  				//Titulo//Titulo SPA//Titulo ENG//Função
					STR0231 , STR0231 , STR0231 , ;        			//DESC//DESC//DESC//"Código da Função"
					"@!" , "" , X3_EMUSO_USADO , " " , ;  			//Picture//VALID//USADO//RELACAO
					"SRJ" , 1 , X3_USADO_RESERV , "" , "" , "" , ; 	//F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
					"S" , "A" , "R" , "" , "" , ;					//BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
					"" , "" , "" , ;                   				//CBOX//CBOX SPA//CBOX ENG
					"" , "" , "" , "" , "" , "N" , " " , ; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
					"" , "S" , "N" , "N" } ) 						//ChkSQL,IdxSrv,Idx,Ortogra
					
	//TAREFA
	aAdd(aSX3 , {	"TY4" , NIL , "TY4_TAREFA" , "C" , 6 , 0 , ;	//Arquivo//Ordem//Campo//Tipo//Tamanho//Decimal
					STR0085 , STR0085 , STR0085 , ;  				//Titulo//Titulo SPA//Titulo ENG//Risco
					STR0086 , STR0086 , STR0086 , ;        			//DESC//DESC//DESC//"Código da Tarefa"
					"@!" , "" , X3_EMUSO_USADO , " " , ;  			//Picture//VALID//USADO//RELACAO
					"TN5" , 1 , X3_USADO_RESERV , "" , "" , "" , ; 	//F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
					"S" , "A" , "R" , "" , "" , ;					//BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
					"" , "" , "" , ;                   				//CBOX//CBOX SPA//CBOX ENG
					"" , "" , "" , "" , "" , "N" , " " , ; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
					"" , "S" , "N" , "N" } ) 						//ChkSQL,IdxSrv,Idx,Ortogra
					
	//RISCO
	aAdd(aSX3 , {	"TY4" , NIL , "TY4_NUMRIS" , "C" , 9 , 0 , ;	//Arquivo//Ordem//Campo//Tipo//Tamanho//Decimal
					STR0225 , STR0225 , STR0225 , ;  				//Titulo//Titulo SPA//Titulo ENG//Num. Risco
					STR0232 , STR0232 , STR0232 , ;        			//DESC//DESC//DESC//"Número do Risco"
					"@!" , "" , X3_EMUSO_USADO , " " , ;  			//Picture//VALID//USADO//RELACAO
					"TN0" , 1 , X3_USADO_RESERV , "" , "" , "" , ; 	//F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
					"S" , "A" , "R" , "" , "" , ;					//BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
					"" , "" , "" , ;                   				//CBOX//CBOX SPA//CBOX ENG
					"" , "" , "" , "" , "" , "N" , " " , ; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
					"" , "S" , "N" , "N" } ) 						//ChkSQL,IdxSrv,Idx,Ortogra
	
	//Cria os campos padrões de Integração entre SIGATRM e SIGAMDT
	//CALEND
	aAdd( aSX3 , {	"TY4" , NIL , "TY4_CALEND" , "C" , 4 , 0 , ;		//Arquivo//Ordem//Campo//Tipo//Tamanho//Decimal
					STR0233 , STR0233 , STR0233 , ;  					//Titulo//Titulo SPA//Titulo ENG//"Treinamento"
					STR0234 , STR0234 , STR0234 , ;        				//DESC//DESC//DESC//"Código do Treinamento" 
					"9999" , "MDTVALTRM(1)" , X3_EMUSO_USADO , " " , ;	//Picture//VALID//USADO//RELACAO
					"RA2" , 1 , X3_OBRIGAT_RESERV , "" , "S" , "" , ;	//F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
					"S" , "A" , "R" , X3_X3OBRIG , "" , ;				//BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
					" " , " " , " " , ;									//CBOX//CBOX SPA//CBOX ENG
					"" , "" , "" , "" , "" , "N" , " " , ;				//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
					"" , "S" , "N" , "N" } )							//ChkSQL,IdxSrv,Idx,Ortogra
	//DESC
	aAdd( aSX3 , {	"TY4" , NIL , "TY4_DESC" , "C" , 20 , 0 , ;			//Arquivo//Ordem//Campo//Tipo//Tamanho//Decimal
					STR0005 , STR0005 , STR0005 , ;  					//Titulo//Titulo SPA//Titulo ENG//"Descrição"
					STR0235 , STR0235 , STR0235 , ;        				//DESC//DESC//DESC//"Descrição do Treinamento" 
					"@!" , "" , X3_EMUSO_USADO , "NGSEEK('RA2',TY4->TY4_CALEND,1,'RA2_DESC')" , ;//Picture//VALID//USADO//RELACAO
					"" , 1 , X3_EMUSO_USADO , "" , "" , "" , ;  		//F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
					"S" , "V" , "V" , "" , "" , ;	        			//BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
					" " , " " , " " , ;                   				//CBOX//CBOX SPA//CBOX ENG
					"" , "" , "" , "" , "" , "N" , " " , ; 				//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
					"" , "N" , "N" , "N" } ) 							//ChkSQL,IdxSrv,Idx,Ortogra
			
	//CURSO		
	aAdd( aSX3 , {	"TY4" , NIL , "TY4_CURSO" , "C" , 4 , 0 , ;				//Arquivo//Ordem//Campo//Tipo//Tamanho//Decimal
					STR0227 , STR0227 , STR0227 , ;  						//Titulo//Titulo SPA//Titulo ENG//Curso
					STR0236 , STR0236 , STR0236 ,;        					//DESC//DESC//DESC//"Curso do Treinamento"
					"9999" , "MDTVALTRM(2)" , X3_EMUSO_USADO , " " , ;  	//Picture//VALID//USADO//RELACAO
					"RA2CUR" , 1 , X3_EMUSO_USADO , "" , "S" , "" , ;  		//F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
					"S" , "A" , "R" , X3_X3OBRIG , "" , ;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
					" " , " " , " " , ;                   					//CBOX//CBOX SPA//CBOX ENG
					"" , "" , "" , "" , "" , "N" , " " , ; 					//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
					"" , "S" , "N" , "N" } ) 								//ChkSQL,IdxSrv,Idx,Ortogra

	//DESCCU		
	aAdd( aSX3 , {	"TY4" , NIL , "TY4_DESCCU" , "C" , 30 , 0 , ;			//Arquivo//Ordem//Campo//Tipo//Tamanho//Decimal
					STR0237 , STR0237 , STR0237 , ;  						//Titulo//Titulo SPA//Titulo ENG//"Desc. Curso"
					STR0238 , STR0238 , STR0238 , ;        					//DESC//DESC//DESC//"Descrição do Curso do Treinamento"
					"@!" , "" , X3_EMUSO_USADO , "NGSEEK('RA1',TY4->TY4_CURSO,1,'RA1_DESC')" , ; 	//Picture//VALID//USADO//RELACAO
					"" , 1 , X3_EMUSO_USADO , "" , "" , "" , ;  			//F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
					"S" , "V" , "V" , "" , "" , ;	        				//BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
					" " , " " , " " , ;                   					//CBOX//CBOX SPA//CBOX ENG
					"" , "" , "" , "" , "" , "N" , " " , ; 					//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
					"" , "N" , "N" , "N" } ) 								//ChkSQL,IdxSrv,Idx,Ortogra

	//TURMA
	aAdd( aSX3 , {	"TY4" , NIL , "TY4_TURMA" , "C" , 3 , 0 , ;				//Arquivo//Ordem//Campo//Tipo//Tamanho//Decimal
					STR0228 , STR0228 , STR0228 , ;  						//Titulo//Titulo SPA//Titulo ENG//Turma
					STR0239 , STR0239 , STR0239 , ;      				  	//DESC//DESC//DESC//"Turma do Treinamento"
					"999" , "MDTVALTRM(3)" , X3_EMUSO_USADO , "" , ; 		//Picture//VALID//USADO//RELACAO
					"" , 1 , X3_EMUSO_USADO , "" , "" , "" , ; 		 		//F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
					"S" , "A" , "R" , "" , "" , ;	        				//BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
					" " , " " , " " , ;                   					//CBOX//CBOX SPA//CBOX ENG
					"" , "" , "" , "" , "" , "N" , " " , ; 					//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
					"" , "N" , "N" , "N" } ) 								//ChkSQL,IdxSrv,Idx,Ortogra
				
			
	aAdd( aHelp , { "TY4_ID" 	 , STR0240 } )//"Código identificador para chave única do registro."
	aAdd( aHelp , { "TY4_TIPO" 	 , STR0241 } )//"Identifica o tipo a ser considerado na integração. 1 = Centro de Custo, 2 = Função, 3 = Tarefa, 4 = Número do Risco."
	aAdd( aHelp , { "TY4_CC" 	 , STR0242 } )//"Informar o Código do Centro de Custo."
	aAdd( aHelp , { "TY4_CODFUN" , STR0243 } )//"Informar o Código da Função."
	aAdd( aHelp , { "TY4_TAREFA" , STR0091 } )//"Informar o Código da Tarefa."	
	aAdd( aHelp , { "TY4_NUMRIS" , STR0244 } )//"Informar o Código do Risco."	
	aAdd( aHelp , { "TY4_CALEND" , STR0245 } )//"Informar o Código do Treinamento."
	aAdd( aHelp , { "TY4_DESC"   , STR0246 } )//"Informar a Descrição do Treinamento." 
    aAdd( aHelp , { "TY4_CURSO"  , STR0247 } )//"Informar o Curso do Treinamento." 
    aAdd( aHelp , { "TY4_DESCCU" , STR0248 } )//"Informar a Descrição do Curso."
    aAdd( aHelp , { "TY4_TURMA"  , STR0249 } )//"Informar a Turma do Treinamento."
    
    //Cria os Gatilhos
    aAdd( aSX7 , { "TY4_CALEND"	, "001" , "RA2->RA2_DESC"	,  "TY4_DESC"	, "P" , "S" , "RA2"	,1 , "xFilial('RA2')+M->TY4_CALEND+RA2->RA2_CURSO"	, "" , "S" } )
	aAdd( aSx7 , { "TY4_CALEND"	, "002" , "RA2->RA2_CURSO"	,  "TY4_CURSO"	, "P" , "N" , ""	,0 , ""												, "" , "S" } )	
	aAdd( aSx7 , { "TY4_CALEND"	, "003" , "RA2->RA2_TURMA"	,  "TY4_TURMA"	, "P" , "N" , ""	,0 , ""												, "" , "S" } )
	aAdd( aSx7 , { "TY4_CALEND"	, "004" , "RA1->RA1_DESC"	,  "TY4_DESCCU"	, "P" , "S" , "RA1"	,1 , "xFilial('RA1')+RA2->RA2_CURSO"				, "" , "S" } )
	aAdd( aSx7 , { "TY4_CURSO"	, "001" , "RA2->RA2_TURMA"	,  "TY4_TURMA"	, "P" , "S" , "RA2"	,1 , "xFilial('RA2')+M->TY4_CALEND+M->TY4_CURSO"	, "" , "S" } )
	aAdd( aSx7 , { "TY4_CURSO"	, "002" , "RA1->RA1_DESC"	,  "TY4_DESCCU"	, "P" , "S" , "RA1"	,1 , "xFilial('RA1')+M->TY4_CURSO"					, "" , "S" } )
	
	//Cria os Relacionamentos
	aAdd( aSX9 , { "CTT" , , "TY4" , "CTT_CUSTO"  , "TY4_CC"  	, "S" , "1" , "N" , " " , "S" , "S" } )
	aAdd( aSX9 , { "SRJ" , , "TY4" , "RJ_FUNCAO"  , "TY4_CODFUN", "S" , "1" , "N" , " " , "S" , "S" } )
	aAdd( aSX9 , { "TN5" , , "TY4" , "TN5_CODTAR" , "TY4_TAREFA", "S" , "1" , "N" , " " , "S" , "S" } )
	aAdd( aSX9 , { "TN0" , , "TY4" , "TN0_NUMRIS" , "TY4_NUMRIS", "S" , "1" , "N" , " " , "S" , "S" } )
	aAdd( aSX9 , { "RA2" , , "TY4" , "RA2_CALEND" , "TY4_CALEND", "S" , "1" , "N" , " " , "S" , "S" } )
	aAdd( aSX9 , { "RA1" , , "TY4" , "RA1_CURSO"  , "TY4_CURSO" , "S" , "1" , "N" , " " , "S" , "S" } )
	
Return
//---------------------------------------------------------------------
/*/{Protheus.doc} fFinish
Define as mudancas a serem realizadas apos o termino do update.

@return Nil

@sample fFinal()

@author Jackson Machado
@since 28/09/2015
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
@since 28/09/2015
/*/    
//---------------------------------------------------------------------
Static Function fVerEmp()
	
	Local lRet := .T.
		
	If !NGCADICBASE( "TKL_FILIAL" , "A" , "TKL" , .F. )//Valida pelo campo de Brigada pois é o UPDATE que criou o parâmetro
		NGUpdObserv(	STR0075 + " UPDMDT38" + CRLF + ;//"Para utilizar este processo é necessário executar a função "
						STR0076 + " TDGQ95." , .F. )//"Para maiores informações consulte o Boletim Técnico de número: "
		lRet := .F.
	EndIf

Return lRet
