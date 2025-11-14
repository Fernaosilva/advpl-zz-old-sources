#INCLUDE "MDTR998.ch"
#INCLUDE "protheus.ch"
#DEFINE _nVERSAO 1
//---------------------------------------------------------------------
/*/{Protheus.doc} MDTR998
	- Impressão do relatório de Exposição Radioativa Anual.

@author Elynton Fellipe Bazzo
@since 19/04/2013
@version P10/P11
/*/
//---------------------------------------------------------------------
Function MDTR998()
    
	Local aMeses   := { "Jan","Fev","Mar","Abr","Mai","Jun","Jul","Ago","Set","Out","Nov","Dez" }
   	Local nMes     := 0
	Local nAno     := 0
	Local dDataAtu := CTOD( "  /  /    " )
	Local nI       := 0

	Private cString   := "SRA"
	Private wnrel     := STR0004 // "MDTR998" - Nome do relatório
	Private limite    := 220 // Limite do Relatório
	//Descrição Inicial 
	Private cDesc1    := STR0002 // "O Objetivo deste relatório é exibir detalhadamente as doses de radiação, " 
	Private cDesc2    := STR0003 // "visualização mês a mês dos 12 meses."
	Private cDesc3    := ""
	Private aPerg     := {}
	Private aPosicoes := {}
	
	SETKEY(VK_F9, {|| NGVersao(STR0004, 1 )}) // "MDTR998"

	Private nomeprog := STR0004 // Define o nome do programa.    
	Private Tamanho  := "G"     // Define o Tamanho do relatório.
	//Define as propriedades do relatorio
	Private aReturn  := { STR0009, 1,STR0010, 2, 2, 1, "",1 }  //"Zebrado"###"Administracao"
	Private titulo   := STR0001 //"Resultado das doses de exposição Radioativa Anual" 
	Private ntipo    := 0       //Define o tipo de acordo com as propriedades	
	Private nLastKey := 0       //Variavel de controle dos botoes do SetPrint
	Private cPerg    := STR0004 // "MDTR997"
	Private cabec1   := STR0005 // "Ponto              Tipo do Local                                 Distância      "
	Private cabec2   := ""      //Cabecalhos
	
	dbSelectArea( "SX1" )
 	dbSetOrder( 01 )
 	If !dbSeek( cPerg + Space( Len( SX1->X1_GRUPO ) - Len( cPerg ) ) + '01' )
  		aAdd( aPerg, { STR0006 , 'C' , 08 , 0 , "EXISTCPO('SRA',MV_PAR01) .And. NaoVazio()" ,'SRA' ,'G' ,'' ,'' ,'' ,'' ,'' ,'@!' 		   } ) //"Matrícula ?"
  		aAdd( aPerg, { STR0007 , 'D' , 08 , 0 , "NaoVazio()" 							    	  ,''    ,'G' ,'' ,'' ,'' ,'' ,'' ,'@E 99/99/99' } ) //'A partir de ?'
  		aAdd( aPerg, { STR0008 , 'C' , 08 , 0 , "EXISTCPO('TMZ',MV_PAR03) .And. NaoVazio()" ,'TMZ' ,'G' ,'' ,'' ,'' ,'' ,'' ,'@!' 		   } ) // "Termo Responsabilidade ?"
  		NGCHKSX1( cPerg,aPerg )

 		// Adiciona help as perguntas
 		NgHelp( '.' + AllTrim( cPerg ) + '01' + '.',STR0009 ) //"Matrícula do Funcionário relacionado a medição de dosimetria."
		NgHelp( '.' + AllTrim( cPerg ) + '02' + '.',STR0010 ) //"Data a partir da qual as medições serão consideradas."
		NgHelp( '.' + AllTrim( cPerg ) + '03' + '.',STR0011 ) //"Termo de Responsabilidade." 
 	EndIf
		
	Pergunte(cPerg,.F.)
	    
	//---------------------------------------------------------------------
	//Envia controle para a funcao SETPRINT
	//---------------------------------------------------------------------
	wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,{},,Tamanho)
	     
	// Gera cabeçalho
	nMes     	:= Month( MV_PAR02 )
	nAno     	:= Year( MV_PAR02 )
	dDataAtu	:= MV_PAR02
	nCol 	 	:= 80 // posiciona a dose da dosimetria em relação ao mês informado.
	
	For nI := 1 To 12
 		cabec1 += aMeses[nMes] + "/" + cValToChar( nAno ) + Space( 4 )
 		aAdd( aPosicoes, { Month( dDataAtu ),nCol } )
 		dDataAtu	:= NGSomaMes( dDataAtu,1 )
 		nAno     	:= Year( dDataAtu )
 		nMes     	:= Month( dDataAtu )
 		nCol     	+= 12
	Next nI
	
	If nLastKey = 27
		Set Filter To
		Return .F.
	Endif
	
	SetDefault(aReturn,cString)
	Processa({|lEnd| R998Imp(@lEnd,wnRel,titulo,tamanho)},STR0012) //"Processando Registros..."
         
Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} R998Imp
	Função que realiza a impressão do relatório de Exposição Radioativa.

