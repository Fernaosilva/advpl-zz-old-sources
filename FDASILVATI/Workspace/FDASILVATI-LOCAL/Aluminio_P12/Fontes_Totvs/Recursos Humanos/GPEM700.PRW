#Include "fileio.ch"
#Include "Protheus.ch"
#Include "GPEM700.CH"
#define CRLF Chr(13)+Chr(10)                       

/*                                                                           
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GPEM700  ºAutor  ³Kelly Soares                    ³  05/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc      ³ Consignicao em folha de pagamento (Generico)				       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³			ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.			       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³ BOPS/FNC  ³  Motivo da Alteracao 					   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±ºEmerson     ³31/12/10³029618/2010³Ajuste para nova interface 11. Com a      º±±
±±ºCampos      ³        ³           ³aplicação do parametro MV_ECMFTPP que     º±±
±±º            ³        ³           ³afirma ser a versão 11.5 do Protheus      º±± 
±±³Allyson M.  ³04/07/11³015797/2011³Ajustes em fImpFolha p/ tratamento refe-  ³±±
±±³            ³        ³           ³rente desconto do saldo do emprestimo     ³±±
±±³            ³        ³           ³consignado, que deve ser limitado a ate   ³±±
±±³            ³        ³           ³30% so saldo liquido.                     ³±±
±±³Luis Ricardo³21/10/11³027144/2011³Incluido tratamento para funcao GP700ALT  ³±±
±±|Cinalli     ³        ³			³p/ inserir no arquivo de saida conteudos  ³±±
±±|            ³        ³			³especificos do arquivo de configuracao.   ³±±
±±|            ³        ³			³Inclusao de validacao de conteudo da	   ³±±
±±|            ³        ³			³funcao GP700ALT para evitar possibilidade ³±±
±±|            ³        ³			³de ocorrencia de error.log. Tratamento na ³±±
±±|            ³        ³			³fFiltraDados para desabilitar botao de	   ³±±
±±|            ³        ³			³detalhes qdo acols estiver vazio. Ajustes ³±±
±±|            ³        ³			³nas tela e grids das informacoes dos arqs.³±± 
±±|            ³        ³			³de Retorno e de Remessa.				   ³±±
±±³Luis Ricardo³22/11/11³030001/2011³Incluido tratamento para identificar se o ³±±
±±|Cinalli     ³        ³			³layout a ser processado na Geracao da Re- ³±±
±±|            ³        ³			³messa possui informacao de REPASSE e so-  ³±±
±±|            ³        ³			³mente gerar esta informacao SE EXISTIR.   ³±±
±±³Gustavo M.  ³11/01/12³033484/2011³Adicionado parametro MV_ATCNAB para veri- ³±±
±±|			   ³        ³			³ficar se Trailler deve ser modificado.	   ³±±
±±³Gustavo M.  ³08/02/12³001028/2012³Alteracao na montagem da MSDIALOG para    ³±±
±±|			   ³        ³			³nao chumbar valores.					   ³±±
±±³Gustavo M.  ³28/05/12³013394/2012³Ajuste para considerar o valor do repasse ³±±
±±|			   ³        ³			³no campo correto.						   ³±±
±±³Igor Franzoi³23/08/12³021528/2012³Validação da categoria do funcionário, não³±±
±±|			   ³        ³			³gera para autonomos					   ³±±
±±³Luis Artuso ³06/06/13³012889/2013³Ajuste na gravacao de lancamentos:mensais/³±±
±±|			   ³        ³			³futuros para atualizar Item e Classe de   ³±±
±±|			   ³        ³			³valor caso o parâmetro MV_ITMCLVL esteja  ³±±
±±|			   ³        ³			³ativado.                                  ³±±
±±³Luis Artuso ³07/06/13³013025/2013³Ajuste em fGravaItem - Alterada a visibili³±±
±±|			   ³        ³			³dade da rotina para ser chamada pela roti-³±±
±±|			   ³        ³			³na GPEM690 (Dissidio retroativo).         ³±±
±±³Allyson M.  ³20/08/13³THQGJ3     ³Ajuste para nao validar a categoria do    ³±±
±±³            ³        ³           ³funcionario.     						   ³±±
±±³Allyson M.  ³08/10/13³THUULX     ³Ajuste na logica da validacao da categoria³±±
±±³            ³        ³           ³do funcionario e tambem p/ so permitir o  ³±±
±±³            ³        ³           ³desconto em uma matricula.  			   ³±±
±±³Mariana M.  ³18/06/15³TSMCOA     ³Ajuste para que o fonte GPEM700 considere ³±±
±±³            ³        ³           ³no parametro MV_ITMCLVL o conteudo 1 e 3  ³±±
±±³Joao Balbino³14/09/15³TTCES7     ³Ajuste para o campo qtd de parcelas       ³±±
±±³            ³        ³           ³consignadas e não consignadas             ³±±
±±³Joao Balbino³22/10/15³TTPOEP     ³Realizados ajustes do header e trailer do ³±±
±±³            ³        ³           ³lote e no trailes do arquivo              ³±±
±±³M. Silveira ³30/12/15³TTTKT5     ³Ajuste no sispag para tratar os segmentos ³±±
±±³            ³        ³           ³dos tipos I e H.                          ³±±
±±³P. Pompeu   ³26/02/16³PCREQ-9085 ³Criação Pergunte/Ajustes na GUI do Proces.³±±
±±³Allyson M.  ³27/05/16³TUOOTQ     ³Ajuste p/ buscar a posicao correta do lote³±±
±±³            ³        ³           ³quando for layout H do SISPAG  		   ³±±
±±³P. Pompeu   ³05/09/16³TVKP43     ³Validar criação do arquivo de remessa     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GPEM700()

Local aArea			

Local cPath		:= ""
Local cPath1	:= ""
Local cPath2	:= ""
Local cArqBkp	:= ""
Local cArquivo	:= "RHLAYOUT"
Local cArqDbf  	:= cArquivo+GetDBExtension()
Local cArqNtx	:= cArquivo+OrdBagExt()
Local cIndCond	:= "TRB_BANCO+TRB_LAYOUT"
Local cDriver 	:= "DBF"
Local aFixe		:= {}
Local aFields	:= {}

Private cBanco, cNome, nLayout, cArqConf, cRemRet, cTipoPag, cCPF, cParcela, cValor, cVerba, cConsQtd, cNConsQtd, cConsVal, cNConsVal

Private aRotina := MenuDef() // ajuste para versao 9.12 - chamada da funcao MenuDef() que contem aRotina
     				  
Private cCadastro := OemToAnsi(STR0024) //"Consignacao em Folha de Pagamento"

Private cArqDados := ""

Private aModelo	:= {}
Private aCores	:= { { "TRB->TRB_BANCO<>''" , 'BR_VERDE' } }

DBSELECTAREA('SRA')
AAREA := GetArea()

AADD( aModelo , { "1" , oEmToAnsi(STR0017) } ) // Cnab Padrao
AADD( aModelo , { "2" , oEmToAnsi(STR0018) } ) // Cnab Modelo 2
AADD( aModelo , { "3" , oEmToAnsi(STR0019) } ) // Sispag

AADD( aFields , { 'TRB_BANCO' , 'C',  03, 0 } )
AADD( aFields , { 'TRB_NOME'  , 'C',  20, 0 } )
AADD( aFields , { 'TRB_LAYOUT', 'C',  01, 0 } )
AADD( aFields , { 'TRB_CONFIG', 'C', 150, 0 } )
AADD( aFields , { 'TRB_POSCPF', 'C',  03, 0 } ) // Posicao CPF
AADD( aFields , { 'TRB_POSPAR', 'C',  03, 0 } ) // Posicao Parcela
AADD( aFields , { 'TRB_POSVAL', 'C',  03, 0 } ) // Posicao Valor da Parcela
AADD( aFields , { 'TRB_VERBA' , 'C',  03, 0 } ) // Verba para desconto em folha
AADD( aFields , { 'TRB_VERRES', 'C',  03, 0 } ) // Verba para desconto em rescisao
AADD( aFields , { 'TRB_REMRET', 'C',  03, 0 } ) // Remessa/Retorno
AADD( aFields , { 'TRB_TIPOPG', 'C',  03, 0 } ) // Tipo de Pagamento (Averbacao, Manutencao, Consignacao)
AADD( aFields , { 'TRB_QTCON' , 'C',  03, 0 } ) // Posicao Qtde Total Consignado (Parcelas)
AADD( aFields , { 'TRB_QTNCON', 'C',  03, 0 } ) // Posicao Qtde Total Nao Consignado (Parcelas)
AADD( aFields , { 'TRB_VLCON' , 'C',  03, 0 } ) // Posicao Valor Total Consignado
AADD( aFields , { 'TRB_VLNCON', 'C',  03, 0 } ) // Posicao Valor Total Nao Consignado

AADD( aFixe   , { STR0025 , 'TRB_BANCO' , 'C',  03, 0 , '!@' } )
AADD( aFixe   , { STR0026 , 'TRB_NOME'  , 'C',  20, 0 , '!@' } )
AADD( aFixe   , { STR0027 , 'TRB_LAYOUT', 'C',  01, 0 , '!@' } )
AADD( aFixe   , { STR0028 , 'TRB_CONFIG', 'C', 150, 0 , '!@' } )
AADD( aFixe   , { STR0055 , 'TRB_POSCPF', 'C',  03, 0 , '!@' } )
AADD( aFixe   , { STR0084 , 'TRB_POSPAR', 'C',  03, 0 , '!@' } )
AADD( aFixe   , { STR0029 , 'TRB_POSVAL', 'C',  03, 0 , '!@' } )
AADD( aFixe   , { STR0030 , 'TRB_VERBA' , 'C',  03, 0 , '!@' } )
AADD( aFixe   , { STR0141 , 'TRB_VERRES', 'C',  03, 0 , '!@' } )
AADD( aFixe   , { STR0146 , 'TRB_REMRET', 'C',  03, 0 , '!@' } )
AADD( aFixe   , { STR0147 , 'TRB_TIPOPG', 'C',  03, 0 , '!@' } )
AADD( aFixe   , { STR0150 , 'TRB_QTCON' , 'C',  03, 0 , '!@' } )
AADD( aFixe   , { STR0151 , 'TRB_QTNCON', 'C',  03, 0 , '!@' } )
AADD( aFixe   , { STR0152 , 'TRB_VLCON' , 'C',  03, 0 , '!@' } )
AADD( aFixe   , { STR0153 , 'TRB_VLNCON', 'C',  03, 0 , '!@' } )

If !File(cArqDbf)

	DbCreate(cArqDbf,aFields)        
	dbUseArea(.T.,__LocalDriver,cArqDbf,"TRB")	
		
Else
	
	// Monta o path do arquivo de acordo com Mp8Srv.ini
	cPath1 := GetPvProfString( GetEnvServer(),"RootPath","",GetAdv97() )
	cPath2 := GetPvProfString( GetEnvServer(),"StartPath","",GetAdv97() )
	cPath  := cPath1 + cPath2
	
	nPos  := At("\\",cPath)
	If nPos > 0
		cPath := SubStr(cPath,1,nPos-1) + SubStr(cPath,nPos+1)
	Endif
	If Right(cPath,1) != "\"
		cPath += "\"
	Endif

	MsOpenDbf(.T.,__LocalDriver,cArqDbf,"TRB", .T., .F.)
	If TRB->( Type("TRB_VERRES") ) == "U" .OR. ;
	   TRB->( Type("TRB_REMRET") ) == "U" .OR. ;
	   TRB->( Type("TRB_TIPOPG") ) == "U" .OR. ;
	   TRB->( Type("TRB_QTCON" ) ) == "U" .OR. ;
	   TRB->( Type("TRB_QTNCON") ) == "U" .OR. ;
	   TRB->( Type("TRB_VLCON" ) ) == "U" .OR. ;
	   TRB->( Type("TRB_VLNCON") ) == "U"
	
		TRB->( DbCloseArea() )
		
		cArqBkp := RetArq(cDriver,cArquivo+".#DB",.F.)

		FErase(cArqBkp)

		FRename(cPath+cArqDbf,cPath+cArqBkp)

		FErase(cArqNtx)
			
		// Cria o novo arquivo
		DbCreate(cArqDbf,aFields)        
			
		// Abre o novo arquivo e faz append do backup
		MsOpenDbf(.T.,__LocalDriver,cArqDbf,"TRB",.T.,.F.)
		DbSelectArea("TRB")
		MyAppend("TRB",cArqBkp)
			    
	Endif	
	
Endif
                     
If !File( cArqNtx )
	IndRegua( "TRB", cArqNtx, cIndCond,,, STR0048 )  //"Aguarde"
Else 
	Set Index To (cArqNtx)
Endif

mBrowse( 6 , 1 , 22 , 75 , 'TRB' , aFixe , 'TRB_BANCO' ,,, 2 , aCores )

TRB->( DbCloseArea() )

RestArea( aArea )
	
Return


/*                                                                            
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ fManutTRB    º Autor ³ Kelly Soares          ³  06/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Inclusao e alteracao de registro na tabela rhlayout.dbf    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEM700                                          		  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fManutTRB(cAlias,nReg,nOpcx) 
                  
Local aArea 	:= GetArea()
	
Local oDlg
Local oMain
Local oGroup
Local oLayout       
Local oVerba
Local oVerbaRes
Local oBtn	
Local nX

Local nOpca		:= 0	  
Local nPos1		:= 0
Local lAppend	:= .F.
Local aCombo	:= {}
Local bSet15 	:= {|| }
Local bSet24	:= {|| }
	
Local cTitulo	:= If( nOpcx = 1 , STR0031 , If( nOpcx = 2 , STR0032 , STR0033 ) )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaração de arrays para dimensionar tela		         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}	
Local aGDCoord		:= {}

Private aVerbas := {}
	
Private cBanco		:= space(003)
Private cNome		:= space(025)
Private cLayout		:= space(001)
Private cArqConf	:= space(150)
Private cPosCPF		:= space(003)
Private cPosPar		:= space(003)
Private cPosVal		:= space(003)
Private cPosCod		:= space(003)
Private cPosPag		:= space(003)
Private cVerba		:= space(003)
Private cDVerba		:= space(050)
Private cVerbaRes	:= space(003)
Private cDVerbaRes	:= space(050)
Private cQtdeCon	:= space(003)
Private cQtdeNCon	:= space(003)
Private cValorCon	:= space(003)
Private cValorNCon	:= space(003)

SRV->( DbSelectArea("SRV") )
SRV->( DbSetOrder(1) )
SRV->( DbGoTop() )

While !SRV->( Eof() )
	aAdd( aVerbas , { SRV->RV_COD , SRV->RV_DESC } )
	SRV->( DbSkip() )
Enddo

For nX := 1 to len(aModelo)
	aAdd( aCombo , aModelo[nX,1] + "=" + aModelo[nX,2] )
Next nX   

If nOpcx = 2
	cBanco	 	:= TRB->TRB_BANCO
	cNome	 	:= TRB->TRB_NOME
	cArqConf 	:= TRB->TRB_CONFIG
	cPosCPF	 	:= TRB->TRB_POSCPF
	cPosPar	 	:= TRB->TRB_POSPAR
	cPosVal	 	:= TRB->TRB_POSVAL
	cPosCod	 	:= TRB->TRB_REMRET
	cPosPag	 	:= TRB->TRB_TIPOPG
	cVerba	 	:= TRB->TRB_VERBA
	cVerbaRes 	:= TRB->TRB_VERRES
	cQtdeCon 	:= TRB->TRB_QTCON
	cQtdeNCon 	:= TRB->TRB_QTNCON
	cValorCon 	:= TRB->TRB_VLCON
	cValorNCon 	:= TRB->TRB_VLNCON
	fSelVerba(@cVerba,@cDVerba,1)
	fSelVerba(@cVerbaRes,@cDVerbaRes,1)
Endif

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta as Dimensoes dos Objetos         					   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
aAdvSize		:= MsAdvSize(,.T.,370)
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 }					 
aAdd( aObjCoords , { 000 , 035 , .T. , .F. } )						 
aAdd( aObjCoords , { 000 , 035 , .T. , .F. } )						 
aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
aObjSize	:= MsObjSize( aInfoAdvSize , aObjCoords )	
//aGdCoord	:= { (aObjSize[1,1]+3), (aObjSize[1,2]+10), (((aObjSize[1,3])/100)*68), (((aObjSize[1,4])/100)*78) }	//1,3 Vertical /1,4 Horizontal

DEFINE MSDIALOG oDlg TITLE cTitulo FROM aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMain PIXEL
	
	//@ aObjSize[1,1]+5,aObjSize[1,2]+5 GROUP oGroup TO aObjSize[1,3]-5,aObjSize[1,4]-5 PROMPT "" OF oDlg PIXEL

	@ aObjSize[1,1]+5, aObjSize[1,4]*0.02  Say OemToAnsi(STR0025)+":"		PIXEL 
	@ aObjSize[1,1]+3,(aObjSize[1,4]*0.02)+20  MSGET cBanco		SIZE 20,10		PIXEL

	@ aObjSize[1,1]+5, aObjSize[1,4]*0.20  Say OemToAnsi(STR0026)+":"		PIXEL 
	@ aObjSize[1,1]+3,(aObjSize[1,4]*0.20)+20  MSGET cNome			SIZE 75,10	PIXEL

	@ aObjSize[1,1]+5, aObjSize[1,4]*0.55  Say OemToAnsi(STR0027)+":"		PIXEL 
	@ aObjSize[1,1]+3, (aObjSize[1,4]*0.55)+23 MSCOMBOBOX oLayout	VAR cLayout	ITEMS aCombo SIZE 55,10 OF oDlg PIXEL										   
	If nOpcx = 2
		nPos1 := Ascan( aCombo , { |x| Left(x,1) = TRB->TRB_LAYOUT } )
		If nPos1 > 0
			oLayout:nAt := nPos1
		Endif	
	Endif
    
	@ aObjSize[1,1]+23, aObjSize[1,4]*0.02  Say OemToAnsi(STR0028)+":"				PIXEL 
	@ aObjSize[1,1]+21,(aObjSize[1,4]*0.02)+69  MSGET cArqConf			   SIZE 155,10	PIXEL
	@ aObjSize[1,1]+22,(aObjSize[1,4]*0.02)+224  BUTTON "..." 				   SIZE 12,10   ACTION ( fGetArqDados(@cArqConf) ) PIXEL
  
	// ----- Verbas para desconto -----
	@ aObjSize[2,1], aObjSize[2,4]*0.02 GROUP oGroup TO  aObjSize[2,3], aObjSize[2,4]*0.99 PROMPT oEmToAnsi(STR0142) OF oDlg PIXEL 
   
	// FOLHA
	@ aObjSize[2,1]+9, aObjSize[2,4]*0.04  Say OemToAnsi(STR0143)				PIXEL
	@ aObjSize[2,1]+7, (aObjSize[2,4]*0.04)+30  MSGET cVerba		SIZE 30,7	PIXEL ;
			  ON CHANGE ( fSelVerba(@cVerba,@cDVerba,1) )	
	@((aObjSize[2,1]+7)*2), (aObjSize[2,4]*0.04)+143  BTNBMP oBtn RESOURCE "pesquisa"		SIZE 025,025	OF oDlg PIXEL ACTION fSelVerba(@cVerba,@cDVerba,2)
	@aObjSize[2,1]+7, (aObjSize[2,4]*0.04)+80  MSGET oVerba		VAR cDVerba		   	SIZE 115,007	OF oDlg PIXEL WHEN .F.

	// RESCISAO
	@ aObjSize[2,1]+23, aObjSize[2,4]*0.04  Say OemToAnsi(STR0144)+":"			PIXEL
	@ aObjSize[2,1]+21, (aObjSize[2,4]*0.04)+30  MSGET cVerbaRes	SIZE 30,7	PIXEL ;
			  ON CHANGE ( fSelVerba(@cVerbaRes,@cDVerbaRes,1) )	
	@ ((aObjSize[2,1]+21)*2), (aObjSize[2,4]*0.04)+143  BTNBMP oBtn RESOURCE "pesquisa"		SIZE 025,025	OF oDlg PIXEL ACTION fSelVerba(@cVerbaRes,@cDVerbaRes,2)
	@ aObjSize[2,1]+21, (aObjSize[2,4]*0.04)+80  MSGET oVerbaRes		VAR cDVerbaRes	   	SIZE 115,007	OF oDlg PIXEL WHEN .F.
   
	// ----- Posicoes no Layout -----
	@ aObjSize[3,1], aObjSize[3,4]*0.02 GROUP oGroup TO aObjSize[3,3]-10, aObjSize[3,4]*0.99 PROMPT oEmToAnsi(STR0056) OF oDlg PIXEL
  
	// REMESSA/RETORNO
	@ aObjSize[3,1]+10, aObjSize[3,4]*0.04  Say OemToAnsi(STR0148)+":"		PIXEL 
	@ aObjSize[3,1]+10, (aObjSize[3,4]*0.04)+25  MSGET cPosCod				SIZE 40,7	PIXEL
    
	// TIPO PAGTO
	@ aObjSize[3,1]+10, aObjSize[3,4]*0.30  Say OemToAnsi(STR0149)+":"		PIXEL 
	@ aObjSize[3,1]+10, (aObjSize[3,4]*0.30)+23  MSGET cPosPag				SIZE 40,7	PIXEL

	// CPF
	@ aObjSize[3,1]+10, aObjSize[3,4]*0.60  Say OemToAnsi(STR0057)+":"		PIXEL
	@ aObjSize[3,1]+10, (aObjSize[3,4]*0.60)+15  MSGET cPosCPF				SIZE 40,7	PIXEL

	// ----- Parcela(s) -------------
	@ aObjSize[3,1]+25, aObjSize[3,4]*0.04 GROUP oGroup TO aObjSize[3,1]+53,aObjSize[3,4]*0.97 PROMPT oEmToAnsi(STR0154) OF oDlg PIXEL
  
	// NUMERO
	@ aObjSize[3,1]+35, aObjSize[3,4]*0.06  Say OemToAnsi(STR0155)+":"		PIXEL 
	@ aObjSize[3,1]+35, (aObjSize[3,4]*0.06)+25  MSGET cPosPar				SIZE 35,7	PIXEL

	// QTDE CONSIG.
	@ aObjSize[3,1]+35, aObjSize[3,4]*0.30  Say OemToAnsi(STR0150)+":"		PIXEL 
	@ aObjSize[3,1]+35, (aObjSize[3,4]*0.30)+40  MSGET cQtdeCon			SIZE 35,7	PIXEL

	// QTDE NAO CONSIG.
	@ aObjSize[3,1]+35, aObjSize[3,4]*0.60  Say OemToAnsi(STR0151)+":"		PIXEL 
	@ aObjSize[3,1]+35, (aObjSize[3,4]*0.60)+40  MSGET cQtdeNCon			SIZE 35,7	PIXEL
  
	// ----- Valor(es) --------------
	@ aObjSize[3,1]+58, aObjSize[3,4]*0.04 GROUP oGroup TO aObjSize[3,1]+86,aObjSize[3,4]*0.97 PROMPT oEmToAnsi(STR0158) OF oDlg PIXEL
 
	// VALOR
	@ aObjSize[3,1]+68, aObjSize[3,4]*0.06  Say OemToAnsi(STR0058)+":"				PIXEL 
	@ aObjSize[3,1]+68, (aObjSize[3,4]*0.06)+25  MSGET cPosVal				   SIZE 35,7	PIXEL

	// TOTAL CONSIG.
	@ aObjSize[3,1]+68, aObjSize[3,4]*0.30  Say OemToAnsi(STR0152)+":"				PIXEL 
	@ aObjSize[3,1]+68, (aObjSize[3,4]*0.30)+40  MSGET cValorCon			   SIZE 35,7	PIXEL

	// TOTAL NAO CONSIG.
	@ aObjSize[3,1]+68, aObjSize[3,4]*0.60  Say OemToAnsi(STR0153)+":"				PIXEL 
	@ aObjSize[3,1]+68, (aObjSize[3,4]*0.60)+40  MSGET cValorNCon			   SIZE 35,7	PIXEL
	
    bSet15 := {|| If (fTRBTudoOk(cAlias,nReg,nOpcx),oDlg:End(),)}
    bSet24 := {|| oDlg:End()}   
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, bSet15, bSet24, Nil, Nil) CENTERED

RestArea(aArea)	
Return


/*                                                                            
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ fTRBTudoOk   º Autor ³ Kelly Soares          ³  09/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Checa os dados informados e grava na tabela.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEM700                                          		  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fTRBTudoOk(cAlias,nReg,nOpcx)  

Local lOk  := .T.         
Local cMsg := ""


	If Empty(AllTrim(cBanco))
		cMsg := STR0025                                          	
	ELseif Empty(AllTrim(cNome))
		cMsg := STR0026
	ELseif Empty(AllTrim(cArqConf))
		cMsg := STR0028
	ELseif Empty(AllTrim(cPosCPF))
		cMsg := STR0055
	ELseif Empty(AllTrim(cPosVal))
		cMsg := STR0029
	ELseif Empty(AllTrim(cVerba))
		cMsg := STR0145
	Endif

	If !( cMsg == '' )

		lOk := .F.
		Alert(oEmToAnsi(STR0049)+oEmToAnsi(cMsg))

	Else

		lAppEnd := If (nOpcx == 1,.T.,.F.)
		RecLock(cAlias,lAppEnd)
	
		TRB->TRB_BANCO	:= cBanco
		TRB->TRB_NOME	:= cNome
		TRB->TRB_LAYOUT	:= cLayout
		TRB->TRB_CONFIG	:= cArqConf
		TRB->TRB_POSCPF	:= StrZero(Val(cPosCPF),3)
		TRB->TRB_POSPAR	:= StrZero(Val(cPosPar),3)
		TRB->TRB_POSVAL	:= StrZero(Val(cPosVal),3)
		TRB->TRB_REMRET	:= StrZero(Val(cPosCod),3)
		TRB->TRB_TIPOPG	:= StrZero(Val(cPosPag),3)
		TRB->TRB_VERBA	:= cVerba
		TRB->TRB_VERRES	:= cVerbaRes
		TRB->TRB_QTCON	:= cQtdeCon
		TRB->TRB_QTNCON	:= cQtdeNCon
		TRB->TRB_VLCON	:= cValorCon
		TRB->TRB_VLNCON	:= cValorNCon
	
		MsUnlock()
		
	Endif

Return lOk

/*                                                                            
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ fSelVerba    º Autor ³ Kelly Soares          ³  06/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Dialogo para escolha da verba.                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEM700                                          		  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fSelVerba(cCodigo		,;	// Codigo da Verba
						  cDescricao	,;	// Descricao da Verba
						  nTipo)			// 1 = Digitacao, 2 = Dialogo para escolha
Local oDlg
Local oFont1
Local oLbx
Local cLbx
Local oBtn1
Local oBtn2
Local bSet15
Local bSet24 

Local nX
Local nPos	  := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaração de arrays para dimensionar tela		         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}
Local aGDCoord		:= {}

If nTipo = 1

	nPos := Ascan( aVerbas , { |x| x[1] == AllTrim(cCodigo) } )	
	If nPos > 0
		cDescricao := aVerbas[nPos,2]	
	Else
		cDescricao := ""		
	Endif

Else
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta as Dimensoes dos Objetos         					   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	aAdvSize		:= MsAdvSize()
	aAdvSize[5]	:=	(aAdvSize[5]/100) * 60	//horizontal
	aAdvSize[6]	:=  (aAdvSize[6]/100) * 60	//Vertical
	aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 }					 
	aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
	aObjSize	:= MsObjSize( aInfoAdvSize , aObjCoords )
	aGdCoord	:= { (aObjSize[1,1]+3), (aObjSize[1,2]+5), (((aObjSize[1,3])/100)*50), (((aObjSize[1,4])/100)*58) }	//1,3 Vertical /1,4 Horizontal
	
	
	DEFINE FONT oFont1  NAME "Arial"        SIZE 7,16 BOLD
	
	DEFINE MSDIALOG oDlg FROM aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] TITLE OemToAnsi(STR0043) PIXEL 
		
	// ----- Verbas para desconto -----
	@ aGdCoord[1],aGdCoord[2] GROUP oGroup TO aGdCoord[3],aGdCoord[4] PROMPT oEmToAnsi(STR0044) OF oDlg PIXEL

	@ aGdCoord[1]+10,aGdCoord[2]+10 LISTBOX oLbx VAR cLbx FIELDS HEADER	oEmToAnsi(STR0045), oEmToAnsi(STR0046) ;
		ON DBLCLICK ( cCodigo := aVerbas[oLbx:nAt,1] , cDescricao := aVerbas[oLbx:nAt,2] , oDlg:End() );
		SIZE (aGdCoord[4]- aGdCoord[2])-20,(aGdCoord[3]-aGdCoord[1])-20 OF oDlg PIXEL
	 		oLbx:SetArray(aVerbas)
			oLbx:LHSCROLL := .F.
			oLbx:LVSCROLL := .T.						
	
			// Posiciona o listbox na verba atual 
			For nX := 1 to len(aVerbas)
				If aVerbas[nX,1] == AllTrim(cCodigo)
					oLbx:nAt := nX   
					nX := len(aVerbas)
				Endif
			Next nX
	
			oLbx:bLine := { || { aVerbas[oLbx:nAt,1] , aVerbas[oLbx:nAt,2] } }
	
	bSet15 := {|| cCodigo := aVerbas[oLbx:nAt,1] , cDescricao := aVerbas[oLbx:nAt,2] , oDlg:End()}
	bSet24 := {|| oDlg:End()}
		
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, bSet15, bSet24, Nil, Nil) CENTERED
Endif

Return


/*                                                                            
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ fExcTRB      º Autor ³ Kelly Soares          ³  06/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exclui um registro da tabela rhlayout.dbf                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEM700                                          		  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fExcTRB(cAlias,nReg,nOpcx)
                                
IF MsgYesNo( STR0047 ) //"Confirma a exclusao deste item?"

	RecLock(cAlias,.F.)
	dbDelete()
	MsUnlock()

Endif

Return

                                
                  
/*                                                                            
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ fChamaProc   º Autor ³ Kelly Soares          ³  05/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Permite selecionar um arquivo de retorno a ser processado. º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEM700                                          		  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fChamaProc(cAlias,nReg,nOpcx)

cBanco		:= 	TRB->TRB_BANCO
cNome		:= 	TRB->TRB_NOME
nLayout		:= 	Val(TRB->TRB_LAYOUT)
cArqConf	:= 	TRB->TRB_CONFIG
cRemRet		:= 	TRB->TRB_REMRET
cTipoPag	:= 	TRB->TRB_TIPOPG
cCPF 		:= 	TRB->TRB_POSCPF
cParcela	:= 	TRB->TRB_POSPAR
cValor		:= 	TRB->TRB_POSVAL
cVerba		:= 	TRB->TRB_VERBA
cConsQtd	:= 	TRB->TRB_QTCON
cNConsQtd	:= 	TRB->TRB_QTNCON
cConsVal	:= 	TRB->TRB_VLCON
cNConsVal	:= 	TRB->TRB_VLNCON

If fGetArqDados(@cArqDados)
	Processa( { |lEnd| GPM700Processa( nOpcx , nLayout , cArqConf ) , STR0001 } )
Endif

Return
                         

/*                                                                            
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Gpm700processa  º Autor ³ Kelly Soares       ³  05/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Monta a tela com as informacoes do arquivo de dados.       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEM700                                          		  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Gpm700processa(nOpcx,nModelo,cArqConfig)

Local aArea			:= GetArea()
Local aSvKeys		:= GetKeys()

Local bSet15
Local bSet24

Local nLidos := 0
Local nHdlCampos
Local nHdlDados
Local nHdlSaida
Local nTam
Local nDec   
Local nTamLinha
Local nX, nY
Local nComeco
Local nPos
Local nCont 		:= 0
Local nMaxLin		:= 0
Local cFile
Local cUsado		:= ""
Local cAlerta		:= ""
Local cNovoValor	:= ""
Local cResto		:= ""
Local lFirst  
Local cRepasse      := ""
Local cConteudo     := ""

// -- variaveis para modelo SISPAG --------------
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ A - Header Arquivo       ³ 
	//³ B - Header  Lote         ³
	//³ D - Trailer Lote         ³
	//³ F - Trailer Arquivo      ³
	//³ G - Segmento I           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cHeadArq  	:= "A"
Local cTraiArq  	:= "F"
Local cHeadLote 	:= "B"
Local cTraiLote 	:= "D"
Local cDetaG    	:= "G"  

Local nHdArq		:=0
Local nHdLt			:=0
Local nTrArq		:=0
Local nTrLt			:=0

// ----------------------------------------------

// -- variaveis para modelo CNAB 2 --------------
Local aHeader2		:= {}
Local aDetalhe2		:= {}
Local aTrailler2	:= {}
Local nTrailler		:= 0
Local nTag2			:= 0
// ----------------------------------------------

Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjCoords 	:= {}
Local aObjSize		:= {}

Local aRegs	   		:= {}

Local cHelp			:= ""
Local aHelp			:= {}
Local aHelpI		:= {}
Local aHelpE		:= {}

Local aHelp1 		:= {}
Local aHelp1I		:= {}
Local aHelp1E		:= {}

Local aHelp2 		:= {}
Local aHelp2I		:= {}
Local aHelp2E		:= {}

Local aHelpPg 		:= {}
Local aHelpPgI		:= {}
Local aHelpPgE		:= {}

Local aHelpDes		:= {}
Local aHelpDesI		:= {}
Local aHelpDesE		:= {}

Local aHelpCodP		:= {}	
Local aHelpCodE		:= {}	
Local aHelpCodI		:= {}	

Local aHelpTipP		:= {}	
Local aHelpTipE		:= {}	
Local aHelpTipI		:= {}	

Local aHelpVlrP		:= {}	
Local aHelpVlrE		:= {}	
Local aHelpVlrI		:= {}	

Local nObjX 	:= 0
Local bObjY 	:= {|n|( ( aObjSize[1,4]/100*n ) + 6 )}
Local aSizes 	:= {}
	
Private cPerg		:= ""
// -- Arrays que armazenam Header e Trailler ----
Private aHDArq		:= {}
Private aTRArq		:= {}            
Private	aHdLt		:= {}
Private	aTrlt		:= {}
Private aArqConfig  := {}

// ----------------------------------------------

// -- variaveis para opcao 5 = Gerar Remessa ----
Private cX1Semana	:= ""
Private cArqSaida	:= ""
Private cPergRem	:= ""
Private cPergPag	:= ""     
Private nConsVlr    := 1
Private lHeader     := .F.
Private lDetalhe    := .F.
Private lTrailler   := .F.
Private lExeFormOk	:= .T.	// Interrompe processamento se GP700ALT() modificar esta VAR para .F. indicando erro na formula do arquivo

// ----------------------------------------------
Private oGet
Private oLbxArq
Private cLbxArq
Private oCor
Private oOk 		:= LoadBitmap( GetResources(), "LBOK" )
Private oNo 		:= LoadBitmap( GetResources(), "LBNO" )

Private cFormato	:= ""
Private cChave		:= ""
Private cExibe		:= ""
Private nCpCPF		:= 0
Private nCpPAR		:= 0
Private nCpVAL		:= 0
Private nCpCOD		:= 0
Private nOrdCOD		:= 0
Private nTamCOD		:= 0
Private nCpPAG		:= 0
Private nOrdPAG		:= 0
Private nTamPAG		:= 0
Private nCpQTD		:= 0
Private nTamQTD		:= 0
Private nCpQTDN		:= 0
Private nTamQTDN	:= 0
Private nCpVLR		:= 0
Private nTamVLR		:= 0
Private nDecVLR		:= 0
Private nCpVLRN		:= 0
Private nTamVLRN	:= 0
Private nDecVLRN	:= 0
Private nUsado		:= 0 
Private nIndSRA		:= 0
Private aCols 		:= {}
Private aColsAux	:= {}
Private aColsTudo	:= {}
Private aHeader		:= {}
Private aList 		:= {}
Private aHead 		:= {}
Private nCpoRepass	:= 0

Private cFilDesc	:= ""
Private cMatDesc	:= ""
Private nValParcela := 0
Private nValCalc    := 0
Private nQtConsig	:= 0
Private nQtNConsig	:= 0
Private nQTdParc	:= 0
Private nVlConsig	:= 0
Private nVlNConsig	:= 0
Private nTipoLay	:= nModelo

Private oBtnRep
Private oBtnNRep
Private oBtnTodos
Private oBtnParcial
Private oBtnDetalhe

Private oAzul 		:= LoadBitmap( GetResources(), "BR_AZUL" )
Private oVerde 		:= LoadBitmap( GetResources(), "BR_VERDE" )
Private oVermelho	:= LoadBitmap( GetResources(), "BR_VERMELHO" )

Private aRotina     := { { "chamada","Ft320Work",0,4} }
             
DelGroupSx1()

cPerg := "GP700A"

aHelp := {	"Informe se os emprestimos serao importados " ,;
			"nos lactos mensais ou nos lactos futuros. "   }					

aHelpE:= {	"Informe si los prestamos se importaran en ",;
			"los registros mensuales o en los registros",;
			" futuros."                                   }           

aHelpI:= {	"Indicate whether loans are imported to " ,;
            "montly entries or future ones. "    }					



aHelp1 := {"Informe se o lacto, caso ja exista, sera"    ,;
            " substituido ou  acrescido nos lactos."      }						

aHelp1E:= {"Si ya existiera el registro, informe si "  , ;
 			"se sustituira o  aumentara en los      "  , ; 
 			"registros. "                      }					

aHelp1I := {"Indicate whether an entry, if it exists, "   ,; 
			"will be  replaced or added to the entries."  }                                                                         



aHelp2 := {"Informe se o valor importado sera o valor "  ,;
            "das parcelas ou o valor total."              }						

aHelp2E:= {"Informe si el valor importado sera el "     ,;
 		   "valor de las cuotas o el valor total."       }						

aHelp2I:= {"Indicate whether the imported value is the ",;
           "installment value or the grand total one."  } 


aHelpPg := {"Informe a Data que sera usada para o"     ,;
            "Pagamento da Folha."                     }

aHelpPgE := {"Digite la fecha que sera usada para el "  ,;
             "pago de la planilla de haberes.       "   }						

aHelpPgI := {"Enter the Date to be used for the "       ,;
             " Payroll Payment.                 "        }						
                    
                                      

aHelpDes := {"Informe o Nome do Arquivo que sera "      ,; 
             "utilizado para Saida dos dados "          ,; 
             "configurados no  Sispag. "                 }
                                                  
aHelpDesE := {"Digite el nombre del archivo que sera "  ,;
             "utilizado para la salida de los datos "   ,;
             "configurados en el Sispag."                }						

aHelpDesI := {"Inform the name of the file that will "  ,;
              "be used for the outflow of the data "    ,;
              "set in the Sispag."                       }						


aHelpCodP := {"Selecione o codigo fornecido pelo         " ,;
			   "banco para definir se o arquivo a ser    " ,;
			   "gerado é de remessa ou de retorno.       " ,;
			   "Ex: 1 - Remessa,  2 - Retorno 		     "  }

aHelpCodE := {"Seleccione el codigo informado por el     ",;
              "banco para definir si el archivo que      ",;
              "se generara es de envio o de devolucion.  ",;
              "Ej: 1 - Envio,  2 - Devolucion            " }

aHelpCodI := {"Select the code provided by the bank ",;
              "in order to define if the file to be ",;
              "generated must be remittance or return.",;     
              "Ex: 1 - Remittance,  2 - Return   "  }



aHelpTipP := {"Informe o codigo fornecido pelo         " ,;
			   "banco para definir o tipo de pagamento " ,;
			   "a que se refere o arquivo a ser gerado." ,; 
			   "Ex: 09 - Averbacao da consignacao;     " ,;
			   "11 - Manutencao da consignação;  	   " ,;
		       "12 - Consignacao das  parcelas         "  }


aHelpTipE := {"Informe el codigo informado por el banco ",;
			  "para definir el tipo de pago al cual "    ,;
			  "se refiere el archivo que se generara. "  ,; 
			  "Ej: 09 - Declaracion de consignacion.  "  ,;
              "11 - Mantenimiento de la consignacion. "  ,;
              "12 - Consignacion de las cuotas.       "  ,}


aHelpTipI := {"Select the code provided by the bank "   ,; 
              "in order to define the type of payment," ,;
              "the file to be generated, refers to.   " ,; 
              "Ex: 09 – Consignment annotation;   "     ,;
              "11 - Consignment maintenance;      "     ,;           
              "12 - Installments consignment.     "     }



aHelpVlrP := {"Informe NAO para DESCONSIDERAR valor calcu- " ,;
			  "lado MAIOR que valor da PARCELA; e SIM para " ,;
			   "avaliar, se deseja considerar para remessa    " ,;
			   "o valor da parcela "  }                    
			   
aHelpVlrE := {"Informe NO para NO CONSIDERAR el valor ",;
              "calculado SUPERIOR al valor de la CUOTA ",; 
              "y SI para evaluar si desea considerar" ,;
              " para el envio el valor de la cuota. " }

aHelpVlrI := {"Enter NO to not consider calculated value ",;
              "higher than installment value; and YES ",;
              "to evaluate, if you wish to consider it" ,;
              "to referral the installment value "       }
              
aHelpRegra:={'Informe "1=Folha" para que o desconto seja efetuado na Folha de Pagamento.',;
			   'Informe "2=Férias", para que o desconto seja efetuado nas Férias.'}

PutSX1Help("P"+cHelp, aHelp    ,   aHelpI,    aHelpE ) 	
PutSX1Help("P"+cHelp, aHelp1   ,  aHelp1I,   aHelp1E )	
PutSX1Help("P"+cHelp, aHelp2   ,  aHelp2I,   aHelp2E )	
PutSX1Help("P"+cHelp, aHelpPg  , aHelpPgI,  aHelpPgE )	
PutSX1Help("P"+cHelp, aHelpDes ,aHelpDesI, aHelpDesE )	                               
PutSX1Help("P"+cHelp, aHelpCodP,aHelpCodE, aHelpCodI )	                               
PutSX1Help("P"+cHelp, aHelpTipP,aHelpTipE, aHelpTipI )	                               
PutSX1Help("P"+cHelp, aHelpVlrP,aHelpVlrE, aHelpVlrI )	                               


/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³             Grupo   Ordem    Perg.Port.                  Perg.Esp.                        Perg.Ingles                       Variavel     Tipo   Tamanho Decimal Presel  GSC    Valid               Var01           Def01                  DefSPA1    	               DefEng1  	          Cnt01    Var02    Def02                 DefSpa2                    DefEng2	  		Cnt02      Var03    Def03          DefSpa3         DefEng3          Cnt03    Var04    Def04    DefSpa4    DefEng4     Cnt04 	    Var05     Def05     DefSpa5     DefEng5     Cnt05  	  XF3      GrgSxg     cPyme    aHelpPor    aHelpEng	   aHelpSpa      cHelp             ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ */
Aadd( aRegs,{ cPerg ,  '01'  , "Data  de Pagamento?", "¿Fecha Pago             ?", "Payment Date               ?", "mv_ch0" ,   "D" ,    8  ,   0   ,   0   , "G" , " "                 , "mv_par01" ,   " "               ,    " "       	  		  ,    " "                ,   " "   ,  " "  ,   " "                ,   " "    				  ,   " "  	  		   ,   " "   ,  " "  ,  " "         ,  " "  	    ,  " "   		 ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   ,  " "    ,   " "   ,   "S"   ,  aHelpPg   ,  aHelpPgI  ,  aHelpPgE  , " "           } )
Aadd( aRegs,{ cPerg ,  '02'  , "Semana            ?", "¿Semana                 ?", "Week                       ?", "mv_ch1" ,   "C" ,    2  ,   0   ,   0   , "G" , " "                 , "mv_par02" ,   " "               ,    " "           		  ,    " "                ,   " "   ,  " "  ,   " "                ,   " "    				  ,   " "  	  		   ,   " "   ,  " "  ,  " "         ,  " "     	    ,  " "   		 ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   ,  " "    ,   " "   ,   "S"   ,    {}      ,    {}      ,    {}      , ".RHSEMAN."   } )
Aadd( aRegs,{ cPerg ,  '03'  , "Lacto  Destino    ?", "¿Asientos  Destino      ?", "Destiny                    ?", "mv_ch2" ,   "N" ,    1  ,   0   ,   0   , "C" , " "                 , "mv_par03" ,   "Lanctos Mensais" ,    "Asientos Mensuales"   ,   "Monthly Entries"   ,   ""	,	""  ,   "Lanctos Futuros"  ,   "Asientos Futuros"  	  ,   "Future Entries" ,   ""    ,  " "  ,  " "         ,  " "  	    ,  " "   		 ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   ,  " "    ,   " "   ,   "S"   ,  aHelp     ,  aHelpI    ,  aHelpE    , " "           } )
Aadd( aRegs,{ cPerg ,  '04'  , "Lacto ja Existente?", "¿Asientos  Ya Existentes?", "Entries Already Existents  ?", "mv_ch3" ,   "N" ,    1  ,   0   ,   0   , "C" , " "                 , "mv_par04" ,   "Substitui"       ,    "Sustitucion" 		  ,    "Replacement"      ,   " "   ,  " "  ,   "Adiciona"         ,   "Agrega "     		  ,   "It Adds "	   ,   " "   ,  " "  ,  "Despreza"  ,  "Despreza"  ,  "Despreza"     ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   ,  " "    ,   " "   ,   "S"   ,  aHelp1    ,  aHelp1I   ,  aHelp1E   , " "           } )
Aadd( aRegs,{ cPerg ,  '05'  , "Situacoes         ?", "¿Situaciones            ?", "Situations                 ?", "mv_ch4" ,   "C" ,    5  ,   0   ,   0   , "G" , "fSituacao"         , "mv_par05" ,   " "               ,    " "           		  ,    " "     	          ,   " "   ,  " "  ,   " "                ,   " "        			  ,   " "  		 	   ,   " "   ,  " "  ,  " "         ,  " "   	    ,  " "   		 ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   ,  " "    ,   " "   ,   "S"   ,    {}      ,    {}      ,    {}      , ".RHSITUA."   } )
Aadd( aRegs,{ cPerg ,  '06'  , "Tipo  de Valor    ?", "¿Tipo  de Valor         ?", "Type Value                 ?", "mv_ch5" ,   "N" ,    1  ,   0   ,   0   , "C" , ""                  , "mv_par06" ,   "Parcela"         ,    "Parcela"     		  ,    "Intallm "         ,   " "   ,  " "  ,   "Total"            ,   "Total"  			  	,   "Total"    	   ,   " "   ,  " "  ,  " "         ,  " "  		,  " "   	 	 ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   ,  " "    ,   " "   ,   "S"   ,  aHelp2    ,  aHelp2I   ,  aHelp2E   , " "           } )
Aadd( aRegs,{ cPerg ,  '07'  , "Regra p/ Desconto ?", "¿Reg. Descuen           ?", "Discount Rul               ?", "mv_ch6" ,   "N" ,    1  ,   0   ,   0   , "C" , ""                  , "mv_par07" ,   "Folha"         ,    "Folha"     		  ,    "Folha "         ,   " "   ,  " "  ,   "Férias"         ,   "Férias"  			,   "Férias"    	   ,   " "   ,  " "  ,  " "         ,  " "  		,  " "   	 	 ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   ,  " "    ,   " "   ,   "S"   ,  aHelpRegra    ,  {}   ,  {}   , " "           } )

