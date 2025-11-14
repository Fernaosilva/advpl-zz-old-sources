#Include "Protheus.ch"
#Include "UPDMDTCH.ch"

#Define _nVersao 2

//---------------------------------------------------------------------
/*{Protheus.doc} UPDMDTC5
			Criacao de novo campo na tabela de Agentes(TMA).
@author  	Elynton Fellipe Bazzo
@since  	10/04/2013
@uso		MDTA182
@version 	01
//---------------------------------------------------------------------
*/ 

User Function UPDMDTC5()
	
	Local cModulo  := "MDT"
	Local bPrepar  := {|| UPDMDTC5INI()}   
	Local nVersao  := _nVersao
	Local bFinish  := {|| UPDMDTC5FIM()}  
		
	NGCriaUpd ( cModulo,bPrepar,nVersao,bFinish ) 

Return
//---------------------------------------------------------------------
/*{Protheus.doc} UPDMDTC5
			Criacao de novos campos na tabela de Agentes (TMA).
@author 	Elynton Fellipe Bazzo
@since  	10/04/2013                                                            
@uso		MDTA182
@version 	01
//---------------------------------------------------------------------
*/ 
Static Function UPDMDTC5INI()

	aSX2  	  := {}
	aSX3 	  := {}
	aSX3Alter := {}
	                         
	//-------------------------------
	// Preparando SX2 - Tabelas
	//-------------------------------
	aAdd (aSX2, {"TMA",Nil,Nil,Nil,Nil,Nil,Nil,Nil,Nil,Nil})

	//-------------------------------
	// Preparando SX3 - Campos
	//-------------------------------
	aAdd( aSX3 , {"TMA",Nil,"TMA_TIPENT","C",01,0,;               	//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
	              "Tipo Entrada","Tipo Entrada","Tipo Entrada",; 	//Tit. Port.,Tit.Esp.,Tit.Ing. 
	              "Tipo Entrada","Tipo Entrada","Tipo Entrada",;
	              "@!",;                                        	//Picture
	              "",;                  			              	//Valid
	              X3_EMUSO_USADO,;                            		//Usado
	              " " ,;                                        	//Relacao
	              " " ,1,X3_USADO_RESERV," "," ",;             		//F3,Nivel,Reserv,Check,Trigger
	              "S" ,"N","A","R"," ",;                       		//Propri,Browse,Visual,Context,Obrigat
	              " " ,;                                       		//VldUser
	              STR1112,STR1112,STR1112,; 						//Box Port.,Box Esp.,Box Ing.
	              " ","M->TMA_GRISCO == '3'"," "," "," "}) 

	//---------------------------
	// Alteração SX3 - Campos
	//---------------------------
	aAdd( aSx3Alter , { "TMA" , "TMA_ENTRAD" , "X3_TITULO" , STR1111 } ) //"Descr. Entr."
	
	aAdd( aSx3Alter , { "TMA" , "TMA_GRISCO" , "X3_VALID"  , "PERTENCE('123456') .AND. MDT182VAL() .AND. MDT182VLGRI()"}) 
	
	//---------------------------
	// Preparando Help
	//---------------------------                                            
	aAdd( aHelp, { "TMA_TIPENT" , 	STR1106+CRLF+; 	//"Formas de Entrada do vírus no corpo humano.:"
									STR1107+CRLF+; 	//"Trato Respiratório: Micróbios inalados pelo nariz e boca (Pneumonia, tuberculose, resfriados)."
									STR1108+CRLF+; 	//"Trato Gastrintestinal: Micróbios obtêm acesso através de alimentos, água e mãos (cólera,hepatite B, disenteria,...)."
									STR1109+CRLF+; 	//"Trato Genital: Acesso pelo contato sexual (gonorréia, sífilis, herpes,...)."
									STR1110+CRLF+; 	//"Pele: Acesso direto ou por abrasões da pele (Tétano, Micoses..)."
									STR1122,,,""})	//"Outros: Formas diferentes de entrada do vírus no corpo humano."
	
	aAdd( aHelp, { "TMA_ENTRAD" , 	STR0743,,,""})	//"Descrição da forma de entrada do vírus no corpo humano."

Return
//---------------------------------------------------------------------
/*{Protheus.doc} UPDMDTC5
   			Posiciona o campo "TMA_ENTRAD" embaixo do campo "TMA_TIPENT".
@author  	Elynton Fellipe Bazzo
@since  	10/04/2013
@uso   		MDTA182
@version 	01
//---------------------------------------------------------------------
*/ 	                                                                                                              
Function UPDMDTC5FIM()

	NGSX3ORDER( "TMA_ENTRAD" , "TMA" , "TMA_TIPENT" )
	NGSX3ORDER( "TMA_PATOGE" , "TMA" , "TMA_ENTRAD" )
  	NGSX3ORDER( "TMA_VIRULE" , "TMA" , "TMA_PATOGE" )
 	NGSX3ORDER( "TMA_PERSIS" , "TMA" , "TMA_VIRULE" )
 	NGSX3ORDER( "TMA_ESTUDO" , "TMA" , "TMA_PERSIS" )
  	NGSX3ORDER( "TMA_VIASTR" , "TMA" , "TMA_ESTUDO" )
  	
Return 