@author Elynton Fellipe Bazzo
@since 19/04/2013
@version P10/P11
/*/
//---------------------------------------------------------------------
Static Function R998Imp(lEnd)
	
	Local lImp			:= .F. //Variavel para controle de impressao.
	Local cRodaTxt 	:= ""
	Local nCntImpr 	:= 0
	Local nLinha   	:= 40
	Local nTam     	:= 0
	Local cFunc		:= ""
	Local lPrimeiro
	Local LinhaCorrente
	Local nLinhasMemo

	Private li := 80 ,m_pag := 1
	//---------------------------------------------------------------------
	//Verifica se deve imprimir ou não
	//---------------------------------------------------------------------
  	nTipo  := IIF(aReturn[4]==1,15,18)
  	
	// Impressão dos dados do funcionário.	
	dbSelectArea( "SRA" )
	dbSetOrder( 01 )
	If dbSeek( xFilial( "SRA" )+MV_PAR01 )
		ProcRegua(Recno())
		IncProc()
		lImp := .T.
		NGSomali(58)
		cIdade := Alltrim( Str( Int((dDataBase - SRA->RA_NASC) / 365) , 10 ) )
		@ Li,000 Psay STR0013 // "Funcionário:"
		@ Li,013 Psay SRA->RA_MAT
		@ Li,020 Psay STR0014 // " - "
		@ Li,023 Psay SRA->RA_NOME
		@ Li,080 Psay STR0015 // "C. Custo:"
		@ Li,090 Psay SRA->RA_MAT
		@ Li,130 Psay STR0016 // "Função:"
		@ Li,138 Psay SRJ->RJ_DESC 
		@ Li,195 Psay STR0017 // "Idade:"
		@ Li,202 Psay cIdade
		@ Li,205 Psay STR0018 // "Anos"
		NGSomali(58)
		NGSomali(58)
		NGSomali(58)
	EndIf

	dbSelectArea( "TJ7" )
	dbSetOrder( 02 ) // TJ7_FILIAL+TJ7_CODIGO
	dbSeek( xFilial( "TJ7" )+Padr( MV_PAR01,20 ) )
	While !Eof() .And. TJ7->TJ7_CODIGO == Padr( MV_PAR01,20 )
		If TJ7->TJ7_TIPREG == "2"
			If TJ7->TJ7_DATA < MV_PAR02 .Or. TJ7->TJ7_DATA > ( NGSomaMes( MV_PAR02,12 ) )
	 			DbSelectArea( "TJ7" )
	 	   		DbSkip()
	 			Loop
			ElseIf TJ7->TJ7_DATA >= MV_PAR02 // verifica a data a partir da qual as medições serão consideradas para o relatório.
				ProcRegua(Recno())
				IncProc()
				lImp := .T.
				NGSomali(58)
				@ Li,000 Psay TJ7->TJ7_PONTO
				@ Li,019 Psay TJ7->TJ7_TIPO
				@ Li,065 Psay TJ7->TJ7_DISTAN
				nPos := aScan( aPosicoes,{|x| x[1] == Month(TJ7->TJ7_DATA)} )
				@ Li,aPosicoes[nPos][2] Psay TJ7->TJ7_DOSE			
	  			NGSomali(58)
	  		EndIf
	  	EndIf
   		dbSelectArea( "TJ7" )
   		dbSkip()
   	End
   					
	NGSomali(58) // PulaLinha
	NGSomali(58)
 	@ Li,000 Psay Replicate(STR0022 , 220) // Replica uma linha que sepra os dados do Funcionário e dados da dosimetria com a declaração e ass.
	
	// Impressão do termos de responsabilidade.
	dbSelectArea( "TMZ" )
	dbSetOrder( 01 )
	If dbSeek( xFilial( "TMZ" )+MV_PAR03 )
		ProcRegua(Recno())
		IncProc()
		lImp := .T.
		NGSomali(58)
		NGSomali(58)
		NGSomali(58)
		@ Li,000 Psay STR0019 // "Declaração:"
		nLinhasMemo := MLCOUNT(TMZ->TMZ_DESCRI,200)
		For LinhaCorrente := 1 to nLinhasMemo
			If lPrimeiro
				If !Empty((MemoLine(TMZ->TMZ_DESCRI,200,LinhaCorrente)))
					@ Li,012 Psay (MemoLine(TMZ->TMZ_DESCRI,200,LinhaCorrente))
					lPrimeiro := .F.
				Else
					Exit
				Endif
			Else
				@ Li,012 Psay (MemoLine(TMZ->TMZ_DESCRI,200,LinhaCorrente))
			EndIf
			NGSomali(58)
		Next
		NGSomali(58)
		NGSomali(58)
		@ Li,000 Psay STR0020 // "Ass.:"
		NGSomali(58)
		NGSomali(58)
		@ Li,005 Psay Replicate(STR0022 , nLinha) // Replica uma linha horizontal, separando as informações.
		NGSomali(58)
		cFunc := ALLTRIM(SRA->RA_NOME)
		nTam := nLinha - Len(cFunc)
	   	@ Li,005 Psay Padr(Padl(cFunc,nLinha-(nTam/2)),nLinha)
	EndIf

	If lImp
		RODA(nCntImpr,cRodaTxt,Tamanho) // Roda - Impressão de rodapé no relatório
		Set Device To Screen
		If aReturn[5] == 1
		   Set Printer To
		   dbCommitAll()
		   OurSpool(WnRel)
		EndIf
		MS_FLUSH()
	Else
		MsgInfo(STR0021) //"Não existem dados para montar o relatório."
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Devolve a condicao original do arquivo principal             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RetIndex( "SRA" )
	Set Filter To
	
Return .T.