ValidPerg(aRegs,cPerg,.F.)			//-- Inclui Pergunta 

cPerg := "GP700B"
aRegs := {}

Aadd( aRegs,{ cPerg ,  '01'  , "Semana                    ? " , "¿Semana                    ? " , "Week                       ?" , "mv_ch1" ,   "C" ,    2  ,   0   ,   0   , "G" , " "                   , "mv_par01"  ,   " "               ,    " " 			     ,    " "  				 ,   " "     ,  " "  ,   " "                ,   " "   				,   " "   			 ,   " "   ,  " "   ,  " "         ,  " "     	 ,   " "   			,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   ,  " "    ,   " "   ,   "S"   ,   {}      ,   {}       ,    {}           ,    ".RHSEMAN." } )
Aadd( aRegs,{ cPerg ,  '02'  , "Arquivo  de Saida         ? " , "¿Arcuivo  de Salida        ? " , "Exit File                  ?" , "mv_ch2" ,   "C" ,   99  ,   0   ,   0   , "G" , "NaoVazio()"          , "mv_par02"  ,   " "               ,    " "   			 ,    " "  				 ,   " "     ,  " "  ,   " "                ,   " "   				,   " "   			 ,   " "   ,  " "   ,  " "         ,  " "   	 ,   " "   			,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   ,  " "    ,   " "   ,   "S"   ,  aHelpDes ,  aHelpDesI ,  aHelpDesE      ,    " "     } )
Aadd( aRegs,{ cPerg ,  '03'  , "Codigo  de Remessa        ? " , "¿Codigo  de Remesa         ? " , "Remittance Code            ?" , "mv_ch3" ,   "C" ,    5  ,   0   ,   0   , "G" , " "                   , "mv_par03"  ,   " "               ,    " "   			 ,    " "   			 ,   " "     ,  " "  ,   " "                ,   " "   				,   " "   			 ,   " "   ,  " "   ,  " "         ,  " "   	 ,   " "   			,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   ,  " "    ,   " "   ,   "S"   ,  aHelpCodP , aHelpCodI ,  aHelpCodE      ,    " "     } )
Aadd( aRegs,{ cPerg ,  '04'  , "Tipo  de Pagto            ? " , "¿Tipo  de Pago             ? " , "Type Payment               ?" , "mv_ch4" ,   "C" ,    5  ,   0   ,   0   , "G" , " "			          , "mv_par04"  ,   " "               ,    " "   			 ,    " "  				 ,   " "     ,  " "  ,   " "                ,   " "   				,   " "   			 ,   " "   ,  " "   ,  " "         ,  " "   	 ,   " "   			,  " "    ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   ,  " "    ,   " "   ,   "S"   ,  aHelpTipP , aHelpTipI ,  aHelpTipE      ,    " "     } )
Aadd( aRegs,{ cPerg ,  '05'  , "Consistir Valores         ? " , "¿Consistir Valores         ? " , "¿Consist of Values         ?" , "mv_ch5" ,   "N" ,    1  ,   0   ,   0   , "C" , " "			          , "mv_par05"  ,   "Nao"             ,    "No"   			 ,    "No"   		     ,   ""      ,   " " ,   "Sim"              ,   "Si"   				,   "Yes"   			 ,   " "   ,  " "   ,  " "         ,  " "   	 ,   " "   			,  " "    ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   ,  " "    ,   " "   ,   "S"   ,  aHelpVlrP , aHelpVlrI ,  aHelpVlrE      ,    " "     } )

