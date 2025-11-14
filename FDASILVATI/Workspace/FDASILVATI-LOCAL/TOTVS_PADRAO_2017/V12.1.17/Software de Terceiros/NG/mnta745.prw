#INCLUDE "MNTA745.ch"
#include "Protheus.ch"

#DEFINE _nVERSAO 3 //Versao do fonte
//---------------------------------------------------------------------
/*/{Protheus.doc} MNTA745
Apropriacao de Debito da Multa

@author Ricardo Dal Ponte 
@since 03/04/07
/*/
//---------------------------------------------------------------------
Function MNTA745()                    

//------------------------------------------------
// Armazena variaveis p/ devolucao (NGRIGHTCLICK)
//------------------------------------------------
Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)

Private aRotina,cCadastro,aChkDel,bNGGRAVA,aChoice := {}
Private lStatus := .F.

aCAMPOSN := {}
aCHOICE  := ""
aRotina  := MenuDef()

//-------------------------------------------
// Define o cabecalho da tela de atualizacoes
//-------------------------------------------
cCadastro 	:= OemtoAnsi(STR0006) //"Cadastro de Apropriação de Débito da Multa"
aCHKDEL 	:= {} 
bNGGrava 	:= {|| MNTA745GRA()}     
                         
//----------------------------
// Endereca a funcao de BROWSE
//----------------------------
DbSelectArea("TSI")
DbSetOrder( 01 )                                 
mBrowse(6,1,22,75,"TSI")                  

//----------------------------------------------
// Devolve variaveis armazenadas (NGRIGHTCLICK)
//----------------------------------------------
NGRETURNPRM(aNGBEGINPRM)

Return .T.  
//---------------------------------------------------------------------
/*/{Protheus.doc} MNTA745GRA
Grava na TRX o Numero do APD 

@author Marcos Wagner Junior  
@since 15/05/07
/*/
//---------------------------------------------------------------------
Function MNTA745GRA()
          
dbSelectArea("TRX")
dbSetOrder(01)
If dbSeek(xFilial("TRX")+M->TSI_MULTA)
	RecLock("TRX",.F.)
	TRX->TRX_NUMAPD := M->TSI_NUMAPD
	TRX->(MsUnlock())
Endif

Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Utilizacao de Menu Funcional.

Parametros do array a Rotina:
	1. Nome a aparecer no cabecalho
	2. Nome da Rotina associada
	3. Reservado
	4. Tipo de Transação a ser efetuada:
		1 - Pesquisa e Posiciona em um Banco de Dados
    	2 - Simplesmente Mostra os Campos
    	3 - Inclui registros no Bancos de Dados
		4 - Altera o registro corrente
		5 - Remove o registro corrente do Banco de Dados
		5. Nivel de acesso
		6. Habilita Menu Funcional

@author Elynton Fellipe Bazzo
@since 03/12/13
/*/
//---------------------------------------------------------------------
Static Function MenuDef()

	Local aRotina :=	{	{STR0001 , "NGCAD01", 	0, 1},;   //"Pesquisar"
		            		{STR0002 , "NGCAD01",	0, 2},;   //"Visualizar"
            				{STR0003 , "NGCAD01", 	0, 3},;   //"Incluir"
      		      			{STR0004 , "MNTA745PE", 0, 4,0},; //"Alterar"
		            		{STR0005 , "MNTA745PE", 0, 5,3},; //"Excluir"
							{STR0007 , "MNTR745RE",	0, 5,3}}  //"Relatório"

Return aRotina
//---------------------------------------------------------------------
/*/{Protheus.doc} MNTA745PE
Funcao que chama o ponto de entrada para executar o NGCAD
para excluir e alterar.

