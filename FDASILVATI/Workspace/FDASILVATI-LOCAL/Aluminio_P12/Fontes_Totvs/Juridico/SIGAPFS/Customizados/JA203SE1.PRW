#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ JA203SE1 ºAutor  ³ Alexandre Bueno 	 º Data ³  27/01/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ponto de entrada para gravacao do campo E1_IDCNAB na 	  º±±
±±º          ³ inclusao de um novo bordero. 	                          º±±
±±º          ³ - Utilizado para impressao do boleto do Banco Real         º±±
±±º          ³ - Cliente nao utilizara CNAB a receber                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico PNA - SIGAPFS      		                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function JA203SE1
                      
Local _aGetSE1	:= SE1->( GetArea() )
//Local _cIdCnab  := ""          
Local _nRecSE1	:= SE1->( recno() )
Local _cNroBco  := ""
Local _cParcela	:= ""  
Local cFila      := NXA->NXA_CFILA   //Tabela NXA ja posicionada 
Local cCliPG     := NXA->NXA_CLIPG 
Local cLojaPG    := NXA->NXA_LOJPG  

//Garantir que está no registro correto do SE1 
SE1->( Dbgoto( _nRecSE1 ) )


//Guarda o numero do portador do titulo.
_cNroBco  := SE1->E1_PORTADO

/*

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se eh o banco Real    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if _cNroBco == "356"

	//Recupera o valor do ultimo IDCNAB gravado
	_cIdCnab := SuperGetMV( "MV_BC356ID",, "0000000000" )
	
	//Pega p proximo numero da variavel pois o campo da tabela tem 12 caracteres.
	_cIdCnab := Soma1( _cIdCnab )    
	
	//Atualiza a tabela de configurações bancarias com o proximo numero
	PutMv( "MV_BC356ID", _cIdCnab )
	
	
	//Atualiza o IDCNAB do SE1 com o novo numero
	SE1->( Reclock( "SE1", .F. ) )
	SE1->E1_IDCNAB := _cIdCnab
	SE1->( MsUnlock() )
		
else//If _cNroBco == '033' //Santander
  */
	
	//Atenção!!! Ao efetuar manutenção nessa rotina, verificar impacto no fonte BOLSANT.PRW
	//Atualiza o IDCNAB do SE1 com o numero da fatura
	//Estrutura: [Número do Titulo]+[Produção RJ/SP]+[Número da Parcela]
    
	_cParcela := ParcAlfNum(SE1->E1_PARCELA)

	SE1->( Reclock( "SE1", .F. ) )
							
	SE1->E1_IDCNAB := PadL( PadL(Right(SE1->E1_NUM,7),7,'0')+; // Número do Título (7 dígitos ) 
	                                                     "1"+; //Especifica a produção: Por padrão '1'=SP (1 dígito) 
				            PadL(If(!Empty(SE1->E1_PARCELA),_cParcela,'0'),2,'0'),; //Parela: Alfa numério convertido em numérico por causa do "Nosso Número" Santander (2 dígitos)
							TamSX3('E1_IDCNAB')[1],'0')						
							
	SE1->( MsUnlock() )

//endif

//---------------------- Vencimentos alterados pelo usuário na fila de impressão ---------------------------------------

DbSelectArea("ZXH")
DbSetOrder(1) //ZXH_FILIAL+ZXH_FILA+ZXH_CLIPG+ZXH_LOJAPG+ZXH_PARCEL

Begin Sequence
	
	If  Empty(cFila) .Or. Empty(cCliPG) .Or. Empty(cLojaPG)
		Aviso("Fila ou Cliente e Loja pagadora em branco! Favor verificar!")
		Break
	EndIf
	
	If DbSeek(xFilial("ZXH")+cFila+cCliPG+cLojaPG)
		//Exclui as parcelas alteradas na tabela especifica.
		Do  While !(Eof()) .And. (ZXH->(ZXH_FILIAL+ZXH_FILA+ZXH_CLIPG+ZXH_LOJAPG) == xFilial("ZXH")+cFila+cCliPG+cLojaPG)
			RecLock("ZXH", .F.)
			ZXH->(DbDelete())
			ZXH->(MsUnLock())
		
			ZXH->(DbSkip())
		EndDo
	EndIf

End Sequence

RestArea( _aGetSE1 )

Return NIL



//-------------------------------------------------------------------
/*/{Protheus.doc} Ret_CNAB
Rotina para trarar o a parcela, substituindo letra
por número para compor o código de barras.

Atenção!!! Ao efetuar manutenção nessa função, verificar impacto no fonte BOLSANT.PRW
                                                                                                             
@param	cParcela	Informação Alfanumérica
@param	cTpConv		Tipo de retorno para conversão A=Alfa->Numério; N=Númerico->Alfa

@Return	cRet		Informação convertida em numero


@author Luciano Pereira dos Santos
@since 09/05/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function ParcAlfNum(cParcela,cTpConv)
Local cRet		:= ""
Local aAlfNum	:= {'A' ,'B' ,'C' ,'D' ,'E' ,'F', 'G' , 'H', 'I', 'J', 'K','L' ,'M' ,'N' ,'O' ,'P' ,'Q' ,'R' ,'S' ,'T' ,'U' ,'V' ,'W' ,'X' ,'Y' ,'Z' ,'0' , '1','2' ,'3' ,'4' ,'5' ,'6' ,'7' ,'8' ,'9' }
Local aNumer	:= {'01','02','03','04','05','06','07','08','09','10','11','12','13','14','15','16','17','18','19','20','21','22','23','24','25','26','27','28','29','30','31','32','33','34','35','36'}
Local nPos		:= 0

Default cTpConv := "A"

nPos :=	 aScan( Iif(cTpConv == "A",aAlfNum, aNumer ), UPPER(Alltrim(cParcela)) )

If nPos > 0
	cRet := Iif(cTpConv == "A",aNumer[nPos], aAlfNum[nPos] )
Else
	cRet := '00'  
EndIf

Return cRet