ValidPerg(aRegs,cPerg,.F.)			//-- Inclui Pergunta 

If nOpcx == 5

	If !Pergunte('GP700B',.T.)
		Return
	Endif
	
	cX1Semana	:= mv_par01   // Semana
	cArqSaida	:= mv_par02   // Arquivo de Saida
	cPergRem	:= mv_par03   // Codigo Remessa
	cPergPag	:= mv_par04   // Tipo Pagamento	
	nConsVlr	:= mv_par05   // Consistir Valores Calculados
	cChave 		:= cVerba + cX1Semana

Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo de configuracao.                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF !FILE(cArqConfig)
	Help(" ",1,"NOARQPAR")
	Return
Else
	nHdlCampos:=FOPEN(cArqConfig,0+64)
EndIF

             
SX3->( DbSelectArea("SX3") )
SX3->( DbSetorder(1) )
SX3->( DbSeek("SRA02") ) // SRA - Matricula
cUsado := SX3->X3_USADO

Do Case
	Case nModelo == 1 // CNAB PADRAO
		cHeader1	:= CHR(1)
		cTrailler1	:= CHR(3)
	Case nModelo == 2 // CNAB MODELO 2
		cHeader1	:= "H"
		cTrailler1	:= "T"
	Case nModelo == 3 // SISPAG
		cHeader1	:= "AB"
		cTrailler1	:= "DF"