@author Jackson Machado
@since 10/02/11
/*/
//---------------------------------------------------------------------
Function MNTA745PE(cAlias,nReg,nOpcX)//cAlias,nReg,nOpcX
   Local lRet := .T.
	If ExistBlock("MNTA7451")	
			lRet := ExecBlock("MNTA7451",.F.,.F.)
	EndIf
	If lRet
		NGCAD01("TSI",Recno(),nOpcX)
	Endif
Return
//---------------------------------------------------------------------
/*/{Protheus.doc} MNTR745RE
Relatório de APD de débito de multas.

@author Elynton Fellipe Bazzo
@since 03/12/13
/*/
//---------------------------------------------------------------------
Function MNTR745RE()
	
	Local aArea 	   := GetArea()
	Local cTRX_DESOBS  := ''
	Local cTRX_OBSCOND := ''
	Local nI, nX, nValMulta, nLetra
	Local cPesq, cText, cVal, cApd, cValApd
	Local lBox := .F., lPrim := .T.
	
	Private Titulo   := STR0008 //"Relatório de Apropriação de Débito da Multa"
	Private oPrint
	
	//Ponto de entrada para customização do relatório de APD
	If ExistBlock("MNTA7452")
		Return ExecBlock("MNTA7452",.F.,.F.)
	EndIf
	
	oPrint   := TMSPrinter():New( OemToAnsi( Titulo ) )
	
	oPrint:SetPortrait() //Default Retrato
	oFonte	:= TFont():New("ARIAL",15,15,,.F.,,,,.F.,.F.)
	oFont10	:= TFont():New("ARIAL",10,10,,.F.,,,,.F.,.F.)
	oFont14	:= TFont():New("ARIAL",14,14,,.T.,,,,.F.,.F.)
	oFont15	:= TFont():New("ARIAL",15,15,,.T.,,,,.F.,.F.)
	
	nLinBox := 0
	nLinFim	:= 70
	nColFim := 2350
	oPrint:StartPage() // Inicializa página de impressão. 
	
	oPrint:Say( nLinFim, 025 , STR0011		   										  , oFont15 ) //"Número da multa:"
	oPrint:Say( nLinFim, 490 , Transform( AllTrim( TSI->TSI_MULTA ), "@R! 999/99/99" ), oFonte  )
	oPrint:Say( nLinFim, 1600, STR0012		   										  , oFont15 ) //"Número do APD:"
	oPrint:Say( nLinFim, 2050, AllTrim( TSI->TSI_NUMAPD ) 							  , oFonte	)
	
	//"Informações do Motorista"
	/*------------------------------------------------------*/
	//dependendo das informações cadastradas na multa, se for realizada a geração automática de APD pode ser que o campo fique vazio.
	nLinFim += 100
	oPrint:Say( nLinFim, 927, STR0013, oFont15 ) //"Informações do Motorista"
	nLinFim += 60
	oPrint:Line(nLinFim, 025, nLinFim, nColFim )
	nLinFim += 10
	dbSelectArea( "DA4" )
	dbSetOrder( 01 ) //DA4_FILIAL+DA4_COD
	dbSeek( xFilial( "DA4" )+TSI->TSI_CODMOT )
	dbSelectArea( "SRA" )
	dbSetOrder( 01 ) //RA_FILIAL+RA_MAT
	dbSeek( xFilial( "SRA" )+DA4->DA4_MAT )
	oPrint:Say( nLinFim, 035, STR0014+AllTrim( TSI->TSI_CODMOT )+" - "+Capital( NGSEEK( "DA4", TSI->TSI_CODMOT, 1, "DA4_NOME" )), oFont10 ) //"Motorista: "
	nLinFim += 45
	If !Empty( SRA->RA_CC )
		oPrint:Say( nLinFim, 035, STR0015+AllTrim( SRA->RA_CC )+" - "+Capital( NGSEEK( "CTT", SRA->RA_CC, 1, "CTT_DESC01" )), oFont10 ) //"Centro de custo: "
		nLinFim += 45
	EndIf
	If !Empty( SRA->RA_CARGO )
		cPesq   := " "
		cText   := Capital( NGSEEK( "SQ3", SRA->RA_CARGO, 1, "SubStr(Q3_DESCSUM,1,40)" ))
		nLetra	:= AT( cPesq, cText )
		If nLetra == 0 
			cValApd	:= Capital( NGSEEK( "SQ3", SRA->RA_CARGO, 1, "SubStr(Q3_DESCSUM,1,40)" ))
		Else
			cVal	:= SubStr( AllTrim( Capital( NGSEEK( "SQ3", SRA->RA_CARGO, 1, "SubStr(Q3_DESCSUM,1,40)" ))), 1, nLetra )
			cApd	:= Lower( SubStr( AllTrim( NGSEEK( "SQ3", SRA->RA_CARGO, 1, "SubStr(Q3_DESCSUM,1,40)" )), nLetra, 150 ) )
			cValApd := cVal + cApd
		EndIf
		oPrint:Say( nLinFim, 035, STR0016+AllTrim( SQ3->Q3_CARGO )+" - "+cValApd, oFont10 ) //"Cargo: "
		nLinFim += 45
	EndIf
	dbSelectArea( "SM0" )
	SM0->( dbSetOrder( 01 ))
	If !Empty( DA4->DA4_FILBAS )
		oPrint:Say( nLinFim, 035, STR0017+AllTrim( DA4->DA4_FILBAS )+" - "+AllTrim( SM0->M0_FILIAL ), oFont10 ) //"Filial: "
		nLinFim += 45
	EndIf

	oPrint:Box( 170, 025, nLinFim, nColFim )
	/*------------------------------------------------------*/
	
	//"Informações Sobre Valores"
	/*------------------------------------------------------*/
	nLinFim += 45
	oPrint:Box( nLinFim, 025, nLinFim+165, nColFim ) //Monta Box.
	nLinFim += 10
	oPrint:Say( nLinFim, 911, STR0018, oFont15 ) //"Informações Sobre Valores"
	nLinFim += 60
	oPrint:Line( nLinFim, 025, nLinFim, nColFim )
	nLinFim += 10
	nValMulta := Transform( Val( Str( TSI->TSI_VALAPD )), "@E 999,999,999.99" )
	oPrint:Say( nLinFim, 035, STR0019+MV_SIMB1+AllTrim( nValMulta ), oFont10 ) //"Valor: "
	nLinFim += 45
	cPesq   := " "
	cText   :=  Alltrim( Extenso( TSI->TSI_VALAPD, .F., 1 ) )
	nLetra	:= AT( cPesq, cText )
	cVal	:= Capital( SubStr( AllTrim( Extenso( TSI->TSI_VALAPD, .F., 1 )), 1, nLetra ) )
	cApd	:= Lower( SubStr( AllTrim( Extenso( TSI->TSI_VALAPD, .F., 1 )), nLetra, 150 ) )
	cValApd := cVal + cApd
	oPrint:Say( nLinFim, 035, STR0020+cValApd, oFont10 ) //"Por extenso: "
	nLinFim += 45
	/*------------------------------------------------------*/
	
	//"Descrições dos Fatos"
	/*------------------------------------------------------*/
	nLinFim += 45
	nLinBox := nLinFim
	oPrint:Say( nLinFim ,1005, STR0021, oFont15 ) // Descrição dos Fatos
	nLinFim += 60
	oPrint:Line( nLinFim, 025, nLinFim, nColFim )
	dbSelectArea( "TRX" )
	dbSetOrder( 01 )
	dbSeek( xFilial( "TRX" )+TSI->TSI_MULTA )
	oPrint:Say( nLinFim, 035, STR0022+Dtoc( TRX->TRX_DTINFR ), oFont10 ) //"Data da infração: "
	nLinFim += 45
	oPrint:Say( nLinFim, 035, STR0023+TRX->TRX_RHINFR, oFont10 ) //"Hora da infração: "
	nLinFim += 45
	cPesq   := " "
	cText   := NGSEEK( "TSH", TRX->TRX_CODINF, 1, "TSH_DESART" )
	nLetra	:= AT( cPesq, cText )
	cVal	:= Capital( SubStr( AllTrim( NGSEEK( "TSH", TRX->TRX_CODINF, 1, "TSH_DESART" )), 1, nLetra ) )
	cApd	:= Lower( SubStr( AllTrim( NGSEEK( "TSH", TRX->TRX_CODINF, 1, "TSH_DESART" )), nLetra, 150 ) )
	cValApd := cVal + cApd
	oPrint:Say( nLinFim, 035, STR0024+AllTrim( TRX_CODINF )+" - "+cValApd, oFont10 ) //"Infração: "
	nLinFim += 45
	cPesq   := " "
	cText   := Capital( AllTrim( SubStr( TRX->TRX_LOCAL, 1, 40 )))
	nLetra	:= AT( cPesq, cText )
	cVal	:= Capital( SubStr( AllTrim( TRX->TRX_LOCAL ), 1, nLetra ) )
	cApd	:= Lower( SubStr( AllTrim( TRX->TRX_LOCAL ), nLetra, 40 ) )
	cValApd := cVal + cApd
	If !Empty( TRX->TRX_RODOVI ) .And. !Empty( TRX->TRX_CIDINF )
		oPrint:Say( nLinFim, 035, STR0025 + AllTrim( TRX->TRX_RODOVI ) + ", " + cValApd + ", " + Capital( AllTrim( TRX->TRX_CIDINF ))+", " + AllTrim( TRX->TRX_UFINF ), oFont10 )
		nLinFim += 45
	ElseIf !Empty( TRX->TRX_RODOVI ) .And. Empty( TRX->TRX_CIDINF )
		oPrint:Say( nLinFim, 035, STR0025 + AllTrim( TRX->TRX_RODOVI ) + ", " + cValApd + ", "+AllTrim( TRX->TRX_UFINF ), oFont10 )
		nLinFim += 45
	ElseIf Empty( TRX->TRX_RODOVI ) .And. !Empty( TRX->TRX_CIDINF )
		oPrint:Say( nLinFim, 035, STR0025 + cValApd + ", " + Capital( AllTrim( TRX->TRX_CIDINF )) + ", "+AllTrim( TRX->TRX_UFINF ), oFont10 )
		nLinFim += 45
	Else
		oPrint:Say( nLinFim, 035, STR0025 + cValApd + ", "+AllTrim( TRX->TRX_UFINF ), oFont10 )
		nLinFim += 45
	EndIf
	oPrint:Say( nLinFim, 035, STR0026+TRX->TRX_PLACA ,oFont10 ) //"Placa do veículo: "
	nLinFim += 45
	
	//"Observações da multa: "
   	cTRX_DESOBS := NGMEMOSYP( TRX->TRX_MMSYP ) //Busca memo da tabela TRX.
   	If !Empty( cTRX_DESOBS ) //Se estiver preenchido o campo TRX_OBS
   		oPrint:Say( nLinFim, 035, STR0027, oFont10 ) //"Observações da multa: "
		nX := MlCount( cTRX_DESOBS, 60 )
		For nI := 1 To nX
			If !Empty( MemoLine( cTRX_DESOBS, 60, nI ))
				cValApd	:= SubStr( AllTrim( MemoLine( cTRX_DESOBS, 60, nI )), 1, 150 )
				oPrint:Say( nLinFim, 420, cValApd, oFont10 ) // Conteúdo observ. de multa.
				nLinFim += 45
			EndIf
			If nLinFim > 3000// Pula linha.
				If lPrim
					oPrint:Box( nLinBox, 025, nLinFim, nColFim ) //Monta Box
					lPrim := .F.
				Else
					oPrint:Box( 025, 025, nLinFim, nColFim ) //Monta Box
				EndIf
				oPrint:EndPage() // Finaliza página de impressão.
				oPrint:StartPage() // Inicializa página de impressão. 
				nLinFim := 45
				lBox 	:= .T.
			EndIf
		Next
	Else
		oPrint:Say( nLinFim, 035, STR0027, oFont10 ) //"Observações da multa: "
		nLinFim += 45
	EndIf
	
	//"Observações da APD: "
	cPesq   := " "
	cText   := Capital( TSI->TSI_DESOBS )
	nLetra	:= AT( cPesq, cText )
	If nLetra == 0
		cValApd	:= AllTrim( Capital( TSI->TSI_DESOBS ))
	Else
		cVal	:= SubStr( AllTrim( Capital( TSI->TSI_DESOBS )), 1, nLetra )
		cApd	:= Lower( SubStr( AllTrim( TSI->TSI_DESOBS ), nLetra, 150 ) )
		cValApd := cVal + cApd
	EndIf
	oPrint:Say( nLinFim, 035, STR0028+cValApd, oFont10 )
	nLinFim += 45
	
   	//"Observações do condutor: 
   	cTRX_OBSCOND := NGMEMOSYP( TRX->TRX_MMCOND ) //Busca memo da tabela TRX.
   	If !Empty( cTRX_OBSCOND ) //Se estiver preenchido o campo TRX_OBCOND
		oPrint:Say( nLinFim, 035, STR0029 ,oFont10 ) //"Observações do condutor: "
		nX := MlCount( cTRX_OBSCOND, 60 )
		For nI := 1 To nX
			If !Empty( MemoLine( cTRX_OBSCOND, 60, nI ))
				cValApd	:= SubStr( AllTrim( MemoLine( cTRX_OBSCOND, 60, nI )), 1, 150 )
				oPrint:Say( nLinFim, 470, cValApd, oFont10 ) // Conteúdo observ. de multa.
				nLinFim += 45
			EndIf
			If nLinFim > 3000// Pula linha.
				If lPrim
					oPrint:Box( nLinBox, 025, nLinFim, nColFim ) //Monta Box
					lPrim := .F.
				Else
					oPrint:Box( 025, 025, nLinFim, nColFim ) //Monta Box
				EndIf
				oPrint:EndPage() // Finaliza página de impressão.
				oPrint:StartPage() // Inicializa página de impressão. 
				nLinFim := 45 
				lBox 	:= .T.
			EndIf
		Next
	Else
		oPrint:Say( nLinFim, 035, STR0029, oFont10 ) //"Observações do condutor: "
		nLinFim += 45
	EndIf
		
	If lBox
		oPrint:Box( 025, 025, nLinFim, nColFim ) //Monta Box 
	Else
		oPrint:Box( nLinBox, 025, nLinFim, nColFim ) //Monta Box
	EndIf
	/*------------------------------------------------------*/
	
	If nLinFim > 2350// Pula linha.
		oPrint:EndPage()// Finaliza página de impressão.
		oPrint:StartPage()// Inicializa página de impressão. 
		nLinFim := 0
	EndIf  
	
	//"Parecer do Responsável"                                
	/*------------------------------------------------------*/
	nLinFim += 45
	oPrint:Box(  nLinFim, 025, nLinFim+760, nColFim ) // Monta Box
	nLinFim += 10
	oPrint:Say( nLinFim, 954, STR0030,	oFont15 ) // "Parecer do Responsável"
	nLinFim += 60
	oPrint:Line( nLinFim, 025, nLinFim , nColFim )
	oPrint:Say( nLinFim , 035, STR0031 , oFont10 ) //"Responsabilidade: "
	If TRX->TRX_REPON == "1"
		oPrint:Say( nLinFim , 335, STR0051, oFont10 ) // "Motorista"
	ElseIf TRX->TRX_REPON == "2"
		oPrint:Say( nLinFim , 335, STR0052, oFont10 ) // "Empresa"
	ElseIf TRX->TRX_REPON == "3"
		oPrint:Say( nLinFim , 335, STR0053, oFont10 ) // "Pessoa Física"
	ElseIf TRX->TRX_REPON == "4"
		oPrint:Say( nLinFim , 335, STR0054, oFont10 ) // "Pessoa Jurídica e Física"
	ElseIf TRX->TRX_REPON == "5"
		oPrint:Say( nLinFim , 335, STR0055, oFont10 ) // "Seguradora"
	ElseIf TRX->TRX_REPON == "6
		oPrint:Say( nLinFim , 335, STR0056, oFont10 ) // "Transportador"
	ElseIf TRX->TRX_REPON == "7"
		oPrint:Say( nLinFim , 335, STR0057, oFont10 ) // "Expedidor"
	EndIf
	nLinFim += 45
	oPrint:Say( nLinFim   , 035    , STR0032   , oFont10 ) //"- Concorda com os fatos da forma em que foram narrados ? "
	oPrint:Box( nLinFim+10, 1950   , nLinFim+30, 1950+20 )
	oPrint:Say( nLinFim	  , 1950+40, STR0038   , oFont10 ) //"Sim"
	oPrint:Box( nLinFim+10, 2100   , nLinFim+30, 2100+20 )
	oPrint:Say( nLinFim	  , 2100+40, STR0039   , oFont10 ) //"Não"
	nLinFim += 45
	oPrint:Say(  nLinFim, 035, STR0033, oFont10 ) //"- Por que : " 
	nLinFim += 45
	oPrint:Line( nLinFim, 210, nLinFim, 2350 ) //Linhas
	nLinFim += 45
	oPrint:Line( nLinFim, 210, nLinFim, 2350 ) //Linhas
	nLinFim += 45
	oPrint:Line( nLinFim, 210, nLinFim, 2350 ) //Linhas
	nLinFim += 10
	oPrint:Say( nLinFim   , 035    , STR0034   , oFont10 ) //"- Se concorda, autoriza a cobrança dos valores acima citados ? "
	oPrint:Box( nLinFim+10, 1950   , nLinFim+30, 1950+20 )
	oPrint:Say( nLinFim	  , 1950+40, STR0038   , oFont10 ) //"Sim"
	oPrint:Box( nLinFim+10, 2100   , nLinFim+30, 2100+20 )
	oPrint:Say( nLinFim	  , 2100+40, STR0039   , oFont10 ) //"Não"
	nLinFim += 45
	oPrint:Say( nLinFim   , 035    , STR0035   , oFont10 ) //"- Diante dos fatos e provas acima, você se declara responsável pelo ocorrido ? "
	oPrint:Box( nLinFim+10, 1950   , nLinFim+30, 1950+20 )
	oPrint:Say( nLinFim	  , 1950+40, STR0038   , oFont10 ) //"Sim"
	oPrint:Box( nLinFim+10, 2100   , nLinFim+30, 2100+20 )
	oPrint:Say( nLinFim	  , 2100+40, STR0039   , oFont10 ) //"Não"
	nLinFim += 45
	oPrint:Say(  nLinFim, 035, STR0033 ,oFont10 ) //"- Por que: "
	nLinFim += 45
	oPrint:Line( nLinFim, 210, nLinFim, 2350 	) //Linha
	nLinFim += 45
	oPrint:Line( nLinFim, 210, nLinFim, 2350 	) //Linha
	nLinFim += 45
	oPrint:Line( nLinFim, 210, nLinFim, 2350 	) //Linha
	nLinFim += 10
	oPrint:Say( nLinFim   , 035    , STR0036   , oFont10 ) //"- Há algum procedimento a sugerir ou prova a apresentar ? "
	oPrint:Box( nLinFim+10, 1950   , nLinFim+30, 1950+20 )
	oPrint:Say( nLinFim	  , 1950+40, STR0038   , oFont10 ) //"Sim"
	oPrint:Box( nLinFim+10, 2100   , nLinFim+30, 2100+20 )
	oPrint:Say( nLinFim	  , 2100+40, STR0039   , oFont10 ) //"Não"
	nLinFim += 45
	oPrint:Say(  nLinFim, 035, STR0037, oFont10 ) //"- Descrição: "
	nLinFim += 45
	oPrint:Line( nLinFim, 235, nLinFim, 2350 	) //Linha
	nLinFim += 45
	oPrint:Line( nLinFim, 235, nLinFim, 2350 	) //Linha
	nLinFim += 45
	oPrint:Line( nLinFim, 235, nLinFim, 2350 	) //Linha
	nLinFim += 45
	/*------------------------------------------------------*/
	
	If nLinFim > 2350// Pula linha.
		oPrint:EndPage()// Finaliza página de impressão.
		oPrint:StartPage()// Inicializa página de impressão. 
		nLinFim := 0
	EndIf  
	
	// "Parecer do Gerente"
	/*------------------------------------------------------*/
	nLinFim += 45
	oPrint:Box( nLinFim, 025, nLinFim+160, nColFim ) // Monta Box
	nLinFim += 10
	oPrint:Say( nLinFim, 1004, STR0040, oFont15 )  // "Parecer do Gerente"
	nLinFim += 60
	oPrint:Line( nLinFim, 025, nLinFim, nColFim ) // 
	oPrint:Say(  nLinFim, 035, STR0041, oFont10 ) // "Debitar para: "
	nLinFim += 45
	oPrint:Say( nLinFim, 035, STR0042, oFont10 )  // "Forma: "
	oPrint:Say( nLinFim, 1050, STR0043, oFont10 )  // "Parcelamento: "
	/*------------------------------------------------------*/
	
	If nLinFim > 2350// Pula linha.
		oPrint:EndPage()// Termina página de impressão.
		oPrint:StartPage()// Inicializa página de impressão. 
		nLinFim := 0
	EndIf 	
	
	// Assinaturas
	/*------------------------------------------------------*/
	nLinFim += 500
	oPrint:Line( nLinFim, 025 , nLinFim, 1100 	 ) // Linha para Assinatura / carimbo do responsável
	oPrint:Line( nLinFim, 1250, nLinFim, nColFim ) // Linha para Assinatura do gerente
	nLinFim += 10
	oPrint:Say( nLinFim, 116 , STR0044, oFont14 )  // "Assinatura / carimbo do responsável"
	oPrint:Say( nLinFim, 1600, STR0045, oFont14 )  // "Assinatura do gerente"
	/*------------------------------------------------------*/ 
	
	// "Recusa de Assinatura"
	/*------------------------------------------------------*/
	nLinFim += 230
	oPrint:Box( nLinFim, 025, nLinFim+200, nColFim ) // Monta Box
	nLinFim += 10
	oPrint:Say( nLinFim, 979, STR0046, oFont15 )  // "Recusa de Assinatura"
	nLinFim += 60
	oPrint:Line( nLinFim, 025 , nLinFim, nColFim )
	oPrint:Say(  nLinFim, 035 , STR0047, oFont10 )// "Testemunha 1:"
	oPrint:Say(  nLinFim, 1250, STR0048, oFont10 )// "Testemunha 2:"
	nLinFim += 45
	oPrint:Say( nLinFim, 035 , STR0049, oFont10 ) // "RG:"
	oPrint:Say( nLinFim, 1250, STR0049, oFont10 ) // "RG:"
	nLinFim += 45
	oPrint:Say( nLinFim, 035 , STR0050, oFont10 ) // "CPF:"
	oPrint:Say( nLinFim, 1250, STR0050, oFont10 ) // "CPF:"
	nLinFim -= 45
	oPrint:Line( nLinFim, 280 , nLinFim, 1100 )   // Linha Testemunha 1
	oPrint:Line( nLinFim, 1490, nLinFim, 2300 )   // Linha Testemunha 2
	/*------------------------------------------------------*/
	
	oPrint:EndPage() // Finaliza página de impressão.
	oPrint:Preview() // Preview do relatório.
	
	RestArea( aArea ) // Retorna a área de trabalho.
	
Return