EndCase	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega configuracoes do arquivo.                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If !( nModelo == 2 ) // Cnab Padrao e Sispag

	nCont  := 0
	nLidos := 0
	fSeek(nHdlCampos,0,0)
	nTamArq:=FSEEK(nHdlCampos,0,2)
	fSeek(nHdlCampos,0,0)

	While nLidos <= nTamArq
	
		xBuffer:=Space(85)
		FREAD(nHdlCampos,@xBuffer,85)
		cConteudo := UPPER(AllTrim( SubStr(xBuffer,24, Len(  xBuffer ) - 24 )))
	
		IF  ( Empty(AllTrim(xBuffer)) ) .or. ;
			( SubStr(xBuffer,1,1) $ cHeader1 ) .or. ;
			( SubStr(xBuffer,1,1) $ cTrailler1 )
			
			If ( SubStr(xBuffer,1,1) $ cHeader1 )
				If SubStr(xBuffer,17,3)	= cRemRet
					nCpCOD  := Val(cRemRet)
					nTamCOD := Val(SubStr(xBuffer,20,3)) - Val(SubStr(xBuffer,17,3)) + 1
					nOrdCOD := 1

				ElseIf SubStr(xBuffer,17,3)	= cTipoPag
					nCpPAG  := Val(cTipoPag)
					nTamPAG := Val(SubStr(xBuffer,20,3)) - Val(SubStr(xBuffer,17,3)) + 1 
				       	If ( nModelo == 3 ) // Sispag
				  			nOrdPAG := 2         // Registro Header de Lote 
				  		else  // Cnab Padrao 
					  		nOrdPAG := 1         // Registro Header de Arquivo 
					  	EndIf
				Endif

				If "GP700ALT(" $ cConteudo							
					aAdd( aArqConfig, { "H", Val(SubStr(xBuffer,17,3)), Val(SubStr(xBuffer,20,3)), SubStr(cConteudo,10,RAT(")",cConteudo)-10)})
					lHeader := .T.
				EndIf
			ElseIf ( SubStr(xBuffer,1,1) $ cTrailler1 )
				If SubStr(xBuffer,17,3)	= cConsQtd
					nCpQTD  := Val(cConsQtd)
					nTamQTD := Val(SubStr(xBuffer,20,3)) - Val(SubStr(xBuffer,17,3)) + 1
				ElseIf SubStr(xBuffer,17,3)	= cNConsQtd
					nCpQTDN  := Val(cNConsQtd)
					nTamQTDN := Val(SubStr(xBuffer,20,3)) - Val(SubStr(xBuffer,17,3)) + 1
				ElseIf SubStr(xBuffer,17,3)	= cConsVal
					nCpVLR  := Val(cConsVal)
					nTamVLR := Val(SubStr(xBuffer,20,3)) - Val(SubStr(xBuffer,17,3)) + 1
					nDecVLR := Val(SubStr(xBuffer,23,1))
				ElseIf SubStr(xBuffer,17,3)	= cNConsVal
					nCpVLRN  := Val(cNConsVal)
					nTamVLRN := Val(SubStr(xBuffer,20,3)) - Val(SubStr(xBuffer,17,3)) + 1
					nDecVLRN := Val(SubStr(xBuffer,23,1))
				Endif							
				If "GP700ALT(" $ cConteudo							
					aAdd( aArqConfig, { "T", Val(SubStr(xBuffer,17,3)), Val(SubStr(xBuffer,20,3)), SubStr(cConteudo,10,RAT(")",cConteudo)-10)})
					lTrailler := .T.
				EndIf
			Endif
			
			nLidos+=85
			Loop
		Endif			

		If "GP700ALT(" $ cConteudo							
			aAdd( aArqConfig, { "D", Val(SubStr(xBuffer,17,3)), Val(SubStr(xBuffer,20,3)), SubStr(cConteudo,10,RAT(")",cConteudo)-10)})
			lDetalhe := .T.
		Endif			

		nCont++
		nTam := 1+(Val(SubStr(xBuffer,20,3))-Val(SubStr(xBuffer,17,3)))
		nDec := Val(SubStr(xBuffer,23,1))
		aAdd( aHeader , { Substr(xBuffer,2,15) , ;		// TITULO
						  "campo"+StrZero(nCont,2) , ;	// CAMPO
						  "!@" , ;						// PICTURE
						  nTam , ;						// TAMANHO
						  nDec , ;						// DECIMAL
						  "" , ;						// VALID
						  cUsado , ;					// USADO
						  "C" , ;						// TIPO
						  "" , ;						// F3
						  "" } )					
		nLidos+=85          
		nTamLinha := Val(SubStr(xBuffer,20,3)) + 1
		
		If SubStr(xBuffer,17,3)	= cCPF
			nCpCPF := nCont
		ElseIf SubStr(xBuffer,17,3)	= cValor
			nCpVAL := nCont
		ElseIf SubStr(xBuffer,17,3)	= cParcela
			nCpPAR := nCont
   		ElseIf 'REPAS' $ Upper( Substr(xBuffer,2,15) ) .And. !('NAO' $ Upper( Substr(xBuffer,2,15) )) 		// Valida existencia de campo de REPASSE S/N Conforme Layout
			If nCpoRepass == 0
				nCpoRepass := nCont
			Endif 
		Endif
	EndDo
	
Else // Cnab Modelo 2

	nCont  := 0
	nLidos := 0
	fSeek(nHdlCampos,0,0)
	nTamArq:=FSEEK(nHdlCampos,0,2)
	fSeek(nHdlCampos,0,0)

	While nLidos <= nTamArq
	
		nTag2 := 0
		xBuffer:=Space(502)
		FREAD(nHdlCampos,@xBuffer,502)
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Armazena a estrutura do layout.                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While SubStr(xBuffer,1,1) == "1"
		
			nTag2 := 1
			
			If SubStr(xBuffer,3,1) == "H"
				aAdd( aHeader2 , SubStr(xBuffer,2,1) )
			Elseif SubStr(xBuffer,3,1) == "D"
				aAdd( aDetalhe2 , SubStr(xBuffer,2,1) )
			Elseif SubStr(xBuffer,3,1) == "T"
				aAdd( aTrailler2 , SubStr(xBuffer,2,1) )
			Endif
	
			nLidos += 502
			If nLidos <= nTamArq
				xBuffer:=Space(502)
				FREAD(nHdlCampos,@xBuffer,502)
			Endif
		Enddo
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Armazena os dados do layout.                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While SubStr(xBuffer,1,1) == "2"
		
			nTag2 := 1
			cConteudo := UPPER(AllTrim( SubStr(xBuffer,27, Len(xBuffer)-27 )))

			IF  ( Empty(AllTrim(xBuffer)) ) .or. ;
				( SubStr(xBuffer,3,1) $ cHeader1 ) .or. ;
				( SubStr(xBuffer,3,1) $ cTrailler1 )
				
				If SubStr(xBuffer,3,1) $ cHeader1
				
					If SubStr(xBuffer,20,3)	= cRemRet
						nCpCOD  := Val(cRemRet)
						nTamCOD := Val(SubStr(xBuffer,23,3)) - Val(SubStr(xBuffer,20,3)) + 1
						nOrdCOD := Val(SubStr(xBuffer,3,1)) + 1
					ElseIf SubStr(xBuffer,20,3)	= cTipoPag
						nCpPAG  := Val(cTipoPag)
						nTamPAG := Val(SubStr(xBuffer,23,3)) - Val(SubStr(xBuffer,20,3)) + 1
						nOrdPAG := Val(SubStr(xBuffer,3,1)) + 1
					Endif
					If "GP700ALT(" $ cConteudo							
						aAdd( aArqConfig, { "H", Val(SubStr(xBuffer,20,3)), Val(SubStr(xBuffer,23,3)), SubStr(cConteudo,10,RAT(")",cConteudo)-10)})
						lHeader := .T.
					EndIf
					
				ElseIf ( SubStr(xBuffer,3,1) $ cTrailler1 )
				
					If SubStr(xBuffer,20,3)	= cConsQtd
						nCpQTD  := Val(cConsQtd)
						nTamQTD := Val(SubStr(xBuffer,23,3)) - Val(SubStr(xBuffer,20,3)) + 1
					ElseIf SubStr(xBuffer,20,3)	= cNConsQtd
						nCpQTDN  := Val(cNConsQtd)
						nTamQTDN := Val(SubStr(xBuffer,23,3)) - Val(SubStr(xBuffer,20,3)) + 1
					ElseIf SubStr(xBuffer,20,3)	= cConsVal
						nCpVLR  := Val(cConsVal)
						nTamVLR := Val(SubStr(xBuffer,23,3)) - Val(SubStr(xBuffer,20,3)) + 1
						nDecVLR := Val(SubStr(xBuffer,26,1))
					ElseIf SubStr(xBuffer,20,3)	= cNConsVal
						nCpVLRN  := Val(cNConsVal)
						nTamVLRN := Val(SubStr(xBuffer,23,3)) - Val(SubStr(xBuffer,20,3)) + 1
						nDecVLRN := Val(SubStr(xBuffer,26,1))
					Endif											
					If "GP700ALT(" $ cConteudo							
						aAdd( aArqConfig, { "T", Val(SubStr(xBuffer,20,3)), Val(SubStr(xBuffer,23,3)), SubStr(cConteudo,10,RAT(")",cConteudo)-10)})
						lTrailler := .T.
					EndIf
				Endif
				
				nLidos += 502
				If nLidos <= nTamArq
					xBuffer:=Space(502)
					FREAD(nHdlCampos,@xBuffer,502)
				Endif
				Loop
			Endif			

			If SubStr(xBuffer,3,1) == "D"
            
				If "GP700ALT(" $ cConteudo							
					aAdd( aArqConfig, { "D", Val(SubStr(xBuffer,20,3)), Val(SubStr(xBuffer,23,3)), SubStr(cConteudo,10,RAT(")",cConteudo)-10)})
					lDetalhe := .T.
				EndIf
            
				nCont++
				nTam := 1+(Val(SubStr(xBuffer,23,3))-Val(SubStr(xBuffer,20,3)))
				nDec := Val(SubStr(xBuffer,26,1))
				aAdd( aHeader , { Substr(xBuffer,5,15) , ;		// TITULO
								  "campo"+StrZero(nCont,2) , ;	// CAMPO
								  "!@" , ;						// PICTURE
								  nTam , ;						// TAMANHO
								  nDec , ;						// DECIMAL
								  "" , ;						// VALID
								  cUsado , ;					// USADO
								  "C" , ;						// TIPO
								  "" , ;						// F3
								  "" } )					

				nTamLinha := Val(SubStr(xBuffer,23,3)) + 1
				
				If SubStr(xBuffer,20,3)	= cCPF
					nCpCPF := nCont
				ElseIf SubStr(xBuffer,20,3)	= cValor
					nCpVAL := nCont
				ElseIf SubStr(xBuffer,20,3)	= cParcela
					nCpPAR := nCont
				ElseIf 'REPAS' $ Upper( Substr(xBuffer,5,15) )		// Valida existencia de campo de REPASSE S/N Conforme Layout
					nCpoRepass := nCont 
				Endif	
			Endif
	
			nLidos += 502
			If nLidos <= nTamArq
				xBuffer:=Space(502)
				FREAD(nHdlCampos,@xBuffer,502)
			Endif
		Enddo		
		
		If nTag2 = 0
			nLidos += 502
		Endif
	Enddo	
Endif

If Empty(nCpCPF)
	cAlerta := oEmToAnsi(STR0057) //"CPF"
Endif
If Empty(nCpPAR)
	If Empty(cAlerta)
		cAlerta := oEmToAnsi(STR0085) //"Parcela"
	Else
		cAlerta += ", " + oEmToAnsi(STR0085)
	Endif
Endif
If Empty(nCpVAL) 
	If Empty(cAlerta)
		cAlerta := oEmToAnsi(STR0058) //"Valor"
	Else
		cAlerta += ", " + oEmToAnsi(STR0058) //"Valor"
	Endif
Endif	

If !Empty(cAlerta) 
	Alert(oEmToAnsi(STR0136) + " " + Upper(cAlerta) + " " + oEmToAnsi(STR0137))	//"Posição informada para campo XXXXX inválida. Verifique o arquivo de configuração e acerte o cadastro do layout."
	Return
Endif

nUsado := len(aHeader)
lFirst := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo de dados.                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(cArqDados)
	Return
Endif

IF !FILE(cArqDados)
	Alert(STR0006)
	Return
Else
	nHdlDados:=FOPEN(cArqDados,0+64)
EndIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega dados do arquivo.		                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

nTrailler	:= nTamLinha * len(aTrailler2) + len(aTrailler2)

nCont		:= 0
nLidos		:= 0
fSeek(nHdlDados,0,0)
nTamArq		:=FSEEK(nHdlDados,0,2)
fSeek(nHdlDados,0,0)

While nLidos <= nTamArq

	xBuffer:=Space(nTamLinha+1)
	FREAD(nHdlDados,@xBuffer,nTamLinha+1)

	// Ignora linha em branco
	If ( Empty(AllTrim(xBuffer)) )
		nLidos+=nTamLinha+1
		Loop
	Endif

	// No CNAB padrao, o detalhe sempre comeca na segunda linha
	If ( nModelo == 1 )
		If( lFirst )

			//Se o Header do arquivo padrao sera alterado conforme o arquivo de layout
			If lHeader
				xBuffer := GP700ALT("H", xBuffer)			
			EndIf

			// Interrompe processamento se GP700ALT() modificou esta VAR para .F. indicando erro na formula do arquivo
			If ! lExeFormOk
				Exit
			EndIf

			aAdd( aHDArq , xBuffer ) // Guarda o Header na Array
			nLidos+=nTamLinha+1
			lFirst := .F.
			Loop
		Else
			If ( nLidos+nTamLinha+1 < nTamArq )
				nCont++
				//Se o Detalhe do arquivo padrao sera alterado conforme o arquivo de layout
				If lDetalhe
					xBuffer := GP700ALT("D", xBuffer)
				EndIf
				fGravaLin(nCont,xBuffer)
			Else
				//Se o Trailler do arquivo padrao sera alterado conforme o arquivo de layout
				If lTrailler
					xBuffer := GP700ALT("T", xBuffer)
				EndIf			
				aAdd( aTRArq , xBuffer ) // Guarda o Trailler na Array							
			Endif
		Endif
	Endif

	If ( nModelo == 2 )
	
		If( lFirst ) // Header
		
			//Se o Header do arquivo padrao sera alterado conforme o arquivo de layout
			If lHeader
				xBuffer := GP700ALT("H", xBuffer)			
			EndIf		

			// Interrompe processamento se GP700ALT() modificou esta VAR para .F. indicando erro na formula do arquivo
			If ! lExeFormOk
				Exit
			EndIf

			aAdd ( aHDArq , xBuffer ) // Guarda o Header na Array
			aDel ( aHeader2 , len(aHeader2) )
			aSize( aHeader2 , len(aHeader2)-1 )
			nLidos+=nTamLinha+1

			If len(aHeader2) = 0
				lFirst := .F.
			Endif

			Loop
		Else // Detalhe e Trailler

			If ( nLidos+nTrailler < nTamArq )
				nCont++
				
				//Se o Detalhe do arquivo padrao sera alterado conforme o arquivo de layout
				If lDetalhe
					xBuffer := GP700ALT("D", xBuffer)			
				EndIf          
				
				fGravaLin(nCont,xBuffer)
			Else

				//Se o Trailler do arquivo padrao sera alterado conforme o arquivo de layout
				If lTrailler
					xBuffer := GP700ALT("T", xBuffer)			
				EndIf  
			
				aAdd ( aTRArq , xBuffer ) // Guarda o Trailler na Array
				aDel ( aTrailler2 , len(aTrailler2) )
				aSize( aTrailler2 , len(aTrailler2)-1 )
			Endif
		Endif		
	Endif
	
	If 	( nModelo == 3 ) // SISPAG ITAU
		If ( Substr(xBuffer,8,1) == "3" ) .AND. ( Substr(xBuffer,14,1) $ "I/H" )
			ncont++                                                                                   
			//Se o Detalhe do arquivo padrao sera alterado conforme o arquivo de layout
			If lDetalhe
				xBuffer := GP700ALT("D", xBuffer)			
			EndIf			
			fGravaLin( nCont, xBuffer )
		ElseIf ( Substr(xBuffer,8,1) == "0" )
			//Se o Header do arquivo padrao sera alterado conforme o arquivo de layout
			If lHeader
				xBuffer := GP700ALT("H", xBuffer)			
			EndIf		
			aAdd( aHDArq, { xBuffer, Substr(xBuffer,4,4) }) // Guarda o Header na Array									
		ElseIf ( Substr(xBuffer,8,1) == "1" )
			//Se o Header do arquivo padrao sera alterado conforme o arquivo de layout
			If lHeader
				xBuffer := GP700ALT("H", xBuffer)			
			EndIf		
			aAdd( aHDLt, { xBuffer, If( Substr(xBuffer, 14, 1) == "I", Substr(xBuffer, 4, 4), Substr(xBuffer, 21, 4) ) } ) // Guarda o Header na Array									
		ElseIf ( Substr(xBuffer,8,1) == "5" )
			ntrlt++
			//Se o Header do arquivo padrao sera alterado conforme o arquivo de layout
			If lTrailler
				xBuffer := GP700ALT("T", xBuffer)			
			EndIf
			aAdd( aTRLt ,{xBuffer, Substr(xBuffer,4,4), ntrlt, 0, 0, 0, 0}) // Guarda o Trailler de Lote
		ElseIf ( Substr(xBuffer,8,1) == "9" )
			//Se o Header do arquivo padrao sera alterado conforme o arquivo de layout
			If lTrailler
				xBuffer := GP700ALT("T", xBuffer)			
			EndIf
			aAdd( aTRArq, {xBuffer,Substr(xBuffer,4,4), ncont } ) // Guarda o Trailler de Arquivo									
		Endif
	Endif 

	// Interrompe processamento se GP700ALT() modificou esta VAR para .F. indicando erro na formula do arquivo
	If ! lExeFormOk
		Exit
	EndIf

	nLidos += nTamLinha + 1
EndDO

// Interrompe processamento se GP700ALT() modificou esta VAR para .F. indicando erro na formula do arquivo
If ! lExeFormOk
	Return
EndIf

If len(aCols) = 0
	Alert(oEmToAnsi(STR0121))
	Return
Endif

nMaxLin := nCont

aAdvSize		:= MsAdvSize()
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 }
aAdd( aObjCoords , { 000 , 030 , .T. , .F. } )
aAdd( aObjCoords , { 000 , 220 , .T. , .F. } )
aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )

If nOpcx == 4  // IMPORTAR ARQUIVO

	aAdd( aHead , "" )
	For nX := 1 to nUsado
		aAdd( aHead , aHeader[nX,1] )
	Next nX
	nUsado := len(aHead)
	
	For nX := 1 to len(aCols)
		aAdd( aList , Array(nUsado+2) )	
		aList[nX,1] := .T.
		For nY := 1 to nUsado
			aList[nX,nY+1] := aCols[nX,nY]
		Next nY
	Next nX
	
Elseif nOpcx == 5 // GERAR REMESSA

	aAdd( aHead , {   ""        , ;		// TITULO
					  "campo01" , ;		// CAMPO
					  "!@BMP"   , ;		// PICTURE
					  1         , ;		// TAMANHO
					  0         , ; 	// DECIMAL
					  ""        , ;		// VALID
					  cUsado    , ;		// USADO
					  "C"       , ;		// TIPO
					  ""        , ;		// F3
					  "" } )					

	For nX := 1 to nUsado		
		aAdd( aHead , { aHeader[nX,1] , aHeader[nX,2] , aHeader[nX,3] , aHeader[nX,4] , aHeader[nX,5] , ;
						aHeader[nX,6] , aHeader[nX,7] , aHeader[nX,8] , aHeader[nX,9] , aHeader[nX,10]} )
	Next nX
	
	aHeader := {}
	aHeader := aClone(aHead)
	nUsado  := len(aHeader)
	
	nVlConsig := 0
	For nX := 1 to len(aCols)

		If ( At( "." , aCols[nX,nCpVAL] ) > 0 , cFormato := "." , If ( At( "," , aCols[nX,nCpVAL] ) > 0 , cFormato := "," , cFormato := "" ) )

		nValParcela 	:= If ( Empty(cFormato) .and. !Empty(aHeader[nCpVal+1][5]) , Val(aCols[nX,nCpVAL])/100 , Val(aCols[nX,nCpVAL]) ) // obter duas casas decimais caso ainda nao as contenha
		nQtdParc	  	:= nX
		
		aAdd( aList , Array(nUsado+5) )	

		fBuscaSRC( aCols[nX,nCpCPF] , cChave )	

		aList[nX,1] := oCor
		For nY := 1 to nUsado+1
			aList[nX,nY+1] := aCols[nX,nY]
		Next nY

		aList[nX,nUsado+2] := nValParcela	// Valor da Parcela (sem formatacao)
		aList[nX,nUsado+3] := nValCalc		// Valor Descontado (sem formatacao)
		aList[nX,nUsado+4] := cFilDesc		// Filial do registro utilizado para desconto
		aList[nX,nUsado+5] := cMatDesc		// Matricula do registro utilizado para desconto
		
		nPosLot := If( nModelo==3, Ascan(aTRLt, {|x| x[2]==aCols[nX,2]} ), 0 )
		
		If nValCalc > 0 
			nQtConsig++				
			nVlConsig += nValCalc
			cRepasse := "S" 		// INDICADOR DE REPASSE
			If nPosLot > 0
				aTRLt[nPosLot][4] += nValCalc
				aTRLt[nPosLot][5]++
			EndIf
		else
			cRepasse := "N" 		// INDICADOR DE REPASSE
		Endif
		
		If nValParcela > nValCalc
			nQtNConsig++
			nVlNConsig += ( nValParcela - nValCalc )

			If nPosLot > 0
				aTRLt[nPosLot][6] += ( nValParcela - nValCalc )
				aTRLt[nPosLot][7]++
			EndIf			
		Endif

		// Formatar valor a ser enviado no arquivo
		If Empty(cFormato) .and. !Empty(aHeader[nCpVal+1][5])
			cNovoValor := StrZero ( nValCalc*100 , aHeader[nCpVAL+1][4] )
		Else			
			If nValCalc > 0
				cResto	:= AllTrim(Str(Mod(nValCalc,NoRound(nValCalc,0))))
			Else 
				cResto	:= "00"
			Endif
			cNovoValor := StrZero ( nValCalc , aHeader[nCpVAL+1][4] - aHeader[nCpVAL+1][5] - 1 ) + cFormato + ;
						  SubStr  ( cResto   , At(cFormato,cResto)+1 )
		Endif

		// Cria a informacao de REPASSE S/N somente se a expressao REPAS foi identificada
		// dentro do titulo do xBuffer conforme Layout de cada banco.
		If nCpoRepass <> 0
			aList[ nX, nCpoRepass + 1 ] := cRepasse
		EndIf

		aList[nX,nCpVAL+1]	:= cNovoValor
		
	Next nX

	aCols := {}
	aCols := aClone(aList)	
	
Endif

nPos := Ascan(aModelo, {|x| x[1] == Str(nModelo,1) })

DEFINE FONT oBold  NAME "Arial" SIZE 0, -11 BOLD
DEFINE FONT oBold1 NAME "Arial" SIZE 0, -11 

aSizes := {(aAdvSize[3]- (aAdvSize[3] * 0.15)),(aAdvSize[5]- (aAdvSize[5] * 0.01))}
 
DEFINE MSDIALOG oDlgMain TITLE oEmToAnsi(STR0024) FROM 0,0 TO aSizes[1],aSizes[2] OF oMainWnd PIXEL 
	nObjX := aObjSize[1,1]+15
	 	
	@ nObjX, aObjSize[1,2]+0.5 GROUP oGroup1 TO ( aObjSize[1,3]), ( ( aObjSize[1,4]/100*7 ) ) LABEL OemToAnsi(STR0009) OF oDlgMain PIXEL			// "Data Trans."
	oGroup1:oFont:= oBold1

	If nOpcx == 4
		@ nObjX , ( aObjSize[1,4]/100*07 ) GROUP oGroup2 TO ( aObjSize[1,3]),( aObjSize[1,4]/100*17 )	LABEL OemToAnsi(STR0015) OF oDlgMain PIXEL			// "Layout"
		oGroup1:oFont:= oBold1
		@ nObjX , ( aObjSize[1,4]/100*17 ) GROUP oGroup2 TO ( aObjSize[1,3]),( aObjSize[1,4]/100*56 )	LABEL OemToAnsi(STR0007) OF oDlgMain PIXEL			// "Arq. Config."
		oGroup1:oFont:= oBold1
		@ nObjX , ( aObjSize[1,4]/100*56 ) GROUP oGroup2 TO ( aObjSize[1,3]),( aObjSize[1,4]/100*90 )	LABEL OemToAnsi(STR0008) OF oDlgMain PIXEL			// "Arq. Dados"			
		oGroup1:oFont:= oBold1
		
	Elseif nOpcx == 5
		@ nObjX , ( aObjSize[1,4]/100*07 ) GROUP oGroup2 TO ( aObjSize[1,3] - 3 ),( aObjSize[1,4]/100*16 )	LABEL OemToAnsi(STR0015) OF oDlgMain PIXEL			// "Layout"
		oGroup1:oFont:= oBold1
		@ nObjX , ( aObjSize[1,4]/100*16 ) GROUP oGroup2 TO ( aObjSize[1,3] - 3 ),( aObjSize[1,4]/100*45 )	LABEL OemToAnsi(STR0007) OF oDlgMain PIXEL			// "Arq. Config."
		oGroup1:oFont:= oBold1
		@ nObjX , ( aObjSize[1,4]/100*45 ) GROUP oGroup2 TO ( aObjSize[1,3] - 3 ),( aObjSize[1,4]/100*65 )	LABEL OemToAnsi(STR0008) OF oDlgMain PIXEL			// "Arq. Dados"
		oGroup1:oFont:= oBold1	
		@ nObjX , ( aObjSize[1,4]/100*65 ) GROUP oGroup2 TO ( aObjSize[1,3] - 3 ),( aObjSize[1,4]/100*80 )+21	LABEL OemToAnsi(STR0016) OF oDlgMain PIXEL			// "Arq. Saida"
		oGroup1:oFont:= oBold1	
	Endif
 	nObjX := ( ( aObjSize[1,3] ) - ( ( ( aObjSize[1,3] - 3 ) - aObjSize[1,2] ) / 2 ) + 5)

	@ nObjX , ( aObjSize[1,2] + 10 )	SAY Dtoc(date())	SIZE 030,10 OF oDlgMain PIXEL FONT oBold

	If nOpcx == 4
	 	@ nObjX , eVal(bObjY,07)	SAY aModelo[nPos][2]	SIZE 050,10 OF oDlgMain PIXEL FONT oBold 
		@ nObjX , eVal(bObjY,17)	SAY Upper(cArqConfig)SIZE 100,10 OF oDlgMain PIXEL FONT oBold 
	 	@ nObjX , eVal(bObjY,56)	SAY Upper(cArqDados)	SIZE 100,10 OF oDlgMain PIXEL FONT oBold 
	Elseif nOpcx == 5
	 	@ nObjX , eVal(bObjY,07)	SAY aModelo[nPos][2]							SIZE 050,10 OF oDlgMain PIXEL FONT oBold 
		@ nObjX , eVal(bObjY,16)	SAY Upper(Right(AllTrim(cArqConfig),45))	SIZE 100,10 OF oDlgMain PIXEL FONT oBold 
	 	@ nObjX , eVal(bObjY,45)	SAY Upper(Right(AllTrim(cArqDados),45))	SIZE 100,10 OF oDlgMain PIXEL FONT oBold 
	 	@ nObjX , eVal(bObjY,65)	SAY Upper(Right(AllTrim(cArqSaida),45))	SIZE 100,10 OF oDlgMain PIXEL FONT oBold 	
	Endif

	If nOpcx == 4	// IMPORTAR ARQUIVO
		@ ( aObjSize[2,1] )+5 , ( aObjSize[2,2] )+5 LISTBOX oLbxArq VAR cLbxArq FIELDS HEADER  "";
		SIZE  (aSizes[2]/2), (aSizes[1] * 0.42) ON DBLCLICK (aList:=fMarca(oLbxArq:nAt,aList),oLbxArq:Refresh()) PIXEL

		oLbxArq:SetArray(aList)
		oLbxArq:aHeaders := aHead
		oLbxArq:LHSCROLL := .T.
		oLbxArq:LVSCROLL := .T.
		oLbxArq:nFreeze  := 1
		cExibe := "{ || { "
		cExibe += "If( aList[oLbxArq:nAt,1] , oOk , oNo ) , "
		For nX := 1 to nUsado
			cExibe += "aList[oLbxArq:nAt,"+StrZero(nX+1,2)+"]"
			If nX < nUsado
				cExibe += " , "
			Endif
		Next nX
		cExibe += " } }"
		oLbxArq:bLine    := &cExibe
	   	oLbxArq:nAt      := 1
		oLbxArq:nRowPos  := 1   

	Else

 		oGet:=MsGetDados():New(aObjSize[2,1],aObjSize[2,2],aObjSize[2,3],aObjSize[2,4]-100,1,"gp700LinOk","gp700TudOk",,.F.,,,,nMaxLin)
	
	Endif
	                                                                                                          // .F. = NAO PERMITIR EXCLUSAO

    bSet15	:= {||nOpcA:=1,If(oGet:TudoOk(),oDlgMain:End(),nOpcA:=0)}
    bSet24  := {||oDlgMain:End()}

ACTIVATE MSDIALOG oDlgMain ON INIT fChoBar700(oDlgMain,bSet15,bSet24,,nOpcx ) CENTERED
                                                                                                            
RestArea( aArea )
RestKeys( aSvKeys , .T. )

Return  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fGravaLin ºAutor  ³Kelly Soares        º Data ³  15.12.05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Armazena no aCols o conteudo da linha do arquivo           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ gpm700                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                   
Static Function fGravaLin(nCont,xBuffer)

Local nX
Local nComeco	:= 1

aAdd( aCOls , Array(nUsado+2) )//1) )			
For nX := 1 to nUsado	
	aCols[nCont][nX]	:= Substr(xBuffer,nComeco,aHeader[nX][4])
	nComeco 			+= aHeader[nX][4]		                         
Next nX              
aCols[nCont][nUsado+1]	:= nCont

Return


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FchoBar700³ Autor ³ KELLY SOARES          ³ Data ³ 11.01.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta a enchoice bar.                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FchoBar700(oDlg,bOk,bCancel,lEnable,nOpcx)

Local bCopy		:= { || NIL }			//-- Botao Copiar
Local bPaste	:= { || NIL }			//-- Botao Colar 
Local bSet15	:= { || NIL }
Local bSet24	:= { || NIL }  
Local bDetalhes := { || fVlrParc( aCols[n,nCpCPF+1] , cChave ) }
Local aCopyTab	:= {}
Local lVolta 	:=.f.
Local lOk                  

Local oBar
Local oBtnCop
Local oBtnPas
Local oBtnCalc
Local oBtnPrn
Local oBtnHlp
Local oBtnPoe
Local oBtnTira
Local oBtnImport
Local oBtnTrata
//Local oBtnDetalhe
Local oBtnCan
 
DEFAULT lEnable		:= .T.

DEFINE BUTTONBAR oBar SIZE 25,25 3D TOP OF oDlg

If lEnable                                                                            
	bCopy		:= { || aCopyTab := fCopia() }
	bPaste		:= { || fColar( aCopyTab,.T. ) }
EndIf

DEFINE BUTTON oBtnCop 			RESOURCE "S4WB005N"  		OF oBar GROUP 	ACTION Eval( bCopy )		TOOLTIP OemToAnsi(STR0069)	// "Copiar..."
oBtnCop:cTitle := STR0061 // "Copiar"
oBtnCop:cCaption := "" 

DEFINE BUTTON oBtnPas 			RESOURCE "S4WB007N"  		OF oBar GROUP 	ACTION Eval( bPaste )		TOOLTIP OemToAnsi(STR0070)	// "Colar..."
oBtnPas:cTitle := STR0062 //"Colar"
oBtnPas:cCaption := ""

DEFINE BUTTON oBtnCalc			RESOURCE "S4WB008N"	   		OF oBar GROUP	ACTION Calculadora()		TOOLTIP OemToAnsi(STR0071)	//"Calculadora..."
oBtnCalc:cTitle := STR0063 //"Calc."
oBtnCalc:cCaption := ""

DEFINE BUTTON oBtnPrn  			RESOURCE "S4WB010N"	   		OF oBar 		ACTION OurSpool()			TOOLTIP OemToAnsi(STR0072)	//"Gerenciador de Impressao..."
oBtnPrn:cTitle := STR0064 //"Spool"
oBtnPrn:cCaption := ""

DEFINE BUTTON oBtnHlp  			RESOURCE "S4WB016N"	  		OF oBar GROUP 	ACTION HelProg()			TOOLTIP OemToAnsi(STR0073)	//"Help de Programa..."
oBtnHlp:cTitle := STR0065 //"Ajuda"
oBtnHlp:cCaption := ""

IF nOpcx == 4

	DEFINE BUTTON oBtnPoe		RESOURCE "SDUSETDEL"		OF oBar GROUP 	ACTION fSelecionado(.T.)	TOOLTIP OemToAnsi(STR0082)	//"Marca Todos..."
	oBtnPoe:cTitle := STR0080 //"Marca"
	oBtnPoe:cCaption := ""
	
	DEFINE BUTTON oBtnTira		RESOURCE "RPMNEW"			OF oBar GROUP 	ACTION fSelecionado(.F.)	TOOLTIP OemToAnsi(STR0083)	//"Desmarca Todos..."
	oBtnTira:cTitle := STR0081 //"Desmarca"
	oBtnTira:cCaption := ""

	DEFINE BUTTON oBtnImport	RESOURCE "Ok"				OF oBar GROUP 	ACTION fImpFolha(aList,aHeader) TOOLTIP OemToAnsi(STR0074)	//"Importar"
	SetKEY(15,oBtnImport:bAction)
	oBtnImport:cTitle := STR0066 //"Importar"
	oBtnImport:cCaption := ""
	
ElseIf nOpcx == 5

	DEFINE BUTTON oBtnRep		RESOURCE "SduSetDel"		OF oBar GROUP 	ACTION fFiltraDados(1) 		TOOLTIP OemToAnsi(STR0116)	//"Filtrar Repasse"
	SetKEY(15,oBtnRep:bAction)
	oBtnRep:cTitle := STR0115 //"Repasse"
	oBtnRep:cCaption := ""

	DEFINE BUTTON oBtnNRep		RESOURCE "SduSoftSeek"		OF oBar GROUP 	ACTION fFiltraDados(2)		TOOLTIP OemToAnsi(STR0118)	//"Filtrar Nao Repasse"
	SetKEY(15,oBtnNRep:bAction)
	oBtnNRep:cTitle := STR0117 //"Nao Repasse"
	oBtnNRep:cCaption := ""
	
	DEFINE BUTTON oBtnParcial	RESOURCE "SIMULACAO"			OF oBar GROUP 	ACTION fFiltraDados(3)		TOOLTIP OemToAnsi(STR0124)	//"Filtrar Valor Descontado Parcialmente"
	SetKEY(15,oBtnParcial:bAction)
	oBtnParcial:cTitle := STR0123 //"Vlr.Parcial"
	oBtnParcial:cCaption := ""
	
	DEFINE BUTTON oBtnTodos		RESOURCE "SduPropr"			OF oBar GROUP 	ACTION fFiltraDados(4)		TOOLTIP OemToAnsi(STR0120)	//"Mostrar todos"
	SetKEY(15,oBtnTodos:bAction)
	oBtnTodos:cTitle := STR0119 //"Todos"
	oBtnTodos:cCaption := ""
		
	DEFINE BUTTON oBtnDetalhe	RESOURCE "menurun"			OF oBar GROUP 	ACTION Eval( bDetalhes )	TOOLTIP OemToAnsi(STR0126)	//"Detalhes do Lançamento...<F2>"
	SetKey(VK_F2,bDetalhes)
	oBtnDetalhe:cTitle := STR0125 //"Gerar"
	oBtnDetalhe:cCaption := ""
	
	DEFINE BUTTON oBtnTrata		RESOURCE "SALVAR"			OF oBar GROUP 	ACTION fGeraArq(cArqSaida)	TOOLTIP OemToAnsi(STR0075)	//"Gerar"
	SetKEY(15,oBtnTrata:bAction)
	oBtnTrata:cTitle := STR0067 //"Gerar"
	oBtnTrata:cCaption := ""
Endif	

DEFINE BUTTON oBtnCan 			RESOURCE "Cancel" 			OF oBar 		ACTION ( lLoop:=.f.,Eval(bCancel),ButtonOff(bSet15,bSet24,.T.))		TOOLTIP OemToAnsi(STR0076)	//"Cancelar - <Ctrl-X>"
SetKEY(24,oBtnCan:bAction)
oBtnCan:cTitle := STR0068 //"Cancelar"
oBtnCan:cCaption := ""

oDlg:bSet15 := If ( nOpcx == 4 , oBtnImport:bAction , If ( nOpcx == 5 , oBtnTrata:bAction , {} ) )
oDlg:bSet24 := oBtnCan:bAction
oBar:bRClicked := {|| AllwaysTrue()}

If ( lEnable )
	oBtnCop:Enable()	
	If(!Empty(aCopyTab),oBtnPas:Disable(),oBtnPas:Enable() )
Else
	oBtnCop:Disable()
	oBtnPas:Disable()
EndIf

If nOpcx == 5
	oBtnTodos:Disable()
Endif

Return Nil


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fGetArqDados ³ Autor ³ KELLY SOARES      ³ Data ³ 11.01.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Selecionar arquivo de dados.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fGetArqDados(cArq)

Local cType 	:= ""
Local aDir		:= {}
Local nDir		:= 0

cType := STR0077 //## |*.TXT|*.RET|*.REM|*.2RE|*.PAG"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Comando para selecionar um arquivo.                          ³
//³ Parametro: GETF_LOCALFLOPPY - Inclui o floppy drive local.   ³
//³            GETF_LOCALHARD - Inclui o Harddisk local.         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArq 	:= cGetFile(cType, OemToAnsi(STR0078), 0,, .T.,GETF_LOCALHARD+GETF_LOCALFLOPPY)  // "Selecione arquivo "
aDir	:= { { cArq } }

For nDir := 1 To Len(aDir)
	cArq := aDir[nDir][1]

	If !Empty(cArq)
		If !File(cArq)
			MsgAlert(oEmToAnsi(STR0079) + cArq)  // "Arquivo nao encontrado "
			Return .F.
		EndIf
	EndIf
Next nDir

Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fSelecionado ³ Autor ³ KELLY SOARES      ³ Data ³ 11.01.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Marca/Desmarca todos os elementos da listbox.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fSelecionado(lOpcao)
                                                   
Local nX

For nX := 1 to len(aList)
	aList[nX,1] := lOpcao
Next nX 

oLbxArq:SetArray(aList)
oLbxArq:bLine := &cExibe
oLbxArq:Refresh(.T.)

Return


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fMarca   ³ Autor ³ Kelly                 ³ Data ³ 11.01.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Marca e desmarca itens da ListBox						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPEM700                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fMarca(nAt,aArray)

aArray[nAt,1]   := If(aArray[nAt,1], .F., .T.)

Return aArray


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fImpFolha ºAutor  ³Kelly Soares        º Data ³  10.01.06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Importa os valores da(s) parcela(s) para a folha.          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ gpm700                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                   
Static Function fImpFolha(aArray,aCabec)

Local aArea			 := GetArea()

Local nX,nY, nZ
Local nAux 			 := 1
Local nPos			 := 0
Local nReg		 	 := len(aArray)
Local nContador		 := 0
Local nCon			 := 0
Local nContDoc		 := 0
Local nNumDoc 		 := 0
Local nValor		 := 0
Local cFil		 	 := ""
Local cMat		 	 := ""
Local cCusto	 	 := ""      
Local cNome			 := ""      
Local cLog		 	 := ""
Local cFor			 := ""
Local cIndCond		 := ""
Local cSQL			 := ""
Local aCPF			 := {}
Local aCPFAux		 := {}
Local aNaoExiste	 := {}
Local aImportados    := {}
Local aLog		 	 := {}
Local aTitle	 	 := {}
Local lGerou		 := .F.
Local lOk 	 	 	 := .T.
Local lSeq			 := .F.
Local lTemEmpC  	 := SRK->( FieldPos( "RK_EMPCONS" ) # 0 )
// ------- Pergunte -------------
Local dDataPag
Local nDestino	 	 := 0
Local nLancamento 	 := 0
Local nTipoVal		 := 0
Local cPeriodo		 := GetMv("MV_FOLMES")
Local cTurnoDe		 := ""
Local cTurnoAte		 := ""
Local cSemana	 	 := ""
Local cSituacoes 	 := ""
Local lClasse		 := SuperGetMv("MV_ITMCLVL ",NIL,"2")  $ "1*3"
Local cRegraPag	 := '1'


// ------------------------------

Private nQtdeLcto	 	:= 0
Private aNaoImportados  := {}

nPos := Ascan( aArray , {|x| x[1] == .T. }  )
If nPos = 0
	MsgInfo(oEmToAnsi(STR0100))
	Return
Endif

If ( nCpCPF = 0 ) .or. ( nCpPAR = 0 ) .or. ( nCpVAL = 0 )
	Alert(oEmToAnsi(STR0105))
	Return
Endif

If !MsgYesNo(oEmToAnsi(STR0050),oEmToAnsi(STR0054)) //"Atencao ## Confirma a importacao para a folha?"
	Return
Endif

If !Pergunte('GP700A',.T.)
	Return
Endif
		
dDataPag	:= mv_par01   
cSemana	 	:= mv_par02
nDestino	:= mv_par03  // 1 = Lanctos Mensais, 2 = Lanctos Futuros
nLancamento := mv_par04  // 1 = Substitui, 2 = Adiciona, 3 = Despreza
cSituacoes	:= mv_par05 
nTipoVal	:= mv_par06  // 1=Parcela, 2=Total
cRegraPag := cValToChar(MV_PAR07) // 1=Folha, 2=Férias

If !( AnoMes(dDataBase) == cPeriodo )
	Aviso(STR0134,STR0135+Right(cPeriodo,2)+"/"+Left(cPeriodo,4),{'OK'}) //"Alerta"###"A data atual não confere com o Mes/Ano disponível para cálculo. Parametro 'MV_FOLMES' = XX/XXXX"
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca o numero do indice na tabela de acordo com a expressao indicada. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nIndSRA := RetOrder("SRA","RA_CIC+RA_FILIAL+RA_MAT")

SRA->( DBSELECTAREA('SRA') )
SRA->( DBSETORDER(nIndSRA) )

SRC->( DBSELECTAREA('SRC') )
SRC->( DBSETORDER(2) )   // FILIAL + CCUSTO + MAT + VERBA + SEMANA + SEQ

SRK->( DBSELECTAREA('SRK') )
SRK->( DBSETORDER(1) )   // FILIAL + MAT + VERBA

SRV->( DBSELECTAREA('SRV') )
SRV->( DBSETORDER(1) )
SRV->( DBSEEK(xFilial('SRV')+cVerba) )
nQtdeLcto := VAL(SRV->RV_QTDLANC)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ //Apagar registros dos lancamentos futuros, para tipo de nLancamento == 1 - Substitui  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

For nX := 1 to nReg
	IF ( !Empty(aArray[nX,nCpCPF+1]) ) .and. ( SRA->( DBSEEK(aArray[nX,nCpCPF+1]) ) )
	
		aCPF := {}	
		While SRA->( !Eof() ) .And. SRA->RA_CIC = aArray[nX,nCpCPF+1] 
			aAdd(aCPF,{SRA->RA_FILIAL,SRA->RA_MAT,SRA->RA_CC,SRA->RA_NOME,SRA->RA_SITFOLH})
			SRA->( DbSkip() )
		Enddo

		For nZ := 1 to Len(aCPF)                
			cFil   := aCPF[nZ,1]
			cMat   := aCPF[nZ,2]
			cCusto := aCPF[nZ,3]
			cNome  := aCPF[nZ,4]

			If nDestino == 1	// Lanctos Mensais
				If SRC->( DbSeek(cFil+cCusto+cMat+cVerba+cSemana) )
					If nLancamento == 1  //Substitui
						While SRC->( !Eof() ) .and. ;
            			    SRC->RC_FILIAL + SRC->RC_CC + SRC->RC_MAT + SRC->RC_PD + SRC->RC_SEMANA == cFil + cCusto + cMat + cVerba + cSemana
 						  RecLock( "SRC" , .F. , .T. )
						  SRC->( DbDelete() ) 									
					 	  SRC->( MsUnlock() ) 
						dbSkip()
						 Enddo
			 	     EndIF
                 EndIf
           	Else  // Lanctos Futuros						
 				If SRK->( DbSeek(cFil+cMat+cVerba) )  
					If nLancamento == 1  //Substitui
						While SRK->( !Eof() ) .and. ;
	  			  		      SRK->RK_FILIAL + SRK->RK_MAT + SRK->RK_PD == cFil + cMat + cVerba
 							RecLock( "SRK" , .F. , .T. )
					  		SRK->( DbDelete() ) 									
					 		SRK->( MsUnlock() ) 
							dbSkip()
						Enddo
			 	    EndIF
 				EndIf				 	 
 		   	EndIf	
		Next nZ	 		
	EndIf
Next nX	


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adiciona os registros, conforme tipo de lacto   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to nReg
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Localiza o funcionario atraves do CPF.           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	IF ( !Empty(aArray[nX,nCpCPF+1]) ) .and. ( SRA->( DBSEEK(aArray[nX,nCpCPF+1]) ) )
		aCPF 	:= {}	
		aCPFAux := {}	
		lGerou 	:= .F.
		While SRA->( !Eof() ) .And. SRA->RA_CIC = aArray[nX,nCpCPF+1] 
			If SRA->RA_CATFUNC == "A"
				aAdd(aCPFAux,{SRA->RA_FILIAL,SRA->RA_MAT,SRA->RA_CC,SRA->RA_NOME,SRA->RA_SITFOLH,SRA->RA_ITEM,SRA->RA_CLVL})
			Else
				aAdd(aCPF,{SRA->RA_FILIAL,SRA->RA_MAT,SRA->RA_CC,SRA->RA_NOME,SRA->RA_SITFOLH,SRA->RA_ITEM,SRA->RA_CLVL})			
			EndIf
			SRA->( DbSkip() )
		Enddo
		//Adiciona os autonomos por ultimo para priorizar as validacoes/desconto da matricula do funcionario
		For nY := 1 to Len(aCPFAux)         
			aAdd(aCPF, aCPFAux[nY])					
		Next
		For nY := 1 to Len(aCPF)                
		
			cFil   := aCPF[nY,1]
			cMat   := aCPF[nY,2]
			cCusto := aCPF[nY,3]
			cNome  := aCPF[nY,4]
					
			If !aCPF[nY,5] $ cSituacoes
				aAdd( aNaoImportados , { cFil , cMat , cNome , oEmToAnsi(STR0107) + aCPF[nY,5] } )
				Loop
			Endif

			If aArray[nX,1] .And. !lGerou // Se estiver marcado...
				lGerou := .T.
				If nDestino == 1	// Lanctos Mensais
					lOk := .T.
					If SRC->( DbSeek(cFil+cCusto+cMat+cVerba+cSemana) )
				  	    If nLancamento == 1 .or. nLancamento == 2  //Substitui ou Adiciona
							If nQtdeLcto > 0
								nContador := 1							
								While SRC->( !Eof() ) .and. ;
 								      SRC->RC_FILIAL + SRC->RC_CC + SRC->RC_MAT + SRC->RC_PD + SRC->RC_SEMANA == cFil + cCusto + cMat + cVerba + cSemana
									SRC->( RecLock('SRC',.F.) )
									SRC->RC_SEQ := Str(nContador,1)
									SRC->( MsUnlock() )
									SRC->( DBSKIP() )					
									nContador ++
								Enddo           						           						
								If nContador <= nQtdeLcto
									lSeq := .T.
									SRC->( RecLock('SRC',.T.) )
								Else
									aAdd( aNaoImportados , { cFil , cMat , cNome , oEmToAnsi(STR0108) + Str(nQtdeLcto,1) } )
									lOk := .F.
								Endif
							Else
								aAdd( aNaoImportados , { cFil , cMat , cNome , oEmToAnsi(STR0109) + " " + oEmToAnsi(STR0110) + Str(nQtdeLcto,1) } )
								
								lOk := .F.
							Endif
						Elseif nLancamento == 3  //Despreza
							aAdd( aNaoImportados , { cFil , cMat , cNome , oEmToAnsi(STR0112) } )
							lOk := .F.
						Endif 			
	
					Else	
						SRC->( RecLock('SRC',.T.) )		
					Endif		
	
					If lOk
					
						SRC->RC_FILIAL	:= cFil
						SRC->RC_MAT		:= cMat
						SRC->RC_PD		:= cVerba
						SRC->RC_TIPO1	:= 'V' // Valor					
	
						SRC->RC_VALOR	:= If ( At(".",aArray[nX,nCpVAL+1]) == 0 .AND. At(",",aArray[nX,nCpVAL+1]) == 0 .AND. !Empty(aCabec[nCpVal][5]) , ;
												Val(aArray[nX,nCpVAL+1])/100 , ;
												Val(aArray[nX,nCpVAL+1]) ;
											   ) // obter duas casas decimais caso ainda nao as contenha
	
						SRC->RC_DATA	:= dDataPag
						SRC->RC_SEMANA  := cSemana
						SRC->RC_CC		:= cCusto
						SRC->RC_PARCELA := Val(aArray[nX,nCpPAR+1])
						SRC->RC_TIPO2 	:= 'G'
						If (lSeq , SRC->RC_SEQ := Str(nContador,1) , )
						//-- Tratamento para desconto do emprestimo consignado
						If (lTemEmpC , SRC->RC_EMPCONS	:= "S" , )				
						
						If ( lClasse .AND. (!Empty(aCpf[nY , 6]) .OR. !Empty(aCpf[nY , 7])) )
							fGravaItem("SRC" , aCpf[nY] , 6)
						EndIf
						
						SRC->( MsUnlock() )  
		
						aAdd( aImportados , { cFil , cMat , cNome , SRC->RC_PARCELA , SRC->RC_VALOR } )						
		            
					Endif
				
				Else	// Lanctos Futuros
					nContDoc  	:=  0
					lOk 		:= .T.
 				 	If SRK->( DbSeek(cFil+cMat+cVerba) )						
						If nLancamento == 1 .or. nLancamento == 2 //Substitui ou Adiciona
 							If nQtdeLcto > 0
								nContador := 1
								While SRK->( !Eof() ) .and. ;
	  						  	    SRK->RK_FILIAL + SRK->RK_MAT + SRK->RK_PD == cFil + cMat + cVerba
									nContDoc:=val(SRK->RK_DOCUMEN)
									nContador ++
									SRK->( DBSKIP() )					
								Enddo           						           						
								If nContador <= nQtdeLcto
									SRK->( RecLock('SRK',.T.) )
					            Else
									aAdd( aNaoImportados , { cFil , cMat , cNome , oEmToAnsi(STR0108) + Str(nQtdeLcto,1) } )
									lOk := .F.
								Endif
							Else
 								aAdd( aNaoImportados , { cFil , cMat , cNome , oEmToAnsi(STR0109) + " " + oEmToAnsi(STR0110) + Str(nQtdeLcto,1) } )
								lOk := .F.
							Endif   
						
						Elseif nLancamento == 3  //Despreza

							aAdd( aNaoImportados , { cFil , cMat , cNome , oEmToAnsi(STR0112) } )								
							lOk := .F.
	
						Endif			
	
					Else	
	
						SRK->( RecLock('SRK',.T.) )					
	     				
					Endif
	
					If lOk
					
						SRK->RK_FILIAL	:= cFil
						SRK->RK_MAT		:= cMat
						SRK->RK_PD		:= cVerba
	
						nValor := If ( At(".",aArray[nX,nCpVAL+1]) == 0 .AND. At(",",aArray[nX,nCpVAL+1]) == 0 .AND. !Empty(aCabec[nCpVal][5]) , ;
									   Val(aArray[nX,nCpVAL+1])/100 , ;
									   Val(aArray[nX,nCpVAL+1]) ;
									  ) // obter duas casas decimais caso ainda nao as contenha
	
						SRK->RK_VALORTO	:= If( nTipoVal == 1 , nValor * Val(aArray[nX,nCpPAR+1]) , nValor )
						SRK->RK_PARCELA := Val(aArray[nX,nCpPAR+1])
						SRK->RK_VALORPA	:= SRK->RK_VALORTO / SRK->RK_PARCELA
						SRK->RK_DTVENC 	:= dDataPag
						SRK->RK_DTMOVI 	:= Date()  
						SRK->RK_DOCUMEN := Strzero(nContDoc+1,6)
						SRK->RK_CC		 := cCusto
						SRK->RK_REGRADS := cRegraPag      		
						//-- Tratamento para desconto do emprestimo consignado
						If (lTemEmpC , SRK->RK_EMPCONS	:= "S" , )

						If ( lClasse .AND. (!Empty(aCpf[nY , 6]) .OR. !Empty(aCpf[nY , 7])) )
							fGravaItem("SRK" , aCpf[nY] , 6)
							/*Ao preencher o array (aCpf) a posicao do item de classe corresponde a 6 posicao.*/							
						EndIf
						
						SRK->( MsUnlock() )  				 
						
						aAdd( aImportados , { cFil , cMat , cNome , SRK->RK_PARCELA , SRK->RK_VALORTO/SRK->RK_PARCELA , SRK->RK_VALORTO } )						
	                
	                Endif
	                
				Endif					

				If ExistBlock("GPM70001")
					ExecBlock("GPM70001",.F.,.F.,{cFil,cMat,cVerba,nDestino})
				Endif
	
			Else // Se nao foi marcado
			
				aAdd( aNaoImportados , { cFil , cMat , cNome , oEmToAnsi(STR0114) } )		
			
			Endif									
										
		Next nY
	
	Else
	
		aAdd( aNaoExiste , { oEmToAnsi(STR0102) + StrZero(nX,5) , aArray[nX,nCpCPF+1] } )
	
	Endif
				
Next nX

// Ordena Cpf's
aSort( aNaoExiste     ,,, {|x,y| x[1] < y[1] } )
// Ordena funcionarios por Filial e Chapa
aSort( aImportados    ,,, {|x,y| x[1] + x[2] < y[1] + y[2] } )
aSort( aNaoImportados ,,, {|x,y| x[1] + x[2] < y[1] + y[2] } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta LOG com resultado da importacao.           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aTitle , oEmToAnsi(STR0092) )
aAdd( aLog , {} )
aAdd( aLog[nAux] , oEmToAnsi(STR0093) + Space(15-len(STR0093)) + ": " + If(nDestino==1,oEmToAnsi(STR0094),oEmToAnsi(STR0095)) )
aAdd( aLog[nAux] , oEmToAnsi(STR0106) + Space(15-len(STR0106)) + ": " + cVerba )
aAdd( aLog[nAux] , oEmToAnsi(STR0097) + Space(15-len(STR0097)) + ": " + Right(cPeriodo,2) + "/" + Left(cPeriodo,4) )
aAdd( aLog[nAux] , oEmToAnsi(STR0098) + Space(15-len(STR0098)) + ": " + cSemana )
If nDestino == 2
	aAdd( aLog[nAux] , oEmToAnsi(STR0103) + Space(15-len(STR0103)) + ": " + Right(DTOS(dDataPag),2)+"/"+SubStr(DTOS(dDataPag),5,2)+"/"+Left(DTOS(dDataPag),4) )		
Endif

If len(aNaoExiste) > 0
	nAux ++
	aAdd( aLog , {} )
	aAdd( aTitle , oEmToAnsi(STR0091) )
	For nX := 1 to len(aNaoExiste)
		If Len(AllTrim(aNaoExiste[nX,2])) = 0
			aAdd( aLog[nAux] , aNaoExiste[nX,1] + ":" + STR0101 )			
		Else
			aAdd( aLog[nAux] , aNaoExiste[nX,1] + ":" + aNaoExiste[nX,2] )
		Endif
	Next nX	
Endif

If len(aImportados) > 0
	nAux ++
	aAdd( aLog , {} )
	aAdd( aTitle , oEmToAnsi(STR0086) )
	aAdd( aLog[nAux] , If( nDestino == 1 , oEmToAnsi(STR0087) , oEmToAnsi(STR0104) ) )
	aAdd( aLog[nAux] , replicate("-",130) )
	For nX := 1 to len(aImportados)
		If nDestino == 1		
			aAdd( aLog[nAux] , aImportados[nX,1] + Space(3) + aImportados[nX,2] + Space(2) + aImportados[nX,3] + Space(5) + StrZero(aImportados[nX,4],3) + Space(10) + Str(aImportados[nX,5],12,2) )
		Else
			aAdd( aLog[nAux] , aImportados[nX,1] + Space(3) + aImportados[nX,2] + Space(2) + aImportados[nX,3] + Space(5) + StrZero(aImportados[nX,4],3) + Space(10) + Str(aImportados[nX,5],12,2) + Space(8) + Str(aImportados[nX,6],12,2) )		
		Endif
	Next nX
Endif

If len(aNaoImportados) > 0
	nAux ++
	aAdd( aLog , {} )
	aAdd( aTitle , oEmToAnsi(STR0088) )
	aAdd( aLog[nAux] , oEmToAnsi(STR0089) )
	aAdd( aLog[nAux] , replicate("-",130) )
	For nX := 1 to len(aNaoImportados)
		aAdd( aLog[nAux] , aNaoImportados[nX,1] + Space(3) + aNaoImportados[nX,2] + Space(2) + aNaoImportados[nX,3] + Space(5) + aNaoImportados[nX,4] )
	Next nX
Endif

fMakeLog(aLog,aTitle,,,"GPM700"+DTOS(dDataBase),STR0090,"M","P",,.F.)//  "Log de Ocorrencias - Consignacao em Folha de Pagamento"

RestArea(aArea)

SRC->( DBCLOSEAREA() )
SRK->( DBCLOSEAREA() )

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fGeraArq  ºAutor  ³Kelly Soares        º Data ³  03/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera o arquivo de remessa para o banco, com o resultado     º±±
±±º          ³do processamento.                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³gpem700                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function fGeraArq(cArquivo)

If nTipoLay == 3 
	fGeraMod3(cArquivo)
Else
	fGeraOut(cArquivo)
EndIf

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gp700LinOk³ Autor ³Kelly Soares           ³ Data ³ 03/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Critica linha digitada                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³gpem700                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function gp700LinOk()
                                   
Local lRet := .T.

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gp700TudOk³ Autor ³Kelly Soares           ³ Data ³ 03/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³gpem700                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function gp700TudOk()

Local lRet := .T.

Return lRet
                                                                               
                                                                               
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fBuscaSRC ³ Autor ³Kelly Soares           ³ Data ³ 13/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Busca vinculo do funcionario com SRC.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³gpem700                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fBuscaSRC(cCpf,cChave)

Local nX
Local aArea := GetArea()
Local aCPF  := {}
Local nQtdLacto 

nValCalc    := 0
cFilDesc	:= ""
cMatDesc	:= ""

nIndSRA		:= RetOrder("SRA","RA_CIC+RA_FILIAL+RA_MAT")
SRV->( DBSELECTAREA('SRV') )
SRV->( DBSETORDER(1) )
SRV->( DBSEEK(xFilial('SRV')+left(cVerba,3) ))
nQtdLacto := VAL(SRV->RV_QTDLANC)   // QTDE O CODIGO PODE SER LANCADO

SRA->( DBSELECTAREA('SRA') )
SRA->( DBSETORDER(nIndSRA) )

SRC->( DBSELECTAREA('SRC') )
SRC->( DBSETORDER(2) )   // FILIAL + CCUSTO + MAT + VERBA + SEMANA + SEQ

If SRA->( DBSEEK(cCpf) )
	
	aCPF := {}	
	While SRA->( !Eof() ) .And. SRA->RA_CIC = cCpf
		aAdd(aCPF,{SRA->RA_FILIAL,SRA->RA_MAT,SRA->RA_CC,SRA->RA_NOME})
		SRA->( DbSkip() )
	Enddo

	For nX := 1 to Len(aCPF)         
			
		If SRC->( DbSeek(aCPF[nX,1]+aCPF[nX,3]+aCPF[nX,2]+cChave) )
		
			While !(SRC->( Eof() )) .and. ;
				   (SRC->RC_FILIAL+SRC->RC_CC+SRC->RC_MAT+SRC->RC_PD+SRC->RC_SEMANA == aCPF[nX,1]+aCPF[nX,3]+aCPF[nX,2]+cChave)
				If !nQtdLacto > 1 				   // SE A QTD PERMITIDA DE LACTO = 1 OU 0 
	 				nValCalc += SRC->RC_VALOR
						If Empty(cMatDesc)
							cFilDesc := aCPF[nX,1]
							cMatDesc := aCPF[nX,2]
						Endif
				Else
					If SRC->RC_VALOR = nValParcela     // VLR DO LACTO =  VLR PARCELA DA REMESSA
						nValCalc := SRC->RC_VALOR
							If Empty(cMatDesc)
								cFilDesc := aCPF[nX,1]
								cMatDesc := aCPF[nX,2]
							Endif 
					else
						If nConsVlr == 2 
							If SRC->RC_VALOR > nValParcela .and. SRC->RC_TIPO2 # 'I'   // VLR DO LACTO >  VLR PARCELA DA REMESSA E VERBA NAO FOR INFORMADA
								If !MsgYesNo(oEmToAnsi(STR0159)+ "  " + oEmToAnsi(STR0160)+ "  " + SRC->RC_FILIAL+ " - " + SRC->RC_MAT+ " - " + AllTrim(Upper(aCPF[nX,4])) + " - " + oEmToAnsi(STR0161)+ "  " + Str(SRC->RC_VALOR,10,2)+ "  " + oEmToAnsi(STR0162)+ "  " + str(nValParcela,10,2)) //"Atencao ## Confirma geracao pelo valor da parcela?"
									oCor := oVermelho
									Return				   
								EndIf					
									nValCalc := nValParcela
									If Empty(cMatDesc)
										cFilDesc := aCPF[nX,1]
										cMatDesc := aCPF[nX,2]
									Endif 
							EndIf	
						EndIf
					EndiF		
				Endif 
				SRC->( DbSkip() )
				
			Enddo		
		
		Endif
		
		If Empty(cMatDesc)
			oCor := oVermelho
		ElseIf nValCalc < nValParcela
			oCor := oAzul
		Else		
			oCor := oVerde
		Endif	

	Next nX
				
Else
	oCor := oVermelho
Endif

RestArea(aArea)

Return
                                                                               
                                                                               
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fFiltraDados³ Autor ³Kelly Soares        ³ Data ³ 13/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Filtra o browse de acordo com a opcao desejada.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 1 = Repasse, 2 = Nao Repasse, 3 = Vlr. Parcial, 4 = Todos  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³gpem700                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fFiltraDados(nOpcao,lSoFiltra)
                                                                               
Local nX
Local lCondicao                 
Local nOrdem := nUsado + 1

Default lSoFiltra := .F.

If !lSoFiltra	
	fJuntaTudo()
Endif	
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Faz o filtro                                     ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ */
For nX := 1 to len(aColsTudo)

	Do Case
		Case nOpcao == 1
			lCondicao := ( aColsTudo[nX,1] = oVerde )
		Case nOpcao == 2
			lCondicao := ( aColsTudo[nX,1] = oVermelho )
		Case nOpcao == 3
			lCondicao := ( aColsTudo[nX,1] = oAzul )
		Case nOpcao == 4
			lCondicao := .T.
	EndCase

	aAdd( If ( lCondicao , aCols , aColsAux ) , aColsTudo[nX] )

Next nX

aSort( aCols ,,, {|x,y| x[nOrdem] < y[nOrdem] } )

oGet:Goto(1)
oGet:oBrowse:Refresh(.T.)
                                                                               
If nOpcao == 1
	oBtnRep:Disable()
	oBtnNRep:Enable()
	oBtnParcial:Enable()
	oBtnTodos:Enable()
Elseif nOpcao == 2
	oBtnRep:Enable()
	oBtnNRep:Disable()
	oBtnParcial:Enable()
	oBtnTodos:Enable()
ELseif nOpcao == 3
 	oBtnRep:Enable()
	oBtnNRep:Enable()
	oBtnParcial:Disable()
	oBtnTodos:Enable()
Elseif nOpcao == 4
 	oBtnRep:Enable()
	oBtnNRep:Enable()
	oBtnParcial:Enable()
	oBtnTodos:Disable()
Endif

If Empty( aCols ) 
	oBtnDetalhe:Disable()
Else
	oBtnDetalhe:Enable()
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fJuntaTudo  ³ Autor ³Kelly Soares        ³ Data ³ 16/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Unifica as arrays                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gpem700                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fJuntaTudo()

Local nX
Local nOrdem := nUsado + 1
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Unifica as arrays                                ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ */
aColsTudo := aClone(aCols)
If len(aColsAux) > 0
	For nX := 1 to len(aColsAux)
		aAdd( aColsTudo , aColsAux[nX] )
	Next nX
Endif
aSort( aColsTudo ,,, {|x,y| x[nOrdem] < y[nOrdem] } )
aCols	 := {}
aColsAux := {}

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fVlrParc    ³ Autor ³Kelly Soares        ³ Data ³ 17/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Mostra os detalhes dos valores descontados parcialmente.   ³±±
±±³          ³ Acionada com a tecla de atalho F2.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gpem700                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fVlrParc(cCpf,cChave)

Local aArea := GetArea()

Local oDlg
Local oMain            
Local oGroup1
Local oGroup2
Local oGroup3
Local oFont1
Local oFont2a
Local oFont2b
Local oFont3

Local cFil  	:= '00'
Local cMat  	:= '000000'
Local cNome		:= oEmToAnsi(STR0133)
Local nPendente := Max(aCols[n,nUsado+2]-aCols[n,nUsado+3],0)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaração de arrays para dimensionar tela		         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}
Local aGDCoord		:= {}

nIndSRA := RetOrder("SRA","RA_CIC+RA_FILIAL+RA_MAT")

SRA->( DbSelectArea('SRA') )
SRA->( DbSetOrder(nIndSRA) )
If SRA->( DBSEEK(cCpf) )
	While SRA->( !Eof() ) .And. SRA->RA_CIC = cCpf
		If SRA->RA_FILIAL+SRA->RA_MAT = aCols[n,nUsado+4]+aCols[n,nUsado+5]
			cFil  := SRA->RA_FILIAL
			cMat  := SRA->RA_MAT
			cNome := SRA->RA_NOME
		Endif
		SRA->( DbSkip()	)
	Enddo
Endif

DEFINE FONT oFont1     NAME "Arial"    		SIZE 0,-11 BOLD
DEFINE FONT oFont2a    NAME "Arial"    		SIZE 0,-12
DEFINE FONT oFont2b    NAME "Courier New"   SIZE 0,-13 BOLD
DEFINE FONT oFont3     NAME "Arial"    		SIZE 0,-13 BOLD

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta as Dimensoes dos Objetos         					   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
aAdvSize		:= MsAdvSize()
aAdvSize[5]	:=	(aAdvSize[5]/100) * 60	//horizontal
aAdvSize[6]	:=  (aAdvSize[6]/100) * 60	//Vertical
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 }					 
aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
aObjSize	:= MsObjSize( aInfoAdvSize , aObjCoords )
aGdCoord	:= { (aObjSize[1,1]+3), (aObjSize[1,2]+5), (((aObjSize[1,3])/100)*45), (((aObjSize[1,4])/100)*58) }	//1,3 Vertical /1,4 Horizontal

DEFINE MSDIALOG oDlg TITLE STR0125 FROM aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMain PIXEL
	
	// FUNCIONARIO
	@aGdCoord[1],aGdCoord[2] GROUP oGroup1 TO (((aObjSize[1,3])/100)*15),aGdCoord[4] PROMPT OemToAnsi(STR0127) OF oDlg PIXEL
	oGroup1:oFont := oFont1	
	@(((aObjSize[1,3])/100)*9),aGdCoord[2]+10  Say cFil+" / "+cMat+" - "+cNome		PIXEL FONT oFont3 COLOR CLR_BLUE

	// PARCELA
	@(((aObjSize[1,3])/100)*20),aGdCoord[2] GROUP oGroup2 TO aGdCoord[3],(((aObjSize[1,4])/100)*22) PROMPT OemToAnsi(STR0085) OF oDlg PIXEL
	oGroup2:oFont := oFont1	
	
	@(((aObjSize[1,3])/100)*28),aGdCoord[2]+5   Say oEmToAnsi(STR0128)	PIXEL FONT oFont2a COLOR CLR_BLUE 	// Numero
	@(((aObjSize[1,3])/100)*28),aGdCoord[2]+35  Say aCols[n,nCpPAR+1]		PIXEL FONT oFont2b COLOR CLR_BLUE
	
	@(((aObjSize[1,3])/100)*35),aGdCoord[2]+5   Say OemToAnsi(STR0129)	PIXEL FONT oFont2a COLOR CLR_BLUE	// Valor
	@(((aObjSize[1,3])/100)*35),aGdCoord[2]+35  Say aCols[n,nUsado+2] 	PIXEL FONT oFont2b COLOR CLR_BLUE PICTURE '!@E 999,999.99'

	// FOLHA
	@(((aObjSize[1,3])/100)*20),(((aObjSize[1,4])/100)*24) GROUP oGroup3 TO aGdCoord[3],aGdCoord[4] 		PROMPT OemToAnsi(STR0130) OF oDlg PIXEL
	oGroup3:oFont := oFont1	

	@(((aObjSize[1,3])/100)*28),(((aObjSize[1,4])/100)*26)  Say oEmToAnsi(STR0131)	   	PIXEL FONT oFont2a COLOR CLR_BLUE   // Descontado
	@(((aObjSize[1,3])/100)*28),(((aObjSize[1,4])/100)*38)  Say aCols[n,nUsado+3]		PIXEL FONT oFont2b COLOR CLR_BLUE PICTURE '!@E 999,999.99'

	@(((aObjSize[1,3])/100)*35),(((aObjSize[1,4])/100)*26)  Say OemToAnsi(STR0132)		PIXEL FONT oFont2a COLOR CLR_BLUE  // Pendente
	@(((aObjSize[1,3])/100)*35),(((aObjSize[1,4])/100)*38)  Say nPendente				PIXEL FONT oFont2b COLOR CLR_BLUE PICTURE '!@E 999,999.99'
                                         
	@(((aObjSize[1,3])/100)*50),(aGdCoord[4]-aGdCoord[1])-40  BUTTON OemToAnsi(STR0042) 	SIZE 040,012 ACTION ( oDlg:End() ) PIXEL

ACTIVATE MSDIALOG oDlg CENTERED

RestArea(aArea)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MyAppend ºAutor  ³Microsiga           º Data ³  12-05-02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MyAppend(cAlias,cFile)

Local aStru, ni, uValue, nTam

USE &cFile ALIAS XXX SHARED NEW VIA __LocalDriver
DbGotop()                                 
aStru := DbStruct()
While !XXX->(Eof())
	RecLock(cAlias,.t.)
	For ni := 1 to Len(aStru)
	uValue := XXX->(FieldGet(ni))
	IF aStru[ni,2] == "N"
		ntam := aStru[ni,3] - IIF(aStru[ni,4] > 0,aStru[ni,4]+1,0)
		IF uValue > ((10 ** nTam) - (1/(10**aStru[ni,4])) )
			uValue := 0
		Endif
	Endif   
	(cAlias)->(FieldPut(FieldPos(aStru[ni,1]),uValue))
	Next  
	(cAlias)->(MsUnlock())
	XXX->(dbSkip())
End
DbSelectArea("XXX")
DbCloseArea()
DbSelectArea(cAlias)
Return( NIL )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GP700ALT    ³ Autor ³Marcelo Silveira    ³ Data ³ 23/04/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Altera a linha do arquivo conforme na posicao e conteudo   ³±±
±±³          ³ definidos no arquivo de layout.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cTipo = H, D ou T (Header, Detalhe ou Trailler)            ³±±
±±³          ³ cLine = Linha que sera alterada                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gpem700                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GP700ALT( cTipo, cLine )

Local i         := 0
Local nPos      := 0
Local nPosAnt   := 0
Local nPosIni   := 0
Local nCount    := 0
Local cNewLine  := cLine	
Local nTamLine  := Len( cLine )
Local lConteudo := .T.

Private xConteudo

For i := 1 To Len( aArqConfig )
	nPos := aScan( aArqConfig, {|x| x[1] == cTipo }, nCount+1 )
	If nPos > 0 .And. nPos # nPosAnt

		// Interrompe processamento caso a formula do arquivo nao possa ser executada corretamente
		// Se utilizarem a funcao GP700ALT sem conteudo, altera para TEXTO = VAZIO para forcar erro e avisar o usuario
		If Empty( aArqConfig[nPos][4] )
			aArqConfig[nPos][4] := 'VAZIO'
		EndIf
		lExeFormOk	:= CheckExecForm( aArqConfig[nPos][4], .t. )

		IF lExeFormOk
			lConteudo	:= fa150Orig( aArqConfig[nPos][4] )
			If nTipoLay <> 3 .and. SubStr(cNewLine,8,1) == "1"
				xConteudo := SPACE(LEN(aArqConfig[nPos][4])-4)
			EndIF
			If lConteudo
				nPosIni := aArqConfig[nPos][2]
				If nPosIni > 1
					cNewLine := SubStr( cNewLine, 1, nPosIni-1 )
					If ValType( xConteudo ) == "N"
						cNewLine += Alltrim( str( xConteudo ) ) + SubStr( cLine, aArqConfig[nPos][3]+1, nTamLine )
					Else
						cNewLine += xConteudo + SubStr( cLine, aArqConfig[nPos][3]+1, nTamLine )
					EndIf
					nPosAnt  := nPos
				Else					
					If ValType( xConteudo ) == "N"
						cNewLine := Alltrim( str( xConteudo ) ) + SubStr( cLine, aArqConfig[nPos][3]+1, nTamLine )
					Else
						cNewLine := xConteudo + SubStr( cLine, aArqConfig[nPos][3]+1, nTamLine )
					EndIf
					nPosAnt  := nPos					
				EndIf
			EndIf
		Else
			Exit
		EndIf
	Else
		Exit
	EndIf		
	nCount  := nPos		
Next

Return( cNewLine )

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ MenuDef		³Autor³  Luiz Gustavo     ³ Data ³18/12/2006³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Isola opcoes de menu para que as opcoes da rotina possam    ³
³          ³ser lidas pelas bibliotecas Framework da Versao 9.12 .      ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEM700                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/   

Static Function MenuDef()

Local aRotina :=   {  { STR0031   , 'fManutTRB' , 0 , 3 } ,;  	//'Incluir'
					  { STR0032   , 'fManutTRB' , 0 , 4 } ,;   	//'Alterar' 
     				  { STR0033   , 'fExcTRB'   , 0 , 4 } ,;  	//'Excluir'
     				  { STR0059   , 'fChamaProc', 0 , 6 } ,;  	//'Importar Dados'  
     				  { STR0060   , 'fChamaProc', 0 , 7 } }  	//'Gerar Remessa'  
Return aRotina  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPEM700   ºAutor  ³Valdeci Lira        º Data ³  18/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Deleta o grupo de perguntas GP700A e GP700B, para recria-loº±±
±±º          ³acima. Procedimento necessario porque o atusx brasil esta   º±±
±±º          ³diferente do correto                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function DelGroupSx1()
Local cChave	:= "GP700A/GP700B"
Local aArea		:= getArea()  
    
	If !(cPaisLoc $ "MEX/BOL/PTG")
		dbSelectArea("SX1")
		SX1->(dbSetOrder(RetOrder( "X1_GRUPO+X1_ORDEM" )))			
		If (SX1->(dbSeek( "GP700A" ))) 
			If "PROCESSO" $ UPPER(SX1->X1_PERGUNT)
				While AllTrim(SX1->X1_GRUPO) $ cChave
					SX1->( RecLock( "SX1" , .F. , .T. ) )
					SX1->( dbDelete()) 
					SX1->( MsUnLock())     
					SX1->( dbSkip())
				End While
			EndIf
		EndIf   
	EndIf	          
RestArea(aArea)	
Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fGeraOut  ºAutor  ³Kelly Soares        º Data ³  03/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera o arquivo de remessa para o banco, com o resultado     º±±
±±º          ³do processamento.                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³gpem700                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function fGeraOut(cArquivo)

Local nX,nY
Local nHdlSaida
Local nCabec 	:= len(aHDArq)
Local nRodape	:= len(aTRArq)
Local nLInha    := 0
Local cLinha	:= ""
Local cConteudo := ""
Local cNovoValor := ""
Local cParam := (SuperGetMv("MV_ATCNAB",NIL,.T.) == .T. )
Local cContAux := ""

If !MsgYesNo( STR0122 ) //"Confirma a geracao do arquivo remessa ?"
	Return
Endif

If File(cArquivo)
	fErase(cArquivo) // Deleta o arquivo, caso ele ja exista
Endif
nHdlSaida := MSFCREATE(cArquivo,FC_NORMAL)
If nHdlSaida == -1   .or. fError() # 0 
	Help(" ",1,"SAVECONS")
	Return /*Encerra processamento, não foi possível gerar o arquivo.*/
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava o header             	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to nCabec
	cConteudo := aHdArq[nX]
	
	// Atualiza o campo "Codigo Remessa/Retorno" de acordo com pergunte
	If ( nCpCOD > 0 ) .and. ( nX = nOrdCOD ) .and. !Empty(cPergRem)
		cConteudo := SubStr(aHdArq[nX],1,nCpCOD-1) + SubStr(cPergRem,1,nTamCOD) + SubStr(aHdArq[nX],nCpCOD+1)		
	Endif
	// Atualiza o campo "Tipo de Pagto" de acordo com pergunte
	If ( nCpPAG > 0 ) .and. ( nX = nOrdPAG ) .and. !Empty(cPergPag)
		cConteudo := SubStr(cConteudo,1,nCpPAG-1) + SubStr(cPergPag,1,nTamPAG) + SubStr(cConteudo,nCpPAG+2)
	Endif		
	fWrite( nHdlSaida , cConteudo )	
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava o detalhe            	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
fJuntaTudo()
For nX := 1 to len(aColsTudo)
	For nY := 2 to nUsado
		cLinha += aColsTudo[nX][nY]	
	Next nY	
	cLinha += Chr(13) + Chr(10)
	fWrite( nHdlSaida , cLinha )
	cLinha := ""
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava o trailler           	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to nRodape           
	cConteudo := aTRArq[nX]
		      
	nLinha    := Len(cConteudo) - 2 //Tamanho da linha sem o retorno
	cNovoValor := SPACE ( nTamVLRN )
	
    If ! SubStr(cConteudo,4,4) == "9999"  // atualizar somente quando NAO for registro trailer de arquivo

		IF cParam == .T.
			
			// Total das parcelas enviadas
			cContAux	:= SUBSTR(cConteudo,22,5)
			cConteudo := StrTran(cConteudo,cContAux,STRZERO(nQtdParc,5))
			
			// QTDE DE PARCELAS CONSIGNADAS
			cConteudo := SubStr(cConteudo,1,nCpQTD-1) + StrZero(nQtConsig,nTamQTD) + SubStr(cConteudo,nCpQTD+nTamQTD)
			// QTDE DE PARCELAS NAO CONSIGNADAS	
			cConteudo := SubStr(cConteudo,1,nCpQTDN-1) + StrZero(nQtNConsig,nTamQTDN) + SubStr(cConteudo,nCpQTDN+nTamQTDN)
			// VALOR TOTAL DE PARCELAS CONSIGNADAS
			If nDecVLR > 0
				If Empty(cFormato)
					cNovoValor := StrZero ( nVlConsig*100 , nTamVLR )
				Else
					cResto := If(nVlConsig > 0,StrZero(Mod(nVlConsig,NoRound(nVlConsig,0)),4,2),"00")
					cNovoValor := StrZero ( Int(nVlConsig) , nTamVLR - nDecVLR - 1 ) + cFormato + ;
							  	  SubStr  ( cResto , At(cFormato,cResto)+1 )
				Endif
			Else
				cNovoValor := StrZero ( Int(nVlConsig*100) , nTamVLR )
			Endif
	   		
	   		// 	Total dos Valores das Parcelas
			cConteudo	:= SubStr(cConteudo,1,nCpVLR-1) + cNovoValor + SubStr(cConteudo,nCpVLR+nTamVLR)
			cContAux	:= SUBSTR(cConteudo,27,15)
			cNovoValor := SubStr(cConteudo,47,15) 
			cConteudo := StrTran(cConteudo,cContAux,cNovoValor)	
			
			// VALOR TOTAL DE PARCELAS NAO CONSIGNADAS
			If nDecVLRN > 0
				If Empty(cFormato)
					cNovoValor := StrZero ( nVlNConsig*100 , nTamVLRN )
				Else
					cResto := If(nVlNConsig > 0,StrZero(Mod(nVlNConsig,NoRound(nVlNConsig,0)),4,2),"00")
					cNovoValor := StrZero ( Int(nVlNConsig) , nTamVLRN - nDecVLRN - 1 ) + cFormato + ;
							      SubStr  ( cResto , At(cFormato,cResto)+1 )
				Endif
			Else
				cNovoValor := StrZero ( Int(nVlNConsig*100) , nTamVLRN )
		  	Endif
		  
			cConteudo	:= SubStr(cConteudo,1,nCpVLRN-1) + cNovoValor + SubStr(cConteudo,nCpVLRN+nTamVLRN)
		Endif     
	
	Else  
		cConteudo	:= SubStr(cConteudo,1,nCpVLRN-1) + cNovoValor + SubStr(cConteudo,nCpVLRN+nTamVLRN)  		
    
    Endif
   
	fWrite( nHdlSaida , cConteudo )
       
Next nX

fClose(nHdlSaida)

MSGINFO( STR0023 + Chr(10) + Upper(cArqSaida) ) //## Arquivo gerado com sucesso!

fFiltraDados(4,.T.)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fGeraMod3 ºAutor  ³Kelly Soares        º Data ³  03/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera o arquivo de remessa para o banco, com o resultado     º±±
±±º          ³do processamento.                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³gpem700                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function fGeraMod3(cArquivo)

Local nX,nY,nZ,nTrlt 
Local nHdlSaida
Local nCabec 	:= len(aHDArq)
Local nRodape	:= len(aTRArq)
Local nLInha    := 0
Local cLinha	:= ""
Local cConteudo := ""
Local cNovoValor:= ""        
Local nHdLote 	:= len(aHDLt)

If !MsgYesNo( STR0122 ) //"Confirma a geracao do arquivo remessa ?"
	Return
Endif

If File(cArquivo)
	fErase(cArquivo) // Deleta o arquivo, caso ele ja exista
Endif
nHdlSaida := MSFCREATE(cArquivo,FC_NORMAL)
If nHdlSaida == -1   .or. fError() # 0 
	Help(" ",1,"SAVECONS")
	Return /*Encerra processamento, não foi possível gerar o arquivo.*/
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  Unifica as arrays para geracao do Detalhe   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

fJuntaTudo()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava o header de arquivo  	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to nCabec
	cConteudo := aHdArq[nX,1] 
	// Atualiza o campo "Codigo Remessa/Retorno" de acordo com pergunte
	If ( nCpCOD > 0 ) .and. ( nX = nOrdCOD ) .and. !Empty(cPergRem)
		cConteudo := SubStr(aHdArq[nX,1],1,nCpCOD-1) + SubStr(cPergRem,1,nTamCOD) + SubStr(aHdArq[nX,1],nCpCOD+1)		
	Endif

	fWrite( nHdlSaida , cConteudo )	

Next nX


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava o header de lote     	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to nHdLote
	cConteudo := aHdLt[nX,1] 
	nLote	  := aHdLt[nX,2] 

	// Atualiza o campo "Tipo de Pagto" de acordo com pergunte
	If ( nCpPAG > 0 ) .and. !Empty(cPergPag)
		cConteudo := SubStr(cConteudo,1,nCpPAG-1) + SubStr(cPergPag,1,nTamPAG) + SubStr(cConteudo,nCpPAG+2)
	Endif		

	fWrite( nHdlSaida , cConteudo )	


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava o detalhe do lote       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nZ := 1 to len(aColsTudo)
			If aColsTudo[nZ,3] == nLote
				For nY := 2 to nUsado
					cLinha += aColsTudo[nZ][nY]	
				Next nY	
			  
				cLinha += Chr(13) + Chr(10)
				fWrite( nHdlSaida , cLinha )
				cLinha := ""
			EndIf
		Next nZ


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava o trailler lote     	  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nTrlt := 1 to len(aTRLt)          
		If aTRLt[nTrlt,2] == nLote      

			cConteudo	:= aTRLt[nTrlt,1]
			nVlConsig	:= aTRLt[nTrlt,4] //Valor Consignado
			nQtConsig	:= aTRLt[nTrlt,5] //Quantidade Consignada
			nVlNConsig	:= aTRLt[nTrlt,6] //Valor Nao Consignado
			nQtNConsig	:= aTRLt[nTrlt,7] //Quantidade Nao Consignada
			      
			nLinha    	:= Len(cConteudo) - 2 //Tamanho da linha sem o retorno
	
			// QTDE DE PARCELAS CONSIGNADAS
			cConteudo := SubStr(cConteudo,1,nCpQTD-1) + StrZero(nQtConsig,nTamQTD) + SubStr(cConteudo,nCpQTD+nTamQTD)
			// QTDE DE PARCELAS NAO CONSIGNADAS	
			cConteudo := SubStr(cConteudo,1,nCpQTDN-1) + StrZero(nQtNConsig,nTamQTDN) + SubStr(cConteudo,nCpQTDN+nTamQTDN)
			// VALOR TOTAL DE PARCELAS CONSIGNADAS
			If nDecVLR > 0
				If Empty(cFormato)
					cNovoValor := StrZero ( nVlConsig*100 , nTamVLR )
				Else
					cResto := If(nVlConsig > 0,StrZero(Mod(nVlConsig,NoRound(nVlConsig,0)),4,2),"00")
					cNovoValor := StrZero ( Int(nVlConsig) , nTamVLR - nDecVLR - 1 ) + cFormato +  SubStr  ( cResto , At(cFormato,cResto)+1 )
				Endif
			Else
				cNovoValor := StrZero ( Int(nVlConsig*100) , nTamVLR )
			Endif
			
			cConteudo	:= SubStr(cConteudo,1,nCpVLR-1) + cNovoValor + SubStr(cConteudo,nCpVLR+nTamVLR)
		
			// VALOR TOTAL DE PARCELAS NAO CONSIGNADAS
			If nDecVLRN > 0
				If Empty(cFormato)
					cNovoValor := StrZero ( nVlNConsig*100 , nTamVLRN )
				Else
					cResto := If(nVlNConsig > 0,StrZero(Mod(nVlNConsig,NoRound(nVlNConsig,0)),4,2),"00")
					cNovoValor := StrZero ( Int(nVlNConsig) , nTamVLRN - nDecVLRN - 1 ) + cFormato + ;
							      SubStr  ( cResto , At(cFormato,cResto)+1 )
				Endif
			Else
				cNovoValor := StrZero ( Int(nVlNConsig*100) , nTamVLRN )
			Endif
	
			cConteudo	:= SubStr(cConteudo,1,nCpVLRN-1) + cNovoValor + SubStr(cConteudo,nCpVLRN+nTamVLRN)	
	
			fWrite( nHdlSaida , cConteudo )
	    
		EndIf
		
	Next nTrlt

Next nX                        

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava o trailler de arquivo   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to nRodape           
	cConteudo := aTRArq[nX,1]      
	nLinha    := Len(cConteudo) - 2 //Tamanho da linha sem o retorno

	If cTrailler1 $ 'DF' .and. ( SubStr(cConteudo,4,4) == "9999" )   // se for modelo 3 e registro trailler de arquivo, paginar apenas ate a 29 posicao. Demais posicao, de acordo com layout, gerar 'brancos'
	    cConteudo	:= SubStr(cConteudo,1,29) + Space(nLinha-29) + Chr(13) + Chr(10)
	else
		cConteudo	:= SubStr(cConteudo,1,nCpVLRN-1) + cNovoValor + SubStr(cConteudo,nCpVLRN+nTamVLRN)			
	EndIf
	    
	fWrite( nHdlSaida , cConteudo )
   
Next nX

fClose(nHdlSaida)


MSGINFO( STR0023 + Chr(10) + Upper(cArqSaida) ) //## Arquivo gerado com sucesso!

fFiltraDados(4,.T.)

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fGravaItemºAutor  ³Luis Artuso         º Data ³  06/06/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Grava Item e Classe de valor.                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function fGravaItem(cAlias , aItens , nPos)

Local cItem		:=	""
Local cGrava	:=	""
Local aCampos	:=	{}
Local nX		:=	0
Local nLen		:= 	0

AADD(aCampos , "ITEM")
AADD(aCampos , "CLVL")

nLen	:=	LEN(aCampos)

For nX := 1 to nLen

	cGrava	:=	cAlias + "->" + SUBSTR(cAlias , 2 , 2) + "_" + aCampos[nX]
	cItem	:=	aItens[nPos]

	If ( RecLock(cAlias , .F.) )

		&cGrava	:=	cItem
		( cAlias )->( MsUnlock() )
		
	EndIf
	
	++nPos

Next

Return