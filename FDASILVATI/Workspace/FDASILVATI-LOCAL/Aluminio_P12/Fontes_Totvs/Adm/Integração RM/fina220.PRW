#INCLUDE "PROTHEUS.CH"
#INCLUDE "FINA220.CH"
#DEFINE nPercAlt 2.4

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ FINA220  ณ Autor ณ Cesar Augusto Bianchi ณ Data ณ 02/12/08 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณObjetivos ณ               Rotina de Caixa-Tesouraria.      			  ณฑฑ
ฑฑณ          ณ*Permite realizar a baixa de um ou mais titulos atraves das ณฑฑ
ฑฑณ          ณ formas de pagamento existentes em MV_FINFPGT.              ณฑฑ
ฑฑณ          ณ*Permite realizar o preenchimento automatico dos cheques utiณฑฑ
ฑฑณ          ณ zados, atraves da integracao com equipamentos perifericos. ณฑฑ
ฑฑณ          ณ*Permite realizar a baixar de titulos de diferentes clientesณฑฑ
ฑฑณ          ณ atraves de uma unica operacao e um unico cheque/cartao.	  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ FINA220()                                                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ SIGAFIN - Contas a Receber                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณProgramador ณ Data   ณ BOPS ณ  Motivo da Alteracao                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณCesarBianchiณ02.12.08ณXXXXXXณaCols Substituido por aLinhas por conflitoณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function FINA220()
Local lInicia    := .T.
Private cLoteCx  := ""
Private lUsaCmc7 := .F.
Private nHdlECF  := 1
Private nHdlCH   := 1
Private nHdlCMC7 := 1
Private nHdlOpt  := 1
Private cArqTRC   	:=  ''     			    //Path do arquivo de trabalho TRC
Private cIndTRC1 	:=  ''                  //Path do arquivo de indice1 do arquivo TRC
Private cArqTRB  	:=  ''     			    //Path do arquivo de trabalho TRB
Private cIndTRB1 	:=  ''               	//Path do arquivo de indice1 do arquivo TRB
Private cNumRa		:=  ''					//Armazena o Numero do Registro Academico do Aluno (Somente MV_RMCLASS .T.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณNao permite inicializar a rotina se nao for integracao Protheus x Classisณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !GetNewPar("MV_RMCLASS",.F.)
	lInicia := .F.
	Aviso(STR0120,STR0208,{STR0005})
EndIf
                                               
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณValida se o ambiente possui a UPDATE       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
lInicia := iif(lInicia,Fn220Upd(),.F.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se data limite operacoes OKณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lInicia .and. SuperGetMv("MV_BXDTFIN",,"1") == "2" .and.!DtMovFin()
	lInicia := .F.
Endif
                                                
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se o caixa esta OKณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
lInicia := iif(lInicia,Fn220CxaOk(),.F.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณValida se interface utilizada eh SIGAADV       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if lInicia .and. SetMdiChild()
	Aviso(STR0002,STR0003+ STR0004,{STR0005})
	lInicia := .F.
elseif lInicia .and. SetMdiChild() == .F.
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณOBS: SECAO DEVE SER REMOVIDA DESTE FONTE         ณ
	//ณE UTILIZADA NA INICIALIZACAO DO MODULO SIGAFIN   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Fn220OpenD()	
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a interface grafica com o usuario        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
iif(lInicia,Fn220Run(),Nil)                         

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณOBS: SECAO DEVE SER REMOVIDA DESTE FONTE         ณ
//ณE UTILIZADA NA FINALIZACAO DO MODULO SIGAFIN     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
iif(lInicia,Fn220ClosD(),Nil)   

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณElimina os arquivos temporariosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
iif(Select('TRC')>0,TRC->(dbCloseArea()),Nil)                                       
Iif(File(cArqTRC + GetDBExtension()),FErase(cArqTRC  + GetDBExtension()) ,Nil)
Iif(File(cIndTRC1 + OrdBagExt())    ,FErase(cIndTRC1 + OrdBagExt()     ) ,Nil) 
Iif(Select('TRB')>0,TRB->(dbCloseArea()),Nil)                                       
Iif(File(cArqTRB + GetDBExtension()),FErase(cArqTRB  + GetDBExtension()) ,Nil)
Iif(File(cIndTRB1 + OrdBagExt())    ,FErase(cIndTRB1 + OrdBagExt()     ) ,Nil) 
Fn220DsbKy() 

Return   

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFN220OpenDบAutor  ณCesar A. Bianchi    บ Data ณ  17/12/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao tipo "Open Devices" necessaria para fazer a iniciali-บฑฑ
ฑฑบ          ณzacao dos perifericos utilizados na rotina FINA220.         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObservac. ณFuncoes utilizadas pertencem ao modulo SIGALOJA-LOJXECF.PRW บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function FN220OpenD()                                               

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณImpressora ECF             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if !Empty(LJGetStation("IMPFISC"))
	nHdlECF  := IFAbrir( LJGetStation("IMPFISC") , LJGetStation("PORTIF" ) )
	iif(nHdlECF  <> 0,msgInfo(STR0006),Nil)
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณImpressora de Cheques          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if !Empty(LJGetStation("IMPCHQ"))
	nHdlCH   := CHAbrir( LJGetStation("IMPCHQ")  , LJGetStation("PORTCHQ") )
	iif(nHdlCH   <> 0,msgInfo(STR0007),Nil)
endif
	                                        
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณLeitor de Cheques CMC7         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if !Empty(LJGetStation("CMC7"))
	nHdlCMC7 := CMC7Abr(LJGetStation("CMC7")     , LJGetStation("PORTMC7") ) 
	lUsaCmc7 := iif(nHdlCMC7 <> 0,msgInfo(STR0008),.T.)
endif
                                        
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณLeitor Optico       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if !Empty(LJGetStation("OPTICO"))
	nHdlOpt  := LeitorAbr(LJGetStation("OPTICO") , LJGetStation("PORTOPT") )
	iif(nHdlOpt  <> 0,msgInfo(STR0009),Nil)
endif	

Return
                                                     
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFN220ClosDบAutor  ณCesar A. Bianchi    บ Data ณ  17/12/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao do tipo "Close Devices" necessaria para fazer a fina-บฑฑ
ฑฑบ          ณlizacao dos perifericos utilizados na rotina FINA220.       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function Fn220ClosD()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFinaliza os perifericos utilizados.              ณ
//ณ1* Impressora de Cheques                         ณ
//ณ2* Impressora Fiscal                             ณ
//ณ3* Leitor CMC7                                   ณ
//ณ4* Leitor Optico                                 ณ
//ณ=================================================|
//ณFUNCOES PADRAO MODULO SIGALOJA - LOJAXFUNB ATUAL ณ
//ณ=================================================ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

iif(nHdlECF = 0	,IFFechar( nHdlECF , LJGetStation("PORTIF"))	,Nil)  	//::Impressora ECF (autenticadora)
iif(nHdlCH = 0	,CHFechar(  nHdlCH , LJGetStation("PORTCHQ"))	,Nil) 	//::Impressora de Cheques
iif(nHdlCMC7 = 0,CMC7Fec( nHdlCMC7 , LJGetStation("PORTMC7"))	,Nil)	//::Leitor de Cheques CMC7
iif(nHdlOpt = 0	,LeitorFec(nHdlOpt , LJGetStation("PORTOPT"))	,Nil)	//::Leitor Optico (Cod Barras)
  
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220CxaOkบAutor  ณCesar A. Bianchi    บ Data ณ  02/12/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se o caixa foi aberto pelo Operador ou Supervisor  บฑฑ
ฑฑบ          ณna data/hora corrente e se o operador nao esta bloqueado na บฑฑ
ฑฑบ          ณFID.														  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ Logico - .T. Se caixa esta aberto para utilizacao          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220CxaOk()
Local aArea := getArea()
Local lRet   := .T.
Local cQuery := ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se o operador nao esta bloqueado (FID)ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := " SELECT COUNT(*) BLOQUEADO FROM " + retsqlname('FID') + " FID "
cQuery += " WHERE FID.FID_FILIAL = '" + xFilial('FID') + "'"
cQuery += " 	AND FID.FID_USER = '" + __cUserID + "'"
cQuery += " 	AND FID.FID_BLOQ = '2' "
cQuery += " 	AND FID.D_E_L_E_T_ = ' '"
cQuery := ChangeQuery(cQuery)
iif(Select('TMP')>0,TMP->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TMP", .F., .T.)
if TMP->BLOQUEADO <= 0
	lRet := .F.
	Aviso(STR0010,STR0011 + cUserName + STR0012 ,{STR0005})	
endif
SQL->(dbCloseArea())

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca por uma ocorrencia que comprove o caixa em abertoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if lRet
	cQuery := "SELECT FIB.FIB_LOTE LOTE, FIB.FIB_ENCER ENCER FROM " + retsqlname('FIB') + " FIB "
	cQuery += " WHERE FIB.FIB_FILIAL = '" + xFilial('FIB') +  "'"
	cQuery += " 	AND FIB.FIB_USER = '" + __cUserID + "'"
	cQuery += " 	AND (FIB.FIB_DTABR <= '" + DTOS(dDataBase) + "'" 
	cQuery += "			OR FIB.FIB_DTABR = '" + DTOS(dDataBase) + "'
	cQuery += " 		AND FIB.FIB_HRABR <= '" + Time() + "')"
	cQuery += " 	AND FIB.FIB_DTFCH = ' ' "
	cQuery += " 	AND FIB.FIB_HRFCH = ' ' "
	cQuery += " 	AND FIB.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	iif(Select('TMP')>0,TMP->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TMP", .F., .T.)
	  
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica se o caixa esta abertoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If !Empty(TMP->LOTE)
		If alltrim(TMP->ENCER) == '1'
			Aviso(STR0141,STR0142,{STR0005}) //"O Caixa ja esta encerrado para o usuแrio corrente. Impossํvel realizar novas transa็๕es."
			lRet := .F.
		else
			lRet := .T.
			cLoteCx := alltrim(TMP->LOTE)
		Endif
	else
		Aviso(STR0013,STR0014 + __cUserID + " " + cUserName,{STR0005})   //"Nใo existe caixa em aberto para o usuแrio: "
		lRet := .F.
	endif
	TMP->(dbCloseArea())
endif

RestArea(aArea)	
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220Run  บAutor  ณCesar A. Bianchi    บ Data ณ  12/02/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta a interface grafica da rotina de Caixa-Tesouraria.    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220Run()
Local cMV_FINFPGT := GetNewPar("MV_FINFPGT","1|2|3|4|5|6|")	//Variavel com as formas de pagamento utilizados pela rotina
Local aFormasPg := {}									//Variavel com as formas de pagamento utilizados pela rotina
Local aCores    := Fn220LegCor()
Local nTop
Local nDown
Local nLeft
Local nRight

Private lEnablePsq := GetNewPar('MV_FINPSQ',.T.)       //Vaveiral com o conteudo do parametro MV_FINPSQ. Utiliza ou nao o intervalo de vencimento.
Private oTela 											//Objeto tipo "Dialog" - Tela Principal
Private oBox1											//Objeto tipo "Box" - Cliente
Private oBox2											//Objeto tipo "Box" - Titulos pendentes
Private oBox3											//Objeto tipo "Box" - Efetuar pagamento
Private oBox4											//Objeto tipo "Box" - Forma de pagamento
Private oBox5											//Objeto tipo "Box" - "Intervalo de Vencimento"		
Private oSayCodCli										//Objeto tipo "Say" - Cod Cliente
Private oSayNomCli										//Objeto tipo "Say" - Nom Cliente
Private oSayIntDe										//Objeto tipo "Say" - Vencimento De:
Private oSayIntAt										//Objeto tipo "Say" - Vencimento Ate:
Private oSayDtPgto										//Objeto tipo "Say" - Data Pagamento
Private oSayVlrSld										//Objeto tipo "Say" - Valor Nominal
Private oSayVlrDes										//Objeto tipo "Say" - Valor Desconto
Private oSayVlrMul										//Objeto tipo "Say" - Valor Multa
Private oSayVlrTot										//Objeto tipo "Say" - Valor Total
Private oSayVlrRec										//Objeto tipo "Say" - Valor Recebido
Private oSayVlrTrc										//Objeto tipo "Say" - Valor Troco
Private oSayFrmPgt										//Objeto tipo "Say" - Forma de Pagamento 
Private oSayTitPre 										//Objeto tipo "Get" - Prefixo do titulo procurado	
Private oSayTitNum 										//Objeto tipo "Get" - Numero do titulo procurado
Private oSayTitPar 										//Objeto tipo "Get" - Parcela do titulo procurado
Private oSayTitTip 										//Objeto tipo "Get" - Tipo do titulo procurado
Private oFontBold										//Objeto tipo "Font" - Arial/Negrito
Private oGetCodCli										//Objeto tipo "Get" - Cod Cliente
Private oGetNomCli										//Objeto tipo "Get" - Nome Cliente
Private oGetDatDe										//Objeto tipo "Get" - Vencimento De:
Private oGetDatAt										//Objeto tipo "Get" - Vencimento Ate:
Private oGetDtPgto										//Objeto tipo "Get" - Data Pagamento
Private oGetVlrSld										//Objeto tipo "Get" - Valor Saldo
Private oGetVlrDes										//Objeto tipo "Get" - Valor Desconto
Private oGetVlrMul										//Objeto tipo "Get" - Valor Multa
Private oGetVlrTot										//Objeto tipo "Get" - Valor Total
Private oGetVlrJur										//Objeto tipo "Get" - Valor Juros
Private oGetVlrRec										//Objeto tipo "Get" - Valor Recebido
Private oGetVlrTrc										//Objeto tipo "Get" - Valor Troco               
Private oGetTitPre 										//Objeto tipo "Get" - Prefixo do titulo procurado	
Private oGetTitNum 										//Objeto tipo "Get" - Numero do titulo procurado
Private oGetTitPar 										//Objeto tipo "Get" - Parcela do titulo procurado
Private oGetTitTip 										//Objeto tipo "Get" - Tipo do titulo procurado
Private oGetDesCon										//Objeto tipo "Get" - Descri็ใo da Condicao Financeira (Adm Cartao)
Private oMark											//Objeto tipo "MsSelect" - Titulos Pendentes
Private oMarkTRC										//Objeto tipo "MsSelect" - Administradoras Financeiras
Private oGetDados										//Objeto tipo "GetDados" - Titulos a Baixar
Private oGetCC											//Objeto tipo "GetDados" - Titulos a gerar para Adm Financeira
Private oCmbForma										//Objeto tipo "ComboBox" - Forma Pagamento
Private oBtnChq		  									//Objeto tipo "Button" - Cheques
Private oBtnSeek										//Objeto tipo "Button" - Pesquisar
Private oBtnBx											//Objeto tipo "Button" - Baixar
Private oBtnAut											//Objeto tipo "Button" - Autenticar
Private oBtnLim											//Objeto tipo "Button" - Limpar Tela
Private oBtnImp											//Objeto tipo "Button" - Imp Cheques
Private oBtnExi											//Objeto tipo "Button" - Sair
Private oGetDaRa										//Objeto tipo "GetDados" - Alunos
Private cCodCli	:= Space(TamSx3('A1_COD')[1])			//Variavel auxiliar do objeto get - Cod Cliente
Private cNomCli := Space(TamSx3('A1_NOME')[1])			//Variavel auxiliar do objeto get - Nome Cliente
Private dDataIn := iif(lEnablePsq,CtoD("  /  /  "),CtoD("01/01/1950"))	 //Variavel auxiliar do objeto get - Data De
Private dDataFi := iif(lEnablePsq,CtoD("  /  /  "),CtoD("31/12/2049"))	 //Variavel auxiliar do objeto get - Data Ate
Private cCodAdm											//Cod da Administradora Financeira Selecionada
Private cDescAdm										//Nome da Administradora Financeira Selecionada
Private cCondicao := Space(TamSx3('E4_CODIGO')[1])		//Condicao de pagamento das parcelas de Adm. Financeira
Private cDescCon  := Space(TamSx3('E4_DESCRI')[1])		//Desc. da Condicao de pagamento das parcelas de Adm. Financeira
Private cTrans	  := Space(40)							//Codigo da transacao da operacao de cartao de credito / debito
Private nVlrSld := 0									//Variavel auxiliar do objeto get - Valor Saldo
Private nVlrDes := 0									//Variavel auxiliar do objeto get - Valor Desconto
Private nVlrMul := 0									//Variavel auxiliar do objeto get - Valor Multa
Private nVlrTot := 0									//Variavel auxiliar do objeto get - Valor Total
Private nVlrJur := 0									//Variavel auxiliar do objeto get - Valor Juros
Private nVlrRec := 0									//Variavel auxiliar do objeto get - Valor Recebido
Private nVlrTrc := 0									//Variavel auxiliar do objeto get - Valor Troco
Private aCamposAlt := {}								//Variavel que apresenta quais campos serao editaveis na getDados.
Private aCmpBrw := {}									//Variavel que apresenta quais campos serao exibidos na MsSelect de Titulos em Aberto
Private aCmpBrwTRC 	:= {}								//Variavel que apresenta quais campos serao exibidos na MsSelect de Adm Financeira.
Private aColsSEF    := {}								//Variavel que contem os cheques digitados na CadChequeCR
Private aLinhas := {}									//Variavel auxiliar da getDados (aCols!)
Private aHeader := {}  									//Variavel auxiliar da Header da getDados de Titulos a baixar
Private aLinhasCC := {}									//Variavel auxiliar da getDados de Titulos a gerar (aCols!)
Private aHeaderCC := {}									//Variavel auxiliar da Header da getDados de Titulos a gerar Adm Financeira
Private cMarca  := GetMark()							//Controle de marcacao para MsSelect
Private cForma  := ""									//Variavel auxiliar do objeto ComboBox - Forma Pagamento
Private cTitPre := Space(TamSx3('E1_PREFIXO')[1])		//Variavel que contem o prefixo do titulo procurado	
Private cTitNum := Space(TamSx3('E1_NUM')[1])			//Variavel que contem o numero do titulo procurado
Private cTitPar := Space(TamSx3('E1_PARCELA')[1])		//Variavel que contem a parcela do titulo procurado
Private cTitTip := Space(TamSx3('E1_TIPO')[1])			//Variavel que contem o tipo do titulo procurado
Private nPosVlr := 0									//Posicao do campo Valor Titulo na getDados
Private nPosSld := 0									//Posicao do campo Saldo na getDados
Private nPosDes := 0									//Posicao do campo Valor Desconto na getDados
Private nPosMul := 0									//Posicao do campo Valor Multa na getDados
Private nPosPre := 0									//Posicao do campo Prefixo na getDados
Private nPosNum := 0									//Posicao do campo NumTit na getDados
Private nPosPar := 0									//Posicao do campo Parcela na getDados
Private nPosTip := 0									//Posicao do campo Tipo na getDados
Private nPosJur := 0									//Posicao do campo Juros na getDados
Private lConsKey := .F.									//Flag para controlar se a consulta esta sendo realizada via chave E1
Private lCondOk := .T.									//Falg para controlar a liberacao do campo "Condicao" somente apos marcar uma Adm Financeira
Private aCheq 	:= {}									//Array com os dados do Cheque lido pelo CMC7			
Private nMixDin := 0									//Variavel que contem o valor em Dinheiro caso forma de pgto seja Mix
Private nMixChq := 0									//Variavel que contem o valor em Cheques caso forma de pgto seja Mix
Private nMixDeb := 0									//Variavel que contem o valor em C. Debito caso forma de pgto seja Mix
Private nMixCrd	:= 0									//Variavel que contem o valor em C. Credito caso forma de pgto seja Mix
Private nMixNcc := 0									//Variavel que contem o valor em NCC caso forma de pgto seja Mix
Private nResHor := GetScreenRes()[1] 					//Tamanho resolucao de video horizontal
Private nResVer := GetScreenRes()[2] 					//Tamanho resolucao de video vertical
Private aLin	:= {}									//Array que contem as formas de pagamento do Mix
Private cTipoT  := "CDC|CR |CSS|INS|IRF|ISS|COF|NBT|NDE|NDF|NDI|NDP"	//Tipos de titulos que nao podem ser baixados, alem dos padroes protheus
Private cTipoC	:= "NCC|NCE|NCI|NCP"					//Tipos de titulo de Credito
Private cTipoD	:= "NBT|NDE|NDF|NDI|NDP"				//Tipos de titulo de debito

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Arquivo de trabalho TRBณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Fn220TRB()
         
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a combo com as Formas de Pagamentoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aAdd(aFormasPg,'') //Primeira posicao do array deve ser "branco"
if '1' $ cMV_FINFPGT
	aAdd(aFormasPg,STR0015) //1-Dinheiro
endif
if '2' $ cMV_FINFPGT
	aAdd(aFormasPg,STR0016) //2-Cheque
endif
if '3' $ cMV_FINFPGT
	aAdd(aFormasPg,STR0017) //3-C. D้bito
endif
if '4' $ cMV_FINFPGT
	aAdd(aFormasPg,STR0018) //4-C. Cr้dito
endif
if '5' $ cMV_FINFPGT
	aAdd(aFormasPg,STR0119) //5-NCC
endif
if '6' $ cMV_FINFPGT
	aAdd(aFormasPg,STR0186) //6-Mix
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDefine as teclas de atalhoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Fn220EnbKy()
	
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ############## Monta os objetos graficos #############ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ     Monta a fonte em Negrito/Arial      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if nResHor >= 1280 .and. nResVer >= 1024
	Define FONT oFontStand SIZE 7.9, 16
	Define FONT oFontBold NAME "Arial" SIZE 7, 15  BOLD
else
	Define FONT oFontStand SIZE 0, -11
	Define FONT oFontBold NAME "Arial" SIZE 7, 15  BOLD
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ       Monta o painel Principal       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oTela:= MSDIALOG():Create()
oTela:cName     		:= "oTela"
oTela:cCaption  		:= STR0019 + __cUserID + " - " + alltrim(cUserName) + STR0020 + cLoteCx
oTela:nLeft     		:= 0.1
oTela:nTop      		:= Fn220Res(16,.F.)
oTela:nWidth    		:= Fn220Res(100,.T.)
oTela:nHeight   		:= Fn220Res(78,.F.)
oTela:lShowHint 		:= .F.
oTela:lCentered 		:= .T.
oTela:bInit 			:= {|| EnchoiceBar(oTela, {||( oTela:End() )} , {||( oTela:End() )} ,, Fn220But()) }

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ            Monta o Box "Cliente / Aluno"            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBox1:= TGROUP():Create(oTela)
oBox1:cName 	   := "oBox1"
oBox1:cCaption     := STR0021 //"Selecione um titulo ou cliente"
oBox1:nLeft 	   := Fn220Res(0.5,.T.)
oBox1:nTop  	   := Fn220Res(3,.F.)
oBox1:nWidth 	   := Fn220Res(55,.T.)
oBox1:nHeight 	   := Fn220Res(9,.F.)
oBox1:lShowHint    := .F.
oBox1:lReadOnly    := .F.
oBox1:Align        := 0
oBox1:lVisibleControl := .T.   
oBox1:oFont			:= oFontStand 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a imagem de logo no fundoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oTBitmap := TBitmap():Create(oTela)
oTBitmap:nLeft  	:= Fn220Res(42,.T.)
oTBitmap:nTop   	:= Fn220Res(17,.F.)
oTBitmap:nWidth 	:= Fn220Res(10,.T.)
oTBitmap:nHeight    := Fn220Res(10,.T.)
oTBitmap:cResName   := GetNewPar("MV_FINLOGO","")
oTBitmap:cBmpFile   := GetNewPar("MV_FINLOGO","")
oTBitmap:lTransparent  := .T. 
oTBitmap:bLDblClick  := {|| WinExec("http:\\www.totvs.com")}
oTBitmap:lStretch 	:= .T.
oTBitmap:lAutoSize	:= .F.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ             Monta o Box 2 - "Pagamentos Pendentes"             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBox2:= TGROUP():Create(oTela)
oBox2:cName 	   := "oBox2"
oBox2:cCaption     := STR0022 //"Pagamentos Pendentes"
oBox2:nLeft 	   := Fn220Res(0.5,.T.)
oBox2:nTop  	   := Fn220Res(12.7,.F.)
oBox2:nWidth 	   := Fn220Res(97.5,.T.)
oBox2:nHeight 	   := Fn220Res(31,.F.)
oBox2:lShowHint    := .F.
oBox2:lReadOnly    := .F.
oBox2:Align        := 0
oBox2:lVisibleControl := .T.   
oBox2:oFont			:= oFontStand
oBox2:lVisible	:= .F.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ         Monta o Box 3 - "Totalizadores"         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBox3:= TGROUP():Create(oTela)
oBox3:cName 	   := "oBox3"
oBox3:cCaption     := STR0023 //"Totalizadores"
oBox3:nLeft 	   := Fn220Res(0.5,.T.)
oBox3:nTop  	   := Fn220Res(44,.F.)
oBox3:nWidth 	   := Fn220Res(16,.T.)
oBox3:nHeight 	   := Fn220Res(30,.F.)
oBox3:lShowHint    := .F.
oBox3:lReadOnly    := .F.
oBox3:Align        := 0
oBox3:lVisibleControl := .T.
oBox3:oFont			:= oFontStand

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ         Monta o Box 4 - "Titulos a Baixar            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBox4:= TGROUP():Create(oTela)
oBox4:cName 	   := "oBox4"
oBox4:cCaption     := STR0024 //"Titulos a Baixar"
oBox4:nLeft 	   := Fn220Res(18,.T.)
oBox4:nTop  	   := Fn220Res(44,.F.)
oBox4:nWidth 	   := Fn220Res(80,.T.)
oBox4:nHeight 	   := Fn220Res(24,.F.)
oBox4:lShowHint    := .F.
oBox4:lReadOnly    := .F.
oBox4:Align        := 0
oBox4:lVisibleControl := .T.
oBox4:oFont			:= oFontStand

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ         Monta o Box - "Intervalo de Vencimento"        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤLฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBox5:= TGROUP():Create(oTela)
oBox5:cName 	   := "oBox5"
oBox5:cCaption     := STR0025 //"Intervalo de Vencimento"
oBox5:nLeft 	   := Fn220Res(57,.T.)
oBox5:nTop  	   := Fn220Res(3,.F.)
oBox5:nWidth 	   := Fn220Res(41,.T.)
oBox5:nHeight 	   := Fn220Res(9,.F.)
oBox5:lShowHint    := .F.
oBox5:lReadOnly    := .F.
oBox5:Align        := 0
oBox5:lVisibleControl := .T.   
oBox5:oFont			:= oFontStand

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ        Monta o botao - "Ferramentas"        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBtnFer:= TButton():Create(oTela)
oBtnFer:cName 		:= "oBtnAut"
oBtnFer:cCaption 	:= STR0109 //"Ferramentas"
oBtnFer:nLeft 		:= Fn220Res(18,.T.)
oBtnFer:nTop  		:= Fn220Res(69.5,.F.)
oBtnFer:nWidth    	:= Fn220Res(8,.T.)
oBtnFer:nHeight 	:= Fn220Res(4,.F.)
oBtnFer:lShowHint 	:= .F.
oBtnFer:lReadOnly 	:= .F.
oBtnFer:Align 		:= 0
oBtnFer:bAction 	:= {|| FN220Tools() }
oBtnFer:oFont		:= oFontStand

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ        Monta o botao - "Leitor Cheques"     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBtnAut:= TButton():Create(oTela)
oBtnAut:cName 		:= "oBtnAut"
oBtnAut:cCaption 	:= STR0026 //"Leitor Cheques"
oBtnAut:nLeft 		:= Fn220Res(28,.T.)
oBtnAut:nTop  		:= Fn220Res(69.5,.F.)
oBtnAut:nWidth    	:= Fn220Res(8,.T.)
oBtnAut:nHeight 	:= Fn220Res(4,.F.)
oBtnAut:lShowHint 	:= .F.
oBtnAut:lReadOnly 	:= .F.
oBtnAut:Align 		:= 0
oBtnAut:bAction 	:= {|| FN220LeChq() }
obtnAut:oFont		:= oFontStand
                          
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ          Monta o botao - "Imp Cheques" ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBtnImp:= TButton():Create(oTela)
oBtnImp:cName 		:= "oBtnImp"
oBtnImp:cCaption 	:= STR0027 //"Imp. Cheques"
oBtnImp:nLeft 		:= Fn220Res(38,.T.)
oBtnImp:nTop  		:= Fn220Res(69.5,.F.)
oBtnImp:nWidth    	:= Fn220Res(8,.T.)
oBtnImp:nHeight 	:= Fn220Res(4,.F.)
oBtnImp:lShowHint 	:= .F.
oBtnImp:lReadOnly 	:= .F.
oBtnImp:Align 		:= 0
oBtnImp:bAction 	:= {|| FN220ImpCh() } 
oBtnImp:oFont		:= oFontStand

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ         Monta o Botao " Cad. Cheques"   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBtnChq:= TButton():Create(oTela)
oBtnChq:cName 		:= "oBtnChq"
oBtnChq:cCaption 	:= STR0028 //"Cad. Cheques"
oBtnChq:nLeft 		:= Fn220Res(48,.T.)
oBtnChq:nTop  		:= Fn220Res(69.5,.F.)
oBtnChq:nWidth    	:= Fn220Res(8,.T.)
oBtnChq:nHeight 	:= Fn220Res(4,.F.)
oBtnChq:lShowHint 	:= .F.
oBtnChq:lReadOnly 	:= .F.
oBtnChq:Align 		:= 0
oBtnChq:bAction 	:= {||( Fn220CChq() )} 
oBtnChq:oFont		:= oFontStand

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ       Monta o botao - "Leitor Optico"       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBtnOpt:= TButton():Create(oTela)
oBtnOpt:cName 		:= "oBtnOpt"
oBtnOpt:cCaption 	:= STR0029 //"Leitor ำptico"
oBtnOpt:nLeft 		:= Fn220Res(58,.T.)
oBtnOpt:nTop  		:= Fn220Res(69.5,.F.)
oBtnOpt:nWidth    	:= Fn220Res(8,.T.)
oBtnOpt:nHeight 	:= Fn220Res(4,.F.)
oBtnOpt:lShowHint 	:= .F.
oBtnOpt:lReadOnly 	:= .F.
oBtnOpt:Align 		:= 0
oBtnOpt:bAction 	:= {|| FN220LeOpt() } 
oBtnOpt:oFont		:= oFontStand

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ       Monta o Botao - "Baixar"       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBtnBxa:= TButton():Create(oTela)
oBtnBxa:cName 		:= "oBtnBxa"
oBtnBxa:cCaption 	:= STR0030//"Baixar"
oBtnBxa:nLeft 		:= Fn220Res(68,.T.)
oBtnBxa:nTop  		:= Fn220Res(69.5,.F.)
oBtnBxa:nWidth    	:= Fn220Res(8,.T.)
oBtnBxa:nHeight 	:= Fn220Res(4,.F.)
oBtnBxa:lShowHint 	:= .F.
oBtnBxa:lReadOnly 	:= .F.
oBtnBxa:Align 		:= 0
oBtnBxa:bAction 	:= {||( Fn220Baixa() )} 
oBtnBxa:oFont		:= oFontStand

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ          Monta o botao - "Limpar"      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBtnLim:= TButton():Create(oTela)
oBtnLim:cName 		:= "oBtnLim"
oBtnLim:cCaption 	:= STR0031 //"Limpar"
oBtnLim:nLeft 		:= Fn220Res(78,.T.)
oBtnLim:nTop  		:= Fn220Res(69.5,.F.)
oBtnLim:nWidth    	:= Fn220Res(8,.T.)
oBtnLim:nHeight 	:= Fn220Res(4,.F.)
oBtnLim:lShowHint 	:= .F.
oBtnLim:lReadOnly 	:= .F.
oBtnLim:Align 		:= 0
oBtnLim:bAction 	:= {||( Fn220Clean() )}
oBtnLim:oFont		:= oFontStand

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ            Monta o botao - "Sair"           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBtnExi:= TButton():Create(oTela)
oBtnExi:cName 		:= "oBtnExi"
oBtnExi:cCaption 	:= STR0032 //"Sair"
oBtnExi:nLeft 		:= Fn220Res(88,.T.)
oBtnExi:nTop  		:= Fn220Res(69.5,.F.)
oBtnExi:nWidth    	:= Fn220Res(8,.T.)
oBtnExi:nHeight 	:= Fn220Res(4,.F.)
oBtnExi:lShowHint 	:= .F.
oBtnExi:lReadOnly 	:= .F.
oBtnExi:Align 		:= 0
oBtnExi:bAction 	:= {|| oTela:End() }
oBtnExi:oFont		:= oFontStand

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ        Monta a legenda 'Prefixo'        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayTitPre:= TSAY():Create(oTela)
oSayTitPre:cName			:= "oSayTitPre"
oSayTitPre:cCaption 		:= STR0033 //"Prefixo"
oSayTitPre:nLeft 			:= Fn220Res(1.5,.T.)
oSayTitPre:nTop 			:= Fn220Res(5,.F.)
oSayTitPre:nWidth 	   		:= Fn220Res(10,.T.)
oSayTitPre:nHeight 			:= Fn220Res(2.5,.F.)
oSayTitPre:lShowHint 		:= .F.
oSayTitPre:lReadOnly 		:= .F.
oSayTitPre:Align 			:= 0
oSayTitPre:lVisibleControl	:= .T.
oSayTitPre:lWordWrap 	  	:= .F.
oSayTitPre:lTransparent 	:= .F.
oSayTitPre:oFont			:= oFontStand
                                  
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ        Monta a legenda 'Numero'         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayTitNum:= TSAY():Create(oTela)
oSayTitNum:cName			:= "oSayTitNum"
oSayTitNum:cCaption 		:= STR0034 //"N๚mero"
oSayTitNum:nLeft 			:= Fn220Res(13,.T.)
oSayTitNum:nTop 			:= Fn220Res(5,.F.)
oSayTitNum:nWidth 	   		:= Fn220Res(10,.T.)
oSayTitNum:nHeight 			:= Fn220Res(2.5,.F.)
oSayTitNum:lShowHint 		:= .F.
oSayTitNum:lReadOnly 		:= .F.
oSayTitNum:Align 			:= 0
oSayTitNum:lVisibleControl	:= .T.
oSayTitNum:lWordWrap 	  	:= .F.
oSayTitNum:lTransparent 	:= .F.
oSayTitNum:oFont			:= oFontStand

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ        Monta a legenda 'Parcela'        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayTitPar:= TSAY():Create(oTela)
oSayTitPar:cName			:= "oSayTitPar"
oSayTitPar:cCaption 		:= STR0035 //"Parcela"
oSayTitPar:nLeft 			:= Fn220Res(27,.T.)
oSayTitPar:nTop 			:= Fn220Res(5,.F.)
oSayTitPar:nWidth 	   		:= Fn220Res(10,.T.)
oSayTitPar:nHeight 			:= Fn220Res(2.5,.F.)
oSayTitPar:lShowHint 		:= .F.
oSayTitPar:lReadOnly 		:= .F.
oSayTitPar:Align 			:= 0
oSayTitPar:lVisibleControl	:= .T.
oSayTitPar:lWordWrap 	  	:= .F.
oSayTitPar:lTransparent 	:= .F.
oSayTitPar:oFont			:= oFontStand

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ        Monta a legenda 'Tipo'           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayTitTip:= TSAY():Create(oTela)
oSayTitTip:cName			:= "oSayTitTip"
oSayTitTip:cCaption 		:= STR0036 //"Tipo"
oSayTitTip:nLeft 			:= Fn220Res(41,.T.)
oSayTitTip:nTop 			:= Fn220Res(5,.F.)
oSayTitTip:nWidth 	   		:= Fn220Res(10,.T.)
oSayTitTip:nHeight 			:= Fn220Res(2.5,.F.)
oSayTitTip:lShowHint 		:= .F.
oSayTitTip:lReadOnly 		:= .F.
oSayTitTip:Align 			:= 0
oSayTitTip:lVisibleControl	:= .T.
oSayTitTip:lWordWrap 	  	:= .F.
oSayTitTip:lTransparent 	:= .F. 
oSayTitTip:oFont			:= oFontStand

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ        Monta a legenda 'Cod. Cliente'         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayCodCli:= TSAY():Create(oTela)
oSayCodCli:cName			:= "oSayCodCli"
oSayCodCli:cCaption 		:= STR0037 //"C๓d. Cliente:"
oSayCodCli:nLeft 			:= Fn220Res(1.5,.T.)
oSayCodCli:nTop 			:= Fn220Res(9,.F.)
oSayCodCli:nWidth 	   		:= Fn220Res(10,.T.)
oSayCodCli:nHeight 			:= Fn220Res(2.5,.F.)
oSayCodCli:lShowHint 		:= .F.
oSayCodCli:lReadOnly 		:= .F.
oSayCodCli:Align 			:= 0
oSayCodCli:lVisibleControl	:= .T.
oSayCodCli:lWordWrap 	  	:= .F.
oSayCodCli:lTransparent 	:= .F.   
oSayCodCli:nClrText 		:= CLR_HBLUE
oSayCodCli:oFont			:= oFontStand

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ     Monta a legenda 'Nome Cliente'            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayNomCli:= TSAY():Create(oTela)
oSayNomCli:cName			:= "oSayNomCli"
oSayNomCli:cCaption 		:= STR0038 //"Nome Cliente:"
oSayNomCli:nLeft 			:= Fn220Res(22,.T.)
oSayNomCli:nTop 			:= Fn220Res(9,.F.)
oSayNomCli:nWidth 	   		:= Fn220Res(10,.T.)
oSayNomCli:nHeight 			:= Fn220Res(2.5,.F.)
oSayNomCli:lShowHint 		:= .F.
oSayNomCli:lReadOnly 		:= .F.
oSayNomCli:Align 			:= 0
oSayNomCli:lVisibleControl	:= .T.
oSayNomCli:lWordWrap 	  	:= .F.
oSayNomCli:lTransparent 	:= .F.
oSayNomCli:oFont			:= oFontStand

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ        Monta a legenda "Vencimento De:"        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayIntDe:= TSAY():Create(oTela)
oSayIntDe:cName				:= "oSayIntDe"
oSayIntDe:cCaption 			:= STR0039 //" De:"
oSayIntDe:nLeft 			:= Fn220Res(58,.T.)
oSayIntDe:nTop 				:= Fn220Res(7,.F.)
oSayIntDe:nWidth 	   		:= Fn220Res(5,.T.)
oSayIntDe:nHeight 			:= Fn220Res(2.5,.F.)
oSayIntDe:lShowHint 		:= .F.
oSayIntDe:lReadOnly 		:= .F.
oSayIntDe:Align 			:= 0
oSayIntDe:lVisibleControl	:= .T.
oSayIntDe:lWordWrap 	  	:= .F.
oSayIntDe:lTransparent 		:= .F.
oSayIntDe:nClrText 			:= CLR_HBLUE
oSayIntDe:oFont				:= oFontStand

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ         Monta a legenda "Vencimento Ate"            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayIntAt:= TSAY():Create(oTela)
oSayIntAt:cName				:= "oSayIntAt"
oSayIntAt:cCaption 			:= STR0040 //At้:"
oSayIntAt:nLeft 			:= Fn220Res(71,.T.)
oSayIntAt:nTop 				:= Fn220Res(7,.F.)
oSayIntAt:nWidth 	   		:= Fn220Res(5,.T.)
oSayIntAt:nHeight 			:= Fn220Res(2.5,.F.)
oSayIntAt:lShowHint 		:= .F.
oSayIntAt:lReadOnly 		:= .F.
oSayIntAt:Align 			:= 0
oSayIntAt:lVisibleControl	:= .T.
oSayIntAt:lWordWrap 	  	:= .F.
oSayIntAt:lTransparent 		:= .F.
oSayIntAt:nClrText 			:= CLR_HBLUE
oSayIntAt:oFont				:= oFontStand

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ        Monta a legenda - "Valor Saldo"          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayVlrSld:= TSAY():Create(oTela)
oSayVlrSld:cName			:= "oSayVlrSld"
oSayVlrSld:cCaption 		:= STR0140 //Valor Saldo
oSayVlrSld:nLeft 			:= Fn220Res(1,.T.)
oSayVlrSld:nTop 			:= Fn220Res(46,.F.)
oSayVlrSld:nWidth 	   		:= Fn220Res(8,.T.)
oSayVlrSld:nHeight 			:= Fn220Res(2.5,.F.)
oSayVlrSld:lShowHint 		:= .F.
oSayVlrSld:lReadOnly 		:= .F.
oSayVlrSld:Align 			:= 0
oSayVlrSld:lVisibleControl	:= .T.
oSayVlrSld:lWordWrap 	  	:= .F.
oSayVlrSld:lTransparent 	:= .F.
oSayVlrSld:oFont			:= oFontStand

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ        Monta a legenda - "Valor Desconto"       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayVlrDes:= TSAY():Create(oTela)
oSayVlrDes:cName			:= "oSayVlrDes"
oSayVlrDes:cCaption 		:= STR0051 //"Valor Desconto:"
oSayVlrDes:nLeft 			:= Fn220Res(1,.T.)
oSayVlrDes:nTop 			:= Fn220Res(49,.F.)
oSayVlrDes:nWidth 	   		:= Fn220Res(8,.T.)
oSayVlrDes:nHeight 			:= Fn220Res(2.5,.F.)
oSayVlrDes:lShowHint 		:= .F.
oSayVlrDes:lReadOnly 		:= .F.
oSayVlrDes:Align 			:= 0
oSayVlrDes:lVisibleControl	:= .T.
oSayVlrDes:lWordWrap 	  	:= .F.
oSayVlrDes:lTransparent 	:= .F.
oSayVlrDes:oFont			:= oFontStand
                                  
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ        Monta a legenda - "Valor Multa"       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayVlrMul:= TSAY():Create(oTela)
oSayVlrMul:cName			:= "oSayVlrMul"
oSayVlrMul:cCaption 		:= STR0052 //"Valor Multa:"
oSayVlrMul:nLeft 			:= Fn220Res(1,.T.)
oSayVlrMul:nTop 			:= Fn220Res(52.3,.F.)
oSayVlrMul:nWidth 	   		:= Fn220Res(8,.T.)
oSayVlrMul:nHeight 			:= Fn220Res(2.5,.F.)
oSayVlrMul:lShowHint 		:= .F.
oSayVlrMul:lReadOnly 		:= .F.
oSayVlrMul:Align 			:= 0
oSayVlrMul:lVisibleControl	:= .T.
oSayVlrMul:lWordWrap 	  	:= .F.
oSayVlrMul:lTransparent 	:= .F.
oSayVlrMul:oFont			:= oFontStand

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ        Monta a legenda - "Valor Juros"       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayVlrJur:= TSAY():Create(oTela)
oSayVlrJur:cName			:= "oSayVlrMul"
oSayVlrJur:cCaption 		:= STR0108 //"Valor Juros:"
oSayVlrJur:nLeft 			:= Fn220Res(1,.T.)
oSayVlrJur:nTop 			:= Fn220Res(55.6,.F.)
oSayVlrJur:nWidth 	   		:= Fn220Res(8,.T.)
oSayVlrJur:nHeight 			:= Fn220Res(2.5,.F.)
oSayVlrJur:lShowHint 		:= .F.
oSayVlrJur:lReadOnly 		:= .F.
oSayVlrJur:Align 			:= 0
oSayVlrJur:lVisibleControl	:= .T.
oSayVlrJur:lWordWrap 	  	:= .F.
oSayVlrJur:lTransparent 	:= .F.
oSayVlrJur:oFont			:= oFontStand

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ        Monta a legenda - "Valor Multa"       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayVlrTot:= TSAY():Create(oTela)
oSayVlrTot:cName			:= "oSayVlrTot"
oSayVlrTot:cCaption 		:= STR0053 //"Valor Total:"
oSayVlrTot:nLeft 			:= Fn220Res(1,.T.)
oSayVlrTot:nTop 			:= Fn220Res(58.9,.F.)
oSayVlrTot:nWidth 	   		:= Fn220Res(8,.T.)
oSayVlrTot:nHeight 			:= Fn220Res(2.5,.F.)
oSayVlrTot:lShowHint 		:= .F.
oSayVlrTot:lReadOnly 		:= .F.
oSayVlrTot:Align 			:= 0
oSayVlrTot:lVisibleControl	:= .T.
oSayVlrTot:lWordWrap 	  	:= .F.
oSayVlrTot:lTransparent 	:= .F.
oSayVlrTot:nClrText 		:= CLR_HRED
oSayVlrTot:oFont 			:= oFontBold
oSayVlrTot:oFont			:= oFontStand

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ       Monta a Legenda "Forma de pagamento"       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayFrmPgt:= TSAY():Create(oTela)
oSayFrmPgt:cName			:= "oSayFrmPgt"
oSayFrmPgt:cCaption 		:= STR0054 //"Forma Pgto:"
oSayFrmPgt:nLeft 			:= Fn220Res(1,.T.)
oSayFrmPgt:nTop 			:= Fn220Res(62.2,.F.)
oSayFrmPgt:nWidth 	   		:= Fn220Res(8,.T.)
oSayFrmPgt:nHeight 			:= Fn220Res(2.5,.F.)
oSayFrmPgt:lShowHint 		:= .F.
oSayFrmPgt:lReadOnly 		:= .F.
oSayFrmPgt:Align 			:= 0
oSayFrmPgt:lVisibleControl	:= .T.
oSayFrmPgt:lWordWrap 	  	:= .F.
oSayFrmPgt:lTransparent 	:= .F. 
oSayFrmPgt:oFont 			:= oFontBold
//oSayFrmPgt:nClrText 		:= CLR_HRED

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ        Monta o legenda "Valor Recebido"        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayVlrRec:= TSAY():Create(oTela)
oSayVlrRec:cName			:= "oSayVlrRec"
oSayVlrRec:cCaption 		:= STR0055 //"Valor Receb.:"
oSayVlrRec:nLeft 			:= Fn220Res(1,.T.)
oSayVlrRec:nTop 			:= Fn220Res(65.5,.F.)
oSayVlrRec:nWidth 	   		:= Fn220Res(8,.T.)
oSayVlrRec:nHeight 			:= Fn220Res(2.5,.F.)
oSayVlrRec:lShowHint 		:= .F.
oSayVlrRec:lReadOnly 		:= .F.
oSayVlrRec:Align 			:= 0
oSayVlrRec:lVisibleControl	:= .T.
oSayVlrRec:lWordWrap 	  	:= .F.
oSayVlrRec:lTransparent 	:= .F. 
oSayVlrRec:oFont 			:= oFontBold
//oSayVlrRec:nClrText 		:= CLR_HRED

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ            Monta a legenda "Troco"       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayVlrTrc:= TSAY():Create(oTela)
oSayVlrTrc:cName			:= "oSayVlrTrc"
oSayVlrTrc:cCaption 		:= STR0056 //"Valor Troco:"
oSayVlrTrc:nLeft 			:= Fn220Res(1,.T.)
oSayVlrTrc:nTop 			:= Fn220Res(68.8,.F.)
oSayVlrTrc:nWidth 	   		:= Fn220Res(8,.T.)
oSayVlrTrc:nHeight 			:= Fn220Res(2.5,.F.)
oSayVlrTrc:lShowHint 		:= .F.
oSayVlrTrc:lReadOnly 		:= .F.
oSayVlrTrc:Align 			:= 0
oSayVlrTrc:lVisibleControl	:= .T.
oSayVlrTrc:lWordWrap 	  	:= .F.
oSayVlrTrc:lTransparent 	:= .F. 
oSayVlrTrc:oFont 			:= oFontBold 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ        Monta a Get" - Prefixo           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGetTitPre:= TGET():Create(oTela)
oGetTitPre:cName 	 		:= "oGetTitPre"
oGetTitPre:nLeft 	 		:= Fn220Res(5,.T.)
oGetTitPre:nTop 	 		:= Fn220Res(4.9,.F.)
oGetTitPre:nWidth 	 		:= Fn220Res(6,.T.)
oGetTitPre:nHeight 	 		:= Fn220Res(nPercAlt,.F.)
oGetTitPre:lShowHint 		:= .F.
oGetTitPre:lReadOnly 		:= .F.
oGetTitPre:Align 	 		:= 0
oGetTitPre:lVisibleControl 	:= .T.
oGetTitPre:lPassword 		:= .F.
oGetTitPre:lHasButton		:= .F. 
oGetTitPre:cVariable 		:= "cTitPre"
oGetTitPre:bSetGet 	 		:= {|u| If(PCount()>0,cTitPre:=u,cTitPre)}
oGetTitPre:Picture   		:= PesqPict("SE1","E1_PREFIXO")
oGetTitPre:bWhen     		:= {|| .T.}
oGetTitPre:bChange			:= {|| }
oGetTitPre:bValid			:= {|| .T.}
oGetTitPre:oFont			:= oFontStand

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ        Monta a Get - Numero             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGetTitNum:= TGET():Create(oTela)
oGetTitNum:cName 	 		:= "oGetTitNum"
oGetTitNum:nLeft 	 		:= Fn220Res(17,.T.)
oGetTitNum:nTop 	 		:= Fn220Res(4.9,.F.)
oGetTitNum:nWidth 	 		:= Fn220Res(8,.T.)
oGetTitNum:nHeight 	 		:= Fn220Res(nPercAlt,.F.)
oGetTitNum:lShowHint 		:= .F.
oGetTitNum:lReadOnly 		:= .F.
oGetTitNum:Align 	 		:= 0
oGetTitNum:lVisibleControl 	:= .T.
oGetTitNum:lPassword 		:= .F.
oGetTitNum:lHasButton		:= .F. 
oGetTitNum:cVariable 		:= "cTitNum"
oGetTitNum:bSetGet 	 		:= {|u| If(PCount()>0,cTitNum:=u,cTitNum)}
oGetTitNum:Picture   		:= PesqPict("SE1","E1_NUM")
oGetTitNum:bWhen     		:= {|| .T.}
oGetTitNum:bChange			:= {|| lConsKey := !Empty(cTitNum) }
oGetTitNum:bValid			:= {|| .T.}
oGetTitNum:oFont			:= oFontStand 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ        Monta a Get - Parc            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGetTitPar:= TGET():Create(oTela)
oGetTitPar:cName 	 		:= "oGetTitPar"
oGetTitPar:nLeft 	 		:= Fn220Res(31,.T.)
oGetTitPar:nTop 	 		:= Fn220Res(4.9,.F.)
oGetTitPar:nWidth 	 		:= Fn220Res(8,.T.)
oGetTitPar:nHeight 	 		:= Fn220Res(nPercAlt,.F.)
oGetTitPar:lShowHint 		:= .F.
oGetTitPar:lReadOnly 		:= .F.
oGetTitPar:Align 	 		:= 0
oGetTitPar:lVisibleControl 	:= .T.
oGetTitPar:lPassword 		:= .F.
oGetTitPar:lHasButton		:= .F. 
oGetTitPar:cVariable 		:= "cTitPar"
oGetTitPar:bSetGet 	 		:= {|u| If(PCount()>0,cTitPar:=u,cTitPar)}
oGetTitPar:Picture   		:= PesqPict("SE1","E1_PARCELA")
oGetTitPar:bWhen     		:= {|| .T.}
oGetTitPar:bChange			:= {|| }
oGetTitPar:bValid			:= {|| .T.}
oGetTitPar:oFont			:= oFontStand 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ        Monta a Get - Tipo            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGetTitTip:= TGET():Create(oTela)
oGetTitTip:cName 	 		:= "oGetTitTip"
oGetTitTip:nLeft 	 		:= Fn220Res(43,.T.)
oGetTitTip:nTop 	 		:= Fn220Res(4.9,.F.)
oGetTitTip:nWidth 	 		:= Fn220Res(5,.T.)
oGetTitTip:nHeight 	 		:= Fn220Res(nPercAlt,.F.)
oGetTitTip:lShowHint 		:= .F.
oGetTitTip:lReadOnly 		:= .F.
oGetTitTip:Align 	 		:= 0
oGetTitTip:lVisibleControl 	:= .T.
oGetTitTip:lPassword 		:= .F.
oGetTitTip:lHasButton		:= .F. 
oGetTitTip:cVariable 		:= "cTitTip"
oGetTitTip:bSetGet 	 		:= {|u| If(PCount()>0,cTitTip:=u,cTitTip)}
oGetTitTip:Picture   		:= PesqPict("SE1","E1_TIPO")
oGetTitTip:bWhen     		:= {|| .T.}
oGetTitTip:bChange			:= {|| Fn220Cli() }
oGetTitTip:bValid			:= {|| .T.} 
oGetTitTip:oFont			:= oFontStand 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ         Monta a Get - "Cod Cliente"         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGetCodCli:= TGET():Create(oTela)
oGetCodCli:cName 	 		:= "oGetCodCli"
oGetCodCli:nLeft 	 		:= Fn220Res(7.9,.T.)
oGetCodCli:nTop 	 		:= Fn220Res(8.8,.F.)
oGetCodCli:nWidth 	 		:= Fn220Res(12,.T.)
oGetCodCli:nHeight 	 		:= Fn220Res(nPercAlt,.F.)
oGetCodCli:lShowHint 		:= .F.
oGetCodCli:lReadOnly 		:= .F.
oGetCodCli:Align 	 		:= 0
oGetCodCli:lVisibleControl 	:= .T.
oGetCodCli:lPassword 		:= .F.
oGetCodCli:lHasButton		:= .F. 
oGetCodCli:cVariable 		:= "cCodCli"
oGetCodCli:cF3       		:= "SA1"     
oGetCodCli:bSetGet 	 		:= {|u| If(PCount()>0,cCodCli:=u,cCodCli)}
oGetCodCli:Picture   		:= PesqPict("SA1","A1_COD")
oGetCodCli:bWhen     		:= {|| Empty(cTitNum) }
oGetCodCli:bChange			:= {|| }
oGetCodCli:bValid			:= {|| Fn220NomCl(), Fn220EnbKy() }
oGetCodCli:oFont			:= oFontStand 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ         Monta a Get - "NomeCliente"         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGetNomCli:= TGET():Create(oTela)
oGetNomCli:cName 	 		:= "oGetNomCli"
oGetNomCli:nLeft 	 		:= Fn220Res(28.5,.T.)
oGetNomCli:nTop 	 		:= Fn220Res(8.8,.F.)
oGetNomCli:nWidth 	 		:= Fn220Res(26,.T.)
oGetNomCli:nHeight 	 		:= Fn220Res(nPercAlt,.F.)
oGetNomCli:lShowHint 		:= .F.
oGetNomCli:lReadOnly 		:= .F.
oGetNomCli:Align 	 		:= 0
oGetNomCli:lVisibleControl 	:= .T.
oGetNomCli:lPassword 		:= .F.
oGetNomCli:lHasButton		:= .F. 
oGetNomCli:cVariable 		:= "cNomCli"
oGetNomCli:cF3       		:= "JAH"     
oGetNomCli:bSetGet 	 		:= {|u| If(PCount()>0,cNomCli:=u,cNomCli)}
oGetNomCli:Picture   		:= PesqPict("SA1","A1_NOME")
oGetNomCli:bWhen     		:= {|| .F.}
oGetNomCli:bChange			:= {|| .T.}
oGetNomCli:oFont			:= oFontStand

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ        Monta a Get - "Data de:"        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGetDatDe:= TGET():Create(oTela)
oGetDatDe:cName 	 		:= "oGetDatDe"
oGetDatDe:nLeft 	 		:= Fn220Res(60,.T.)
oGetDatDe:nTop 		 		:= Fn220Res(6.8,.F.)
oGetDatDe:nWidth 	 		:= Fn220Res(9,.T.)
oGetDatDe:nHeight 	 		:= Fn220Res(nPercAlt,.F.)
oGetDatDe:lShowHint 		:= .F.
oGetDatDe:lReadOnly 		:= .F.
oGetDatDe:Align 	 		:= 0
oGetDatDe:lVisibleControl 	:= .T.
oGetDatDe:lPassword 		:= .F.
oGetDatDe:lHasButton		:= .F. 
oGetDatDe:cVariable 		:= "dDataIn"
oGetDatDe:bSetGet 	 		:= {|u| If(PCount()>0,dDataIn:=u,dDataIn)}
oGetDatDe:Picture   		:= PesqPict("SE1","E1_VENCTO")
oGetDatDe:bWhen     		:= {|| Empty(cTitNum) .and. lEnablePsq}
oGetDatDe:bChange			:= {|| .T.}  
oGetDatDe:oFont		   		:= oFontStand

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ         Monta a Get - "Data Final"        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGetDatAt:= TGET():Create(oTela)
oGetDatAt:cName 	 		:= "oGetDatAt"
oGetDatAt:nLeft 	 		:= Fn220Res(73,.T.)
oGetDatAt:nTop 		 		:= Fn220Res(6.8,.F.)
oGetDatAt:nWidth 	 		:= Fn220Res(9,.T.)
oGetDatAt:nHeight 	 		:= Fn220Res(nPercAlt,.F.)
oGetDatAt:lShowHint 		:= .F.
oGetDatAt:lReadOnly 		:= .F.
oGetDatAt:Align 	 		:= 0
oGetDatAt:lVisibleControl 	:= .T.
oGetDatAt:lPassword 		:= .F.
oGetDatAt:lHasButton		:= .F. 
oGetDatAt:cVariable 		:= "dDataFi"
oGetDatAt:bSetGet 	 		:= {|u| If(PCount()>0,dDataFi:=u,dDataFi)}
oGetDatAt:Picture   		:= PesqPict("SE1","E1_VENCTO")
oGetDatAt:bWhen     		:= {|| Empty(cTitNum) .and. lEnablePsq}
oGetDatAt:bChange			:= {|| .T.}  
oGetDatAt:oFont		  		:= oFontStand

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ         Monta o Botao - "Pesquisar"         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBtnSeek:= TButton():Create(oTela)
oBtnSeek:cName 		:= "oBtnSeek"
oBtnSeek:cCaption 	:= STR0057 //"Pesquisar"
oBtnSeek:nLeft 		:= Fn220Res(85,.T.)
oBtnSeek:nTop  		:= Fn220Res(6.8,.F.)
oBtnSeek:nWidth    	:= Fn220Res(9,.T.)
oBtnSeek:nHeight 	:= Fn220Res(nPercAlt,.F.)
oBtnSeek:lShowHint 	:= .F.
oBtnSeek:lReadOnly 	:= .F.
oBtnSeek:Align 		:= 0
oBtnSeek:bAction 	:= {||( Fn220Seek() )}
oBtnSeek:oFont		:= oFontStand

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ         Monta a Get - "Valor Nominal"     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGetVlrSld:= TGET():Create(oTela)
oGetVlrSld:cName 	 		:= "oGetVlrSld"
oGetVlrSld:nLeft 	 		:= Fn220Res(8,.T.)
oGetVlrSld:nTop 		 	:= Fn220Res(45.8,.F.)
oGetVlrSld:nWidth 	 		:= Fn220Res(8,.T.)
oGetVlrSld:nHeight 	 		:= Fn220Res(2.7,.F.)
oGetVlrSld:lShowHint 		:= .F.
oGetVlrSld:lReadOnly 		:= .F.
oGetVlrSld:Align 	 		:= 0
oGetVlrSld:lVisibleControl 	:= .T.
oGetVlrSld:lPassword 		:= .F.
oGetVlrSld:lHasButton		:= .F. 
oGetVlrSld:cVariable 		:= "nVlrSld"
oGetVlrSld:bSetGet 	 		:= {|u| If(PCount()>0,nVlrSld:=u,nVlrSld)}
oGetVlrSld:Picture   		:= "@E 999,999,999.99"
oGetVlrSld:bWhen     		:= {|| .F.}
oGetVlrSld:bChange			:= {|| .T.}
oGetVlrSld:oFont			:= oFontStand

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ         Monta a Get - "Valor Desc"        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGetVlrDes:= TGET():Create(oTela)
oGetVlrDes:cName 	 		:= "oGetVlrDes"
oGetVlrDes:nLeft 	 		:= Fn220Res(8,.T.)
oGetVlrDes:nTop 		 	:= Fn220Res(49.1,.F.)
oGetVlrDes:nWidth 	 		:= Fn220Res(8,.T.)
oGetVlrDes:nHeight 	 		:= Fn220Res(2.7,.F.)
oGetVlrDes:lShowHint 		:= .F.
oGetVlrDes:lReadOnly 		:= .F.
oGetVlrDes:Align 	 		:= 0
oGetVlrDes:lVisibleControl 	:= .T.
oGetVlrDes:lPassword 		:= .F.
oGetVlrDes:lHasButton		:= .F. 
oGetVlrDes:cVariable 		:= "nVlrDes"
oGetVlrDes:bSetGet 	 		:= {|u| If(PCount()>0,nVlrDes:=u,nVlrDes)}
oGetVlrDes:Picture   		:= "@E 999,999,999.99"
oGetVlrDes:bWhen     		:= {|| .F.}
oGetVlrDes:bChange			:= {|| .T.}
oGetVlrDes:oFont			:= oFontStand

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ         Monta a Get - "Valor Multa"       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGetVlrMul:= TGET():Create(oTela)
oGetVlrMul:cName 	 		:= "oGetVlrMul"
oGetVlrMul:nLeft 	 		:= Fn220Res(8,.T.)
oGetVlrMul:nTop 		 	:= Fn220Res(52.4,.F.)
oGetVlrMul:nWidth 	 		:= Fn220Res(8,.T.)
oGetVlrMul:nHeight 	 		:= Fn220Res(2.7,.F.)
oGetVlrMul:lShowHint 		:= .F.
oGetVlrMul:lReadOnly 		:= .F.
oGetVlrMul:Align 	 		:= 0
oGetVlrMul:lVisibleControl 	:= .T.
oGetVlrMul:lPassword 		:= .F.
oGetVlrMul:lHasButton		:= .F. 
oGetVlrMul:cVariable 		:= "nVlrMul"
oGetVlrMul:bSetGet 	 		:= {|u| If(PCount()>0,nVlrMul:=u,nVlrMul)}
oGetVlrMul:Picture   		:= "@E 999,999,999.99"
oGetVlrMul:bWhen     		:= {|| .F.}
oGetVlrMul:bChange			:= {|| .T.}
oGetVlrMul:oFont			:= oFontStand

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ         Monta a Get - "Valor Multa"       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGetVlrJur:= TGET():Create(oTela)
oGetVlrJur:cName 	 		:= "oGetVlrJur"
oGetVlrJur:nLeft 	 		:= Fn220Res(8,.T.)
oGetVlrJur:nTop 		 	:= Fn220Res(55.7,.F.)
oGetVlrJur:nWidth 	 		:= Fn220Res(8,.T.)
oGetVlrJur:nHeight 	 		:= Fn220Res(2.7,.F.)
oGetVlrJur:lShowHint 		:= .F.
oGetVlrJur:lReadOnly 		:= .F.
oGetVlrJur:Align 	 		:= 0
oGetVlrJur:lVisibleControl 	:= .T.
oGetVlrJur:lPassword 		:= .F.
oGetVlrJur:lHasButton		:= .F. 
oGetVlrJur:cVariable 		:= "nVlrJur"
oGetVlrJur:bSetGet 	 		:= {|u| If(PCount()>0,nVlrJur:=u,nVlrJur)}
oGetVlrJur:Picture   		:= "@E 999,999,999.99"
oGetVlrJur:bWhen     		:= {|| .F.}
oGetVlrJur:bChange			:= {|| .T.}
oGetVlrJur:oFont			:= oFontStand

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ         Monta a Get - "Valor Total"       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGetVlrTot:= TGET():Create(oTela)
oGetVlrTot:cName 	 		:= "oGetVlrTot"
oGetVlrTot:nLeft 	 		:= Fn220Res(8,.T.)
oGetVlrTot:nTop 		 	:= Fn220Res(59,.F.)
oGetVlrTot:nWidth 	 		:= Fn220Res(8,.T.)
oGetVlrTot:nHeight 	 		:= Fn220Res(2.7,.F.)
oGetVlrTot:lShowHint 		:= .F.
oGetVlrTot:lReadOnly 		:= .F.
oGetVlrTot:Align 	 		:= 0
oGetVlrTot:lVisibleControl 	:= .T.
oGetVlrTot:lPassword 		:= .F.
oGetVlrTot:lHasButton		:= .F. 
oGetVlrTot:cVariable 		:= "nVlrTot"
oGetVlrTot:bSetGet 	 		:= {|u| If(PCount()>0,nVlrTot:=u,nVlrTot)}
oGetVlrTot:Picture   		:= "@E 999,999,999.99"
oGetVlrTot:bWhen     		:= {|| .F.}
oGetVlrTot:bChange			:= {|| .T.}
oGetVlrTot:oFont			:= oFontStand

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ       Monta a Combo "Forma Pagamento"       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oCmbForma:= TCOMBOBOX():Create(oTela)
oCmbForma:cName 	  		:= "oCmbForma"
oCmbForma:nLeft 	  		:= Fn220Res(8,.T.)
oCmbForma:nTop 	  			:= Fn220Res(62.3,.F.)
oCmbForma:nWidth 	  		:= Fn220Res(8,.T.)
oCmbForma:nHeight   		:= Fn220Res(2.8,.F.)
oCmbForma:lShowHint 		:= .F.
oCmbForma:lReadOnly 		:= .F.
oCmbForma:Align 	  		:= 0
oCmbForma:cVariable 		:= "cForma"
oCmbForma:bSetGet   		:= {|u| If(PCount()>0,cForma:=u,cForma)}
oCmbForma:lVisibleControl := .T.
oCmbForma:aItems    		:= aClone(aFormasPg)
oCmbForma:bWhen     		:= {|| .T.} 
oCmbForma:bChange			:= {|| Fn220VlRec() .and. Fn220CC() }
oCmbForma:oFont			:= oFontStand

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ      Monta a get "Valor Recebido"      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGetVlrRec:= TGET():Create(oTela)
oGetVlrRec:cName 	 		:= "oGetVlrRec"
oGetVlrRec:nLeft 	 		:= Fn220Res(8,.T.)
oGetVlrRec:nTop 		 	:= Fn220Res(65.6,.F.)
oGetVlrRec:nWidth 	 		:= Fn220Res(8,.T.)
oGetVlrRec:nHeight 	 		:= Fn220Res(2.7,.F.)
oGetVlrRec:lShowHint 		:= .F.
oGetVlrRec:lReadOnly 		:= .F.
oGetVlrRec:Align 	 		:= 0
oGetVlrRec:lVisibleControl 	:= .T.
oGetVlrRec:lPassword 		:= .F.
oGetVlrRec:lHasButton		:= .F. 
oGetVlrRec:cVariable 		:= "nVlrRec"
oGetVlrRec:bSetGet 	 		:= {|u| If(PCount()>0,nVlrRec:=u,nVlrRec)}
oGetVlrRec:Picture   		:= "@E 999,999,999.99"
oGetVlrRec:bWhen     		:= {|| .T.}
oGetVlrRec:bChange			:= {|| Fn220Troco() }
oGetVlrRec:bValid			:= {|| Fn220DspF() .and. Fn220VlRec() .and. Fn220Troco()}
oGetVlrRec:oFont			:= oFontStand

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ     Monta a get "Valor Troco"      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGetVlrTrc:= TGET():Create(oTela)
oGetVlrTrc:cName 	 		:= "oGetVlrTrc"
oGetVlrTrc:nLeft 	 		:= Fn220Res(8,.T.)
oGetVlrTrc:nTop 		 	:= Fn220Res(68.9,.F.)
oGetVlrTrc:nWidth 	 		:= Fn220Res(8,.T.)
oGetVlrTrc:nHeight 	 		:= Fn220Res(2.7,.F.)
oGetVlrTrc:lShowHint 		:= .F.
oGetVlrTrc:lReadOnly 		:= .F.
oGetVlrTrc:Align 	 		:= 0
oGetVlrTrc:lVisibleControl 	:= .T.
oGetVlrTrc:lPassword 		:= .F.
oGetVlrTrc:lHasButton		:= .F. 
oGetVlrTrc:cVariable 		:= "nVlrTrc"
oGetVlrTrc:bSetGet 	 		:= {|u| If(PCount()>0,nVlrTrc:=u,nVlrTrc)}
oGetVlrTrc:Picture   		:= "@E 999,999,999.99"
oGetVlrTrc:bWhen     		:= {|| .F.}
oGetVlrTrc:bChange			:= {|| .T.}
oGetVlrTrc:oFont			:= oFontStand 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ     Monta a MsSelect - "Titulos Pendentes"     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nTop  := Fn220Res(7.5,.F.) 	
nLeft := Fn220Res(0.5,.T.) 	
nDown := Fn220Res(28,.F.)
nRight:= Fn220Res(48.5,.T.)  	
oMark := MsSelect():New("TRB","TRB_OK",,aCmpBrw,,cMarca,{nTop,nLeft,nDown,nRight},,,,,aCores)
oMark:oBrowse:nHeight := 0
oMark:bAval  := { || Fn220Marca()}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ         Monta a getDados "Titulos a Baixar         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nTop  := Fn220Res(23,.F.) 		
nLeft := Fn220Res(9.5,.T.) 	
nDown := Fn220Res(33.8,.F.)  	
nRight:= Fn220Res(48.5,.T.)  	
aHeader := Fn220Head()
aLinhas := Fn220NLine()
oGetD   := MsNewGetDados():New(nTop,nLeft, nDown, nRight ,GD_UPDATE, /*cLinhaOk*/, /*cTudoOk*/,/*incremento*/,aCamposAlt,/*lVazio*/,999,/*cCampoOk*/,/*Superdel*/,/*cApagaOk*/,oTela,aHeader,aLinhas)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExibe a tela apos termino de montagem dos componetesณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oTela:Activate()


Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220Res  บAutor  ณCesar A. Bianchi    บ Data ณ  12/02/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao que transforma um percentual da tela em pixels conforบฑฑ
ฑฑบ          ณme a resolucao de video utilizada                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณnPerc  - Valor em percentual de video desejado		      บฑฑ
ฑฑบ          ณnWidht - Flag para controlar se a medida e vertical ou horz บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220Res(nPerc,lWidth)
Local nRet 

if lWidth
	nRet := nPerc * nResHor / 100
else
	nRet := nPerc * nResVer / 100
endif

Return nRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220NomClบAutor  ณCesar A. Bianchi    บ Data ณ  05/12/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna o nome do cliente e realiza validacoes conforme dadoบฑฑ
ฑฑบ          ณdigitado no CodCliente.                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220NomCl()
Local lRet := .T.
Local aArea := getArea()

if Valtype(cCodCli) == "C" .and. !Empty(cCodCli)
	dbSelectArea('SA1')
	SA1->(dbSetOrder(1))
	if SA1->(dbSeek(xFilial('SA1')+cCodCli))
		cNomCli := alltrim(SA1->A1_NOME)
		lRet := .T.	
	else
		msgStop(STR0058) //Cliente inexistente.
		cCodCli := Space(TamSx3('A1_COD')[1])
		cNomCli := Space(TamSx3('A1_NOME')[1])
	endif
endif

RestArea(aArea)
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220TRB  บAutor  ณCesar A. Bianchi    บ Data ณ  05/12/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta o arquivo de trabalho TRB                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220TRB()
Private aCmpTRB   := {}                      //Array com a estrutura do arquivo de trabalho TRB

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTrava o cursor enquanto carrega o arquivo de trabalhoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CursorWait()
       
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a aCmpBrw do arquivo de Trabalhoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !GetNewPar('MV_RMCLASS',.F.)
	aCmpBrw := {{ "TRB_OK"       ,,	 "Sel"        	, " " },;
				{ "TRB_PRE"  	 ,, STR0059    	  	, "@D" },;
				{ "TRB_NUM"      ,, STR0034     	, "@C" },; 
				{ "TRB_PARC"  	 ,, STR0035    		, "@C" },;
				{ "TRB_TIPO"     ,, STR0036       	, "@D" },;
				{ "TRB_SITUAC"   ,, STR0116 		, "@C" },;
				{ "TRB_NOME"     ,, STR0130      	, "@C" },; 
				{ "TRB_VENCTO"   ,, STR0061 		, "  /  /  " },;
				{ "TRB_MOEDA"    ,, STR0207      	, "@C" },; 
				{ "TRB_SALDO"  	 ,, STR0137 		, "@E 999,999,999,999.99" },;
				{ "TRB_VALOR"  	 ,, STR0062 		, "@E 999,999,999,999.99" },;
				{ "TRB_VLRORI" 	 ,, STR0206 		, "@E 999,999,999,999.99" },;
				{ "TRB_DESC"   	 ,, STR0063 		, "@E 999,999,999,999.99" },; 
				{ "TRB_MULTA"    ,, STR0064			, "@E 999,999,999,999.99" },;
				{ "TRB_VALJUR"   ,, STR0107			, "@E 999,999,999,999.99" },;
				{ "TRB_JUROS"  	 ,, STR0065			, "@E 999,999,999,999.99" },;
				{ "TRB_VLRT"  	 ,, STR0157	   		, "@E 999,999,999,999.99" },; 
				{ "TRB_HISTOR" 	 ,, STR0146			, "@!" 					  }} 
	
else
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCampos na ordem do cliente piloto - somente MV_RMCLASS .T.ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aCmpBrw := {{ "TRB_OK"       ,,	 "Sel"        	, " " },;
				{ "TRB_SITUAC"   ,, STR0116 		, "@C" },;
				{ "TRB_PRE"  	 ,, STR0059    	  	, "@D" },;                           
				{ "TRB_NUM"      ,, STR0034     	, "@C" },; 
				{ "TRB_PARC"  	 ,, STR0035    		, "@C" },;
				{ "TRB_TIPO"     ,, STR0036       	, "@D" },;			
				{ "TRB_NUMRA"    ,, STR0154       	, "@C" },;
				{ "TRB_ALUNO"    ,, STR0155       	, "@C" },;			
				{ "TRB_NOME"     ,, STR0060      	, "@C" },; 
				{ "TRB_VENCTO"   ,, STR0061 		, "  /  /  " },;
				{ "TRB_VALOR"  	 ,, STR0062 		, "@E 999,999,999,999.99" },;
				{ "TRB_SALDO"  	 ,, STR0137 		, "@E 999,999,999,999.99" },;
				{ "TRB_DESC"   	 ,, STR0063 		, "@E 999,999,999,999.99" },; 								
				{ "TRB_MULTA"    ,, STR0064			, "@E 999,999,999,999.99" },;
				{ "TRB_JUROS"  	 ,, STR0065			, "@E 999,999,999,999.99" },;
				{ "TRB_VLRT"  	 ,, STR0157			, "@E 999,999,999,999.99" },;
				{ "TRB_HISTOR" 	 ,, STR0146			, "@!" 					  }}			
endif			
			
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a estrutura do arquivo de trabalhoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Aadd( aCmpTRB, {"TRB_OK"			,"C"    ,2            			 	,0    })
Aadd( aCmpTRB, {"TRB_LEG"			,"C"    ,1            			 	,0    })
Aadd( aCmpTRB, {"TRB_PRE"			,"C"    ,TamSx3("E1_PREFIXO")[1]   ,0    })
Aadd( aCmpTRB, {"TRB_NUM"			,"C"    ,TamSx3("E1_NUM")[1]       ,0    })
Aadd( aCmpTRB, {"TRB_PARC"  		,"C"    ,TamSx3("E1_PARCELA")[1]   	,0    })
Aadd( aCmpTRB, {"TRB_TIPO"			,"C"    ,TamSx3("E1_TIPO")[1]      ,0    })
Aadd( aCmpTRB, {"TRB_NOME"			,"C"    ,TamSx3("E1_NOMCLI")[1]    ,0    })
Aadd( aCmpTRB, {"TRB_VENCTO"		,"D"    ,TamSx3("E1_VENCTO")[1]    ,0    })
Aadd( aCmpTRB, {"TRB_SITUAC"		,"C"    ,14       					,0    })
Aadd( aCmpTRB, {"TRB_SALDO"			,"N"    ,TamSx3("E1_VALOR")[1]     ,2    })
Aadd( aCmpTRB, {"TRB_VALOR"			,"N"    ,TamSx3("E1_VALOR")[1]     ,2    })
Aadd( aCmpTRB, {"TRB_VLRORI"		,"N"    ,TamSx3("E1_VALOR")[1]     ,2    })
Aadd( aCmpTRB, {"TRB_DESC"			,"N"    ,TamSx3("E1_DESCONT")[1]  	,2    })
Aadd( aCmpTRB, {"TRB_MULTA"			,"N"    ,TamSx3("E1_MULTA")[1]     ,2    })
Aadd( aCmpTRB, {"TRB_VALJUR"		,"N"    ,TamSx3("E1_VALJUR")[1]    ,2    })
Aadd( aCmpTRB, {"TRB_VLRT"			,"N"    ,TamSx3("E1_VALOR")[1]     ,2    })
Aadd( aCmpTRB, {"TRB_JUROS"			,"N"    ,TamSx3("E1_JUROS")[1]     ,2    })
Aadd( aCmpTRB, {"TRB_HISTOR"		,"C"    ,TamSx3("E1_HIST")[1]      ,0    })
Aadd( aCmpTRB, {"TRB_CLICOD"		,"C"    ,TamSx3("E1_CLIENTE")[1]  	,2    })
Aadd( aCmpTRB, {"TRB_CLILOJ"		,"C"    ,TamSx3("E1_LOJA")[1]     	,2    })
Aadd( aCmpTRB, {"TRB_MOEDA"			,"C"    ,TamSx3("CTO_SIMB")[1]     	,2    })
if GetNewPar('MV_RMCLASS',.F.)
	Aadd( aCmpTRB, {"TRB_NUMRA"       ,"C"    ,TamSx3("E1_NUMRA")[1]     	,0    })
	Aadd( aCmpTRB, {"TRB_ALUNO"       ,"C"    ,TamSx3("E1_NOMCLI")[1]    	,0    })
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria o arquivo de trabalhoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
iif(Select('TRB')>0,TRB->(dbCloseArea()),Nil)
Iif(File(cArqTRB + GetDBExtension()),FErase(cArqTRB  + GetDBExtension()) ,Nil)
cArqTRB := CriaTrab(aCmpTRB, .T.)		
dbUseArea(.T.,,cArqTRB,"TRB",.F.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria o indice 1 do arquivo de trabalhoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Iif(File(cIndTRB1 + OrdBagExt())    ,FErase(cIndTRB1 + OrdBagExt()     ) ,Nil)   
cIndTRB1 := CriaTrab(Nil, .F.)
IndRegua("TRB",cIndTRB1,"TRB_PRE + TRB_NUM + TRB_PARC + TRB_TIPO",,,STR0067)
dbClearIndex()
dbSetIndex(cIndTRB1 + OrdBagExt())
    
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณLibera o cursor do mouseณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CursorArrow()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220Head บAutor  ณCesar A. Bianchi    บ Data ณ  10/23/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Carrega o aHeader (Campos que serao exibidos na getDados.  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220Head()
Local aArea	     := GetArea()
Local aRet       := {}
Local nI 		 := 0
Local aCampos    := {"E1_PREFIXO","E1_NUM","E1_PARCELA","E1_TIPO","E1_NOMCLI","E1_VENCTO","E1_SALDO","E1_VALOR","E1_DESCONT","E1_JUROS","E1_MULTA"}
Local aCmpGet    := {}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDefine quais os campos poderao ser editados pelo usuarioณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aCamposAlt := Fn220Prof(__cUserID)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPosiciona no SX3ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
SX3->(dbSetOrder(1))
SX3->(MsSeek("SE1"))

While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == 'SE1'
	If aScan(aCampos,alltrim(SX3->X3_CAMPO)) > 0 .and. cNivel >= SX3->X3_NIVEL /*.and. X3USO(SX3->X3_USADO)*/
		aAdd( aRet,{ TRIM(X3Titulo()),;
				SX3->X3_CAMPO	,;
				SX3->X3_PICTURE	,;
				SX3->X3_TAMANHO	,;
				SX3->X3_DECIMAL	,;
				Fn220X3Val() 	,;
				SX3->X3_USADO	,;
				SX3->X3_TIPO	,;
				SX3->X3_F3		,;
				SX3->X3_CONTEXT	,;
				SX3->X3_CBOX	,;
				SX3->X3_RELACAO	,;
				".T."			,;
				SX3->X3_VISUAL	,;
				SX3->X3_VLDUSER	,;
				SX3->X3_PICTVAR	})
	EndIf	
	SX3->(dbSkip())
EndDo
     
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณColeta as posicoes dos camposณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nI := 1 to len(aRet)
	aADD(aCmpGet,aRet[nI,2])
Next nI
nPosSld := aScan(aCmpGet,'E1_SALDO')
nPosVlr := aScan(aCmpGet,'E1_VALOR')
nPosDes := aScan(aCmpGet,'E1_DESCONT')
nPosMul := aScan(aCmpGet,'E1_MULTA')
nPosPre := aScan(aCmpGet,'E1_PREFIXO')
nPosNum := aScan(aCmpGet,'E1_NUM')
nPosPar := aScan(aCmpGet,'E1_PARCELA')
nPosTip := aScan(aCmpGet,'E1_TIPO')
nPosJur := aScan(aCmpGet,'E1_JUROS')

RestArea(aArea)
Return aRet 
           
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220NLineบAutor  ณCesar A. Bianchi    บ Data ณ  27/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza o carregamento da 1 linha da aLinhas em branco.     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220NLine()
Local aRet   := {}
Local aArea  := getArea()
Local nI	 := 0
            
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria um linha do aLinhas em brancoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aAdd(aRet, Array( Len(aHeader)+1 ) )

For nI := 1 To Len(aHeader)
	aRet[Len(aRet),nI] := CriaVar( Alltrim(aHeader[nI,2]))
Next nI

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAtribui .F. para a coluna que determina se alinha do aLinhas esta deletada ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aRet[Len(aRet)][Len(aHeader)+1] := .F.

RestArea(aArea)
Return aRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220Seek บAutor  ณCesar A. Bianchi    บ Data ณ  05/12/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao que realiza a busca dos titulos em aberto para um cliบฑฑ
ฑฑบ          ณente e datas de intervalo previamente informados.           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function Fn220Seek()
Local aAreaPe := {}
Local cQuery := ""
Local lContinue := .T.
Local cFINCUST := alltrim(GetNewPar('MV_FINCUST',''))
Local cFINCOBR := alltrim(GetNewPar('MV_FINCOBR',''))
  
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTrava cursor do mouseณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CursorWait()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se os campos obrigatorios nao estao em brancoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if !lConsKey
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณValidacao da consulta utilizando apenas cod clienteณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	if Empty(cCodCli)
		msgStop(STR0068) //'C๓d. Cliente nใo preenchido'
		lContinue := .F.
	elseif Empty(dtos(dDataIn))
		msgStop(STR0069) //'Data De: nใo preenchida'
		lContinue := .F.
	elseif Empty(dtos(dDataFi))
		msgStop(STR0070) //'Data Ate: nใo preenchida'
		lContinue := .F.
	endif
else
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณValidacao da consulta utilizando PREFIXO+NUM+PARC+TIPOณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if Empty(cTitPre)
		msgStop(STR0041) //'Prefixo do titulo nใo preenchido'
		lContinue := .F.
	elseif Empty(cTitNum)
		msgStop(STR0042) //'Numero do titulo nใo preenchido'
		lContinue := .F.
	elseif Empty(cTitPar)
		msgStop(STR0043) //'Parcela do titulo nใo preenchido'
		lContinue := .F.
	elseif Empty(cTitTip)
		msgStop(STR0044) //'Tipo do titulo nใo preenchido'
		lContinue := .F.	
	endif
endif
	
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBusca os titulos em abertoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if lContinue
	cQuery := "SELECT SE1.E1_PREFIXO PREFIXO, SE1.E1_NUM NUMERO, SE1.E1_PARCELA PARCEL, SE1.E1_TIPO TIPO, SE1.E1_CLIENTE CLICOD, SE1.E1_LOJA CLILOJ, "
	cQuery += " SE1.E1_VENCTO VENCTO, SE1.E1_NOMCLI NOME, SE1.E1_VALOR VALOR, SE1.E1_DESCONT DESC1, SE1.E1_DECRESC DESC2, SE1.E1_MULTA MULTA, "
	cQuery += " SE1.E1_JUROS JUROS, SE1.E1_VALJUR VALJUR, SE1.E1_PORCJUR PORCJUR, SE1.E1_SALDO SALDO, SE1.E1_HIST HISTOR, SE1.E1_SITUACA SITUACA, "
	cQuery += " (SE1.E1_VALOR - SE1.E1_DESCONT + SE1.E1_MULTA) VLRTOT, SE1.E1_TXMOEDA TXMOEDA, SE1.E1_MOEDA MOEDA "
	if GetNewPar('MV_RMCLASS',.F.)
		cQuery += " , SE1.E1_NUMRA NUMRA, SE1.E1_VENCREA VENCREA "
	endif
	cQuery += " FROM " + retsqlname('SE1') + " SE1 "
	cQuery += " WHERE SE1.E1_FILIAL = '" + xFilial('SE1') + "'"
	cQuery += " 	AND SE1.E1_CLIENTE = '" + cCodCli + "'"
	cQuery += " 	AND SE1.E1_STATUS = 'A' "
	if !Empty(cTitPre) .and. !Empty(cTitNum) .and. !Empty(cTitPar) .and. !Empty(cTitTip)
		cQuery += " AND SE1.E1_PREFIXO = '" + cTitPre + "'"
		cQuery += " AND SE1.E1_NUM = '" + cTitNum + "'"
		cQuery += " AND SE1.E1_PARCELA = '" + cTitPar + "'"
		cQuery += " AND SE1.E1_TIPO = '" + cTitTip + "'"	
	else
		cQuery += " AND SE1.E1_VENCTO BETWEEN '" + dtos(dDataIn) + "' AND '" + dtos(dDataFi) + "'"
	endif
	if GetNewPar('MV_RMCLASS',.F.) .and. !Empty(cNumRa)
		cQuery += " AND SE1.E1_NUMRA = '" + cNumRa + "'" 	    	
	endif                                          	
	cQuery += " 	AND SE1.D_E_L_E_T_ = ' ' "
	cQuery += " ORDER BY SE1.E1_VENCTO, SE1.E1_PREFIXO, SE1.E1_NUM, SE1.E1_PARCELA, SE1.E1_TIPO "
	cQuery := ChangeQuery(cQuery)
	iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQL", .F., .T.)

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณLimpa o TRB para gravar os registros selecionadosณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    Fn220TRB()
    CursorWait() 
       
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGrava os registros selecionadosณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	While SQL->(!Eof())
		RecLock('TRB',.T.)
		TRB->TRB_OK		:= Fn220Check(SQL->PREFIXO,SQL->NUMERO,SQL->PARCEL,SQL->TIPO)
		TRB->TRB_PRE	:= SQL->PREFIXO
		TRB->TRB_NUM	:= SQL->NUMERO
		TRB->TRB_PARC	:= SQL->PARCEL
		TRB->TRB_TIPO	:= SQL->TIPO
		TRB->TRB_VENCTO	:= STOD(SQL->VENCTO)	
		TRB->TRB_NOME	:= SQL->NOME
		TRB->TRB_VALOR	:= Fn220Conv(SQL->VALOR,SQL->MOEDA,SQL->TXMOEDA) //SQL->VALOR 
		TRB->TRB_VLRORI := SQL->VALOR //Sem converter pela cotacao da moeda
		TRB->TRB_SALDO  := Fn220Conv(SQL->SALDO,SQL->MOEDA,SQL->TXMOEDA) //SQL->SALDO
		TRB->TRB_DESC   := Fn220Conv(F220CondD(SQL->PREFIXO,SQL->NUMERO,SQL->PARCEL,SQL->TIPO),SQL->MOEDA,SQL->TXMOEDA) //F220CondD(SQL->PREFIXO,SQL->NUMERO,SQL->PARCEL,SQL->TIPO)
		TRB->TRB_MULTA	:= Fn220Conv(F220CondM(SQL->PREFIXO,SQL->NUMERO,SQL->PARCEL,SQL->TIPO),SQL->MOEDA,SQL->TXMOEDA) //F220CondM(SQL->PREFIXO,SQL->NUMERO,SQL->PARCEL,SQL->TIPO)                                          
		TRB->TRB_JUROS	:= Fn220Conv(Fn220Juros(SQL->PREFIXO,SQL->NUMERO,SQL->PARCEL,SQL->TIPO),SQL->MOEDA,SQL->TXMOEDA) //Fn220Juros(SQL->PREFIXO,SQL->NUMERO,SQL->PARCEL,SQL->TIPO) 
		TRB->TRB_VALJUR	:= SQL->VALJUR
		TRB->TRB_VLRT	:= TRB_SALDO + TRB->TRB_JUROS + TRB->TRB_MULTA - TRB->TRB_DESC 
		TRB->TRB_HISTOR	:= SQL->HISTOR
		TRB->TRB_CLICOD	:= SQL->CLICOD 
		TRB->TRB_CLILOJ	:= SQL->CLILOJ
		TRB->TRB_MOEDA	:= Posicione('CTO',1,xFilial('CTO') + Padr("0"+alltrim(str(SQL->MOEDA)),TamSx3('CTO_SIMB')[1]),'CTO_SIMB')
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณDefine a situacao do tituloณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If alltrim(SQL->SITUACA)$cFINCUST
			TRB->TRB_SITUAC := STR0163    //Em Custodia
		elseif alltrim(SQL->SITUACA)$cFINCOBR
			TRB->TRB_SITUAC := STR0164    //Em Cobranca
		elseif SQL->VENCTO >= dtos(dDataBase)
			TRB->TRB_SITUAC := STR0165	   //A Vencer
		else
			TRB->TRB_SITUAC := STR0166	   //Vencido
		endif
        
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณDefine a legenda do tituloณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
        If SQL->TIPO $ cTipoC+cTipoD
			TRB->TRB_LEG	:= "6" //"Tํtulo de Cr้dito ou D้bito"
		Elseif SQL->TIPO $ MVABATIM+"|"+MVIRABT+"|"+MVINABT+"|"+MVCFABT+"|"+MVCSABT+"|"+MVPIABT+"|"+MVPROVIS+"|"+cTipoT
			TRB->TRB_LEG	:= "5" //"Titulo de imposto ou abatimento"		
		ElseIf Fn220Impst(TRB->TRB_PRE,TRB->TRB_NUM,TRB->TRB_PARC,TRB->TRB_TIPO,TRB->TRB_CLICOD,TRB->TRB_CLILOJ)
        	TRB->TRB_LEG    := "7" //"Tํtulo com tํtulos-filhos de imposto"	
		ElseIf alltrim(SQL->SITUACA) $ cFINCOBR
			TRB->TRB_LEG	:= "4"  //Titulo em Cobranca
		ElseIf alltrim(SQL->SITUACA) $ cFINCUST 
			TRB->TRB_LEG	:= "3" //"Titulo em Custodia"
		Elseif SQL->SALDO < SQL->VALOR 
			TRB->TRB_LEG	:= "1" //"Baixado parcialmente"
		Elseif SQL->SALDO <= 0
			TRB->TRB_LEG	:= "2" //"Baixado Baixado"
		Else
			TRB->TRB_LEG	:= "0" //"Titulo em aberto"	
		Endif	

		if GetNewPar('MV_RMCLASS',.F.)
			TRB->TRB_NUMRA  := SQL->NUMRA 
			TRB->TRB_ALUNO  := Fn220NomAlu(SQL->NUMRA)
		endif
		TRB->(msUnlock())
		SQL->(dbSkip())
	EndDo
	
	TRB->(dbGoTo(1))
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณValida se cliente possui ao menos 1 titulo em abertoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	if Empty(TRB->TRB_NUM)
		msgInfo(STR0045)	//'Nenhuma pendencia encontrada para este cliente.'
	else
		oBox2:lVisible		  := .T.	
		oBox2:Refresh()
		oMark:oBrowse:nHeight := Fn220Res(28,.F.)
		oMark:oBrowse:Refresh()
	endif
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณLibera o cursor do mouseณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CursorArrow()
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
	
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExecuta o Ponto de Entrada Fn220Psq, para exibi็ใo ณ
//ณde telas de alerta personalizadas do cliente       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if ExistBlock("Fn220Psq")
	aAreaPe := getArea()
	Fn220DsbKy()
	ExecBlock("Fn220Psq", .F., .F.,{__cUserID,cLoteCx,cCodCli,dDataIn,dDataFi,cNumRa})
	Fn220EnbKy()
	RestArea(aAreaPe)
endif

cNumRa := ""
TRB->(dbGoTop())	
Return                   

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220MarcaบAutor  ณCesar A. Bianchi    บ Data ณ  08/12/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza a marcacao de uma linha da MsSelect "Titulos Penden-บฑฑ
ฑฑบ          ณtes". Adiciona a linha marcada na getDados "Titulos a Baixarบฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220Marca()
Local lMarca 	:= Iif( TRB->TRB_OK <> cMarca, .T., .F.)
Local lContinue := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se a linha ja foi marcadaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if lMarca

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณValida se o titulo nao esta em cobranca/custodiaณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if (lContinue .and. (TRB->TRB_LEG == '3' .or. TRB->TRB_LEG == '4'))
		lContinue := .F.
	    MsgInfo(STR0162) //"Nใo ้ permitida a baixa de titulos que nใo estใo em carteira"
	endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณValida se eh um tipo nao permitido pra baixaณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if lContinue .and. TRB->TRB_TIPO $ MVABATIM+"|"+MVIRABT+"|"+MVINABT+"|"+MVCFABT+"|"+MVCSABT+"|"+MVPIABT+"|"+MVPROVIS+"|"+cTipoT
	    MsgInfo(STR0199) //"Nใo ้ permitida a baixa de titulos de abatimento ou imposto"
		lContinue := .F. 
	EndIf

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณValida se nao eh titulo de debitoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    if lContinue .and. TRB->TRB_TIPO $ cTipoD
     	MsgInfo(STR0202) //"Nใo ้ permitida a baixa de titulos do tipo Nota de D้bito"
     	lContinue := .F.
    Endif

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณValida se nao eh titulo de creditoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    if lContinue .and. TRB->TRB_TIPO $ cTipoC .and. !ExistBlock("Fn220NCC")
     	MsgInfo(STR0203) //"Nใo ้ permitida a baixa de titulos do tipo Nota de D้bito"
     	lContinue := .F.
    Endif
    
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณValida se nao tem titulos-filho de imposto (PIS/COFINS/ETC)ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    if lContinue .and. TRB->TRB_LEG == '7'
       	MsgInfo(STR0204) //"Este tํtulo possui titulos-filhos de imposto e nใo pode ser baixado por esta rotina"
	    lContinue := .F.
    Endif
    
	if lContinue
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณPreenche a Marcaณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
		RecLock( "TRB", .F. )
		TRB->TRB_OK := iif( lMarca, cMarca, "  " )
		TRB->( MsUnlock() )
		oMark:oBrowse:Refresh(.T.)
	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณAdiciona a linha marcada na getDados "Titulos a Baixar"ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Fn220AdGet(TRB->TRB_PRE,TRB->TRB_NUM,TRB->TRB_PARC,TRB->TRB_TIPO,TRB->TRB_NOME,TRB->TRB_VENCTO,TRB->TRB_VALOR,TRB->TRB_SALDO,TRB->TRB_DESC,TRB->TRB_MULTA,TRB->TRB_JUROS)
	Endif	
else
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณLimpa a marcaณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤู
	RecLock( "TRB", .F. )
	TRB->TRB_OK := "  " 
	TRB->( MsUnlock() )
	oMark:oBrowse:Refresh(.T.)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณRemove a linha marcada da getDados "Titulos a Baixar" ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Fn220DlGet(TRB->TRB_PRE,TRB->TRB_NUM,TRB->TRB_PARC,TRB->TRB_TIPO)
endif 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSempre limpa a forma de pagamento ao Marcar um novo tituloณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oCmbForma:nAt := 1
oCmbForma:Refresh()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณLimpa o array de Operadoras financeiras.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aLinhasCC := {}
cDescAdm 	:= ""
cCodAdm		:= ""
cCondicao	:= ""
cDescCon	:= ""
if Select('TRC') > 0
	dbSelectArea('SE1')
	TRC->(dbCloseArea())
endif


		
Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220AdGetบAutor  ณCesar A. Bianchi    บ Data ณ  08/12/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAdiciona um titulo a pagar na getDados "Titulos a Baixar" a บฑฑ
ฑฑบ          ณpartir da marcacao do mesmo na MsSelect "Titulos Pendentes" บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220AdGet(cPrefixo,cNum,cParc,cTipo,cNome,dVencto,nValor,nSaldo,nDesc,nMulta,nJuros)
        
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTrava Cursor do mouseณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CursorWait()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se a aLinhas esta em brancoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if Empty(oGetD:aCols[1,6])
	aLinhas := {}
else
	aLinhas := aClone(oGetD:aCols)
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAdiciona a linha marcada na aLinhasณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aAdd(aLinhas,{cPrefixo,cNum,cParc,cTipo,cNome,dVencto,nValor,nSaldo,nDesc,nMulta,nJuros,.F.})
oGetD:aCols := aClone(aLinhas)
oGetD:oBrowse:Refresh()
oGetD:Refresh() 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณContabiliza o total de titulos dentro da aLinhasณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Fn220Soma()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณLibera Cursor do mouseณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CursorArrow()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220DlGetบAutor  ณCesar A. Bianchi    บ Data ณ  08/12/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRemove um titulo a pagar da GetDados "Titulos a Baixar" a   บฑฑ
ฑฑบ          ณpartir da desmarcacao na MsSelect "Titulos Pendentes"       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220DlGet(cPrefixo,cNum,cParc,cTipo)
Local nI := 1 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTrava Cursor do mouseณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CursorWait()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVarre a aLinhas inteira, procurando o titulo a ser excluidoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aLinhas := aClone(oGetD:aCols)
For nI := 1 to len(aLinhas)
	if !aLinhas[nI,len(aLinhas[nI])]  //::Somente linhas nao deletadas 
		if alltrim(aLinhas[nI,nPosPre]) == alltrim(cPrefixo) .and. ;
		   alltrim(aLinhas[nI,nPosNum]) == alltrim(cNum)  .and.    ;
		   alltrim(aLinhas[nI,nPosPar]) == alltrim(cParc) .and.    ;
		   alltrim(aLinhas[nI,nPosTip]) == alltrim(cTipo) 
		
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณDeleta o item da aLinhasณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			aDel(aLinhas, nI)
			aSize(aLinhas,len(aLinhas) - 1)
   
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณVerifica se a aLinhas ficou vaziaณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			if len(aLinhas) <= 0
				aLinhas := Fn220Nline()			
			endif 
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza a getDadosณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oGetD:aCols := aClone(aLinhas)
			oGetD:oBrowse:Refresh()
			oGetD:Refresh()
			
			exit
		endif
	endif
Next nI

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณContabiliza o total de titulos dentro da aLinhasณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Fn220Soma()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณLibera Cursor do mouseณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CursorArrow()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220Soma บAutor  ณCesar A. Bianchi    บ Data ณ  08/12/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza a soma de todos os titulos lancados dentro da GetDadบฑฑ
ฑฑบ          ณ"Titulos a Pagar"                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220Soma()
Local nI := 0
       
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณReinicia todas as variaveisณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nVlrSld := 0
nVlrDes := 0
nVlrMul := 0
nVlrTot := 0
nVlrJur := 0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ                                   
//ณContabiliza com os valores encontrados na aLinhasณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nI := 1 to len(oGetD:aCols)
	if !oGetD:aCols[nI,len(oGetD:aCols[nI])]  //::Somente linhas nao deletadas 
		nVlrSld += oGetD:aCols[nI,nPosSld]
		nVlrDes += oGetD:aCols[nI,nPosDes]
		nVlrMul += oGetD:aCols[nI,nPosMul]
		nVlrJur += oGetD:aCols[nI,nPosJur]
	endif
Next ni
nVlrTot := nVlrSld + nVlrMul - nVlrDes + nVlrJur

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAtualiza os objetos de valorณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGetVlrTot:Refresh()
oGetVlrDes:Refresh()
oGetVlrMul:Refresh()
oGetVlrJur:Refresh()
oGetVlrSld:Refresh()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220CheckบAutor  ณCesar A. Bianchi    บ Data ณ  08/12/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAnalisa se o titulo ja existe dentro da getDados "Titulos a บฑฑ
ฑฑบ          ณBaixar"                                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220Check(cPrefixo,cNum,cParc,cTipo)
Local cRet := ""
Local nI   := 0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVarre a getDados em busca do tituloณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nI := 1 to len(oGetD:aCols)
	if !oGetD:aCols[nI,len(oGetD:aCols[nI])]  //::Somente linhas nao deletadas 
		if alltrim(oGetD:aCols[nI,nPosPre]) == alltrim(cPrefixo) .and. ;
		   alltrim(oGetD:aCols[nI,nPosNum]) == alltrim(cNum)  .and.    ;
		   alltrim(oGetD:aCols[nI,nPosPar]) == alltrim(cParc) .and.    ;
		   alltrim(oGetD:aCols[nI,nPosTip]) == alltrim(cTipo) 
		     
		   cRet := cMarca
		   Exit
		endif
	endif
Next nI		

Return cRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220X3ValบAutor  ณCesar A. Bianchi    บ Data ณ  12/08/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta o X3_VALID da getDados conforme campo.                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObs.      ณEste tratamento esta sendo realizado dinamicamente pois se aบฑฑ
ฑฑบ          ณvalidacao especifica for adicionada no SX3, este refletira  บฑฑ
ฑฑบ          ณimpactos em outras rotinas da controladoria. 				  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220X3Val()
Local aArea := getArea()
Local cRet := SX3->X3_VALID
              
If alltrim(SX3->X3_CAMPO) == "E1_DESCONT"
	cRet := "Fn220Contr('D') "
elseif alltrim(SX3->X3_CAMPO) == "E1_MULTA"
	cRet := "Fn220Contr('M')"
elseif alltrim(SX3->X3_CAMPO) == "E1_JUROS"
	cRet := "Fn220Contr('J')"	
endif

RestArea(aArea)
Return cRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220ContrบAutor  ณCesar A. Bianchi    บ Data ณ  14/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExecuta as funcoes de controle verificando se o usuario con บฑฑ
ฑฑบ          ณcedeu descontos, multas ou juros alem de suas alcadas definiบฑฑ
ฑฑบ          ณdas no cadastro de operadores                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function Fn220Contr(cOption)
Local lRet := .F.
Local lSuper := .F.

if Alltrim(cOption) == "D"
   MsgRun ( STR0144 + " descontos ", "", {|| lRet := Fn220Desc()} )
elseif alltrim(cOption) == "M"
   MsgRun ( STR0144 + " multas ", "", {|| lRet := Fn220Multa()} )
elseif alltrim(cOption) == "J"
   MsgRun ( STR0144 + " juros ", "", {|| lRet := Fn220JLim()} )
endif


Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220Desc บAutor  ณCesar A. Bianchi    บ Data ณ  08/12/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCalcula no total de descontos concedidos na getDados para   บฑฑ
ฑฑบ          ณalimentar o campo "Valor Desconto" e valida se o desconto   บฑฑ
ฑฑบ          ณaplicado excede o maximo permitido no cadastro de operador  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function Fn220Desc()
Local nI    	:= 0
Local lRet  	:= .T.
Local aArea 	:= getArea()
Local nDescOri 	:= 0
Local nDescUsu 	:= 0
Local nDescTot 	:= 0
Local cType		:= Posicione('FID',1,xFilial('FID')+__cUserID,'FID_TPDES')
Local nPerc		:= 0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณContabiliza o total de Descontos originais (ja estao presentes na SE1)  ณ
//ณConsidera para isto o PE do cliente caso ele o tenha "F220DesUsu"       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nI := 1 to len(oGetD:aCols)
	nDescOri += F220CondD(oGetD:aCols[nI,nPosPre],oGetD:aCols[nI,nPosNum],oGetD:aCols[nI,nPosPar],oGetD:aCols[nI,nPosTip])
Next nI
             
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณContabiliza o total de descontos presente na gridณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nI := 1 to len(oGetD:aCols)
	if nI != oGetD:nAt
		nDescTot += oGetD:aCols[nI,nPosDes]
	else
		nDescTot += M->E1_DESCONT
	endif
Next nI

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณContabiliza o total de descontos que o usuario deuณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nDescUsu := nDescTot - nDescOri

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSe valor eh negativo, entao usuario diminui o desconto original. ณ
//ณMultiplica a diferenca por -1 para saber se esta dentro do limiteณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nDescUsu < 0
	nDescUsu := nDescUsu * (-1)
EndIf
 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณConverte o valor do desconto em percentualณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nPerc := nDescUsu * 100 / nVlrSld
		                 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณValida se o desconto excede o permitido pelo operador (para mais)ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "SELECT COUNT(*) OK FROM " + retsqlname('FID') + " FID "
cQuery += " WHERE FID.FID_FILIAL = '" + xFilial('FID') + "'"
cQuery += " 	AND FID.FID_USER = '" + __cUserID + "'"
cQuery += " 	AND FID.FID_DESC = '1' "
cQuery += " 	AND FID.FID_MAXDES >= " + iif(cType == "V",alltrim(str(nDescUsu)),alltrim(str(nPerc)))
cQuery += " 	AND FID.D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery(cQuery)
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQL", .F., .T.)
lRet := iif(SQL->OK > 0,.T.,.F.)
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
		   
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExibe alerta ao usuario caso tenha excedido limite de descontosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if !lRet
	if Aviso(STR0046,STR0047 + STR0176,{STR0174,STR0175}) == 1//O valor digitado excede o limite mแximo de desconto que este operador pode conceder.
	 	if Fn220Super()
 		
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o campo get Valor Descontoณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	 		lRet := .T.
			nVlrDes := nDescTot
			nVlrTot := nVlrSld + nVlrMul - nVlrDes + nVlrJur
			Fn220Troco()
			oGetVlrDes:Refresh()   
			oGetVlrTot:Refresh()	
	 	endif
	endif
else
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAtualiza o campo get Valor Descontoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	nVlrDes := nDescTot
	nVlrTot := nVlrSld + nVlrMul - nVlrDes + nVlrJur
	Fn220Troco()
	oGetVlrDes:Refresh()   
	oGetVlrTot:Refresh()
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณValida se o desconto eh superior ao valor do tituloณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if lRet .and. M->E1_DESCONT > oGetD:aCols[oGetD:nAt,nPosSld] + oGetD:aCols[oGetD:nAt,nPosMul] + oGetD:aCols[oGetD:nAt,nPosJur]
	Aviso(STR0046,STR0105,{STR0048})  //Desconto ้ maior que o valor do tํtulo acrescido de multa.
	lRet := .F.
endif

RestArea(aArea)	
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220MultaบAutor  ณCesar A. Bianchi    บ Data ณ  08/12/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCalcula no total de Multas concedidas na getDados "T Baixar"บฑฑ
ฑฑบ          ณpara alimentar o campo "Valor Multa"                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function Fn220Multa()
Local nI    	:= 0
Local lRet  	:= .T.
Local aArea 	:= getArea()
Local nMulOri	:= 0
Local nMulTot 	:= 0
Local nMulUsu	:= 0
Local nMulLim	:= 0
Local nPerc		:= 0
Local cType		:= Posicione('FID',1,xFilial('FID')+__cUserID,'FID_TPMUL')
                  
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณContabiliza o total de Multas originais (ja estao presentes na SE1)  ณ
//ณConsidera para isto o PE do cliente caso ele o tenha "Fn220MulUsu"   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nI := 1 to len(oGetD:aCols)
	nMulOri += F220CondM(oGetD:aCols[nI,nPosPre],oGetD:aCols[nI,nPosNum],oGetD:aCols[nI,nPosPar],oGetD:aCols[nI,nPosTip])
Next nI

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณContabiliza o total de multas ja concedidasณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nI := 1 to len(oGetD:aCols)
	if nI != oGetD:nAt
		nMulTot += oGetD:aCols[nI,nPosMul]
	else
		nMulTot += M->E1_MULTA
	endif
Next nI

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณContabiliza o total de multas que o usuแrio concedeuณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nMulUsu := nMulTot - nMulOri

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณConverte o valor do desconto em percentualณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nPerc := nMulUsu * 100 / nVlrSld

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณColeta o valor de limite de multa que este usuario pode atribuirณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "SELECT FID.FID_MAXMUL MAXMUL FROM " + retsqlname('FID') + " FID "
cQuery += " WHERE FID.FID_FILIAL = '" + xFilial('FID') + "'"
cQuery += " 	AND FID.FID_USER = '" + __cUserID + "'"
cQuery += " 	AND FID.FID_MULTA = '1' "
cQuery += " 	AND FID.D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery(cQuery)
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQL", .F., .T.)
nMulLim := SQL->MAXMUL

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se o total de multas que o usuario deu excede seu limite (para mais ou para menos)ณ
//ณDe acordo com as alcadas do usuario (V= Valor, P=Percentual)								  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if cType == "V"
	if nMulUsu > nMulLim
	 	lRet := .F. 		//Valor excede o limite do usuario para MAIS
	elseif nMulUsu > 0
	 	lRet := .T.			//Desconto esta entre o limite o usuario para MAIS
	else
		if (nMulOri - nMulTot) > nMulLim
			lRet := .F.	 	//Desconto excede o limite do usuario para MENOS
	 	else
			lRet := .T.	 	//Desconto esta entre o limite do usuario para MENOS
	 	endif		 
	endif
else
	If nPerc > nMulLim
	 	lRet := .F.	 		//Valor excede o limite do usuario para MAIS
	elseif nPerc > 0
		lRet := .T.			//Desconto esta entre o limite do usuario para MAIS
	else
	    if (nMulOri * 100 / nVlrSld) - (nMulTot * 100 / nVlrSld) > nMulLim
			lRet := .F.	 	//Desconto excede o limite do usuario para MENOS
	 	else
			lRet := .T.	 	//Desconto esta entre o limite do usuario para MENOS
	 	endif
	endif
endif
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)

if !lRet
	if Aviso(STR0046,STR0049 + STR0176,{STR0174,STR0175}) == 1	//'O valor digitado excede o limite mแximo de multa que este operador pode conceder'
		if Fn220Super()  		
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o campo get Valor Multa   ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			lRet := .T.
			nVlrMul := nMulTot 
			nVlrTot := nVlrSld + nVlrMul - nVlrDes + nVlrJur
			Fn220Troco()
			oGetVlrMul:Refresh()
			oGetVlrTot:Refresh()
		endif
	endif
else
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAtualiza o campo get Valor Multa   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	nVlrMul := nMulTot 
	nVlrTot := nVlrSld + nVlrMul - nVlrDes + nVlrJur
	Fn220Troco()
	oGetVlrMul:Refresh()
	oGetVlrTot:Refresh()
endif
                        
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณValida se o desconto eh superior ao valor do tituloณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if lRet .and. oGetD:aCols[oGetD:nAt,nPosDes] > oGetD:aCols[oGetD:nAt,nPosSld] + M->E1_MULTA + oGetD:aCols[oGetD:nAt,nPosJur]
	Aviso(STR0046,STR0106,{STR0048})  //Desconto ้ maior que o valor do tํtulo acrescido de multa.
	lRet := .F.
endif

RestArea(aArea)
Return lRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220JLim บAutor  ณCesar A. Bianchi    บ Data ณ  08/12/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCalcula o total de juros concedidos na getDados para   	  บฑฑ
ฑฑบ          ณalimentar o campo "Valor Juros" e valida se o Juros		  บฑฑ
ฑฑบ          ณaplicado excede o maximo permitido no cadastro de operador  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function Fn220JLim()
Local nI    	:= 0
Local lRet  	:= .T.
Local aArea 	:= getArea()
Local cType		:= Posicione('FID',1,xFilial('FID')+__cUserID,'FID_TPJUR')
Local nPerc		:= 0 
Local nJurOri	:= 0
Local nJurTot	:= 0
Local nJurUsu	:= 0
Local nJurLim   := 0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณContabiliza o total de Juros originais (ja estao presentes na SE1)  ณ
//ณConsidera para isto o PE do cliente caso ele o tenha "Fn220MulUsu"  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nI := 1 to len(oGetD:aCols)
	nJurOri += Fn220Juros(oGetD:aCols[nI,nPosPre],oGetD:aCols[nI,nPosNum],oGetD:aCols[nI,nPosPar],oGetD:aCols[nI,nPosTip])
Next nI

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณContabiliza o total de juros ja concedidasณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nI := 1 to len(oGetD:aCols)
	if nI != oGetD:nAt
		nJurTot += oGetD:aCols[nI,nPosJur]
	else
		nJurTot += M->E1_JUROS
	endif
Next nI

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณContabiliza o total de juros que o usuแrio concedeuณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nJurUsu := nJurTot - nJurOri

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณConverte o valor do juros concedidos e descontados em percentualณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nPerc := nJurUsu * 100 / nVlrSld
 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณColeta o valor de limite de multa que este usuario pode atribuirณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "SELECT FID.FID_MAXJUR MAXJUR FROM " + retsqlname('FID') + " FID "
cQuery += " WHERE FID.FID_FILIAL = '" + xFilial('FID') + "'"
cQuery += " 	AND FID.FID_USER = '" + __cUserID + "'"
cQuery += " 	AND FID.FID_JUROS = '1' "
cQuery += " 	AND FID.D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery(cQuery)
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQL", .F., .T.)
nJurLim := SQL->MAXJUR

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se o total de multas que o usuario deu excede seu limite (para mais ou para menos)ณ
//ณDe acordo com as alcadas do usuario (V= Valor, P=Percentual)								  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if cType == "V"
	if nJurUsu > nJurLim
	 	lRet := .F. 		//Valor excede o limite do usuario para MAIS
	elseif nJurUsu > 0
	 	lRet := .T.			//Desconto esta entre o limite o usuario para MAIS
	else
		if (nJurOri - nJurTot) > nJurLim
			lRet := .F.	 	//Desconto excede o limite do usuario para MENOS
	 	else
			lRet := .T.	 	//Desconto esta entre o limite do usuario para MENOS
	 	endif		 
	endif
else
	If nPerc > nJurLim
	 	lRet := .F.	 		//Valor excede o limite do usuario para MAIS
	elseif nPerc > 0
		lRet := .T.			//Desconto esta entre o limite do usuario para MAIS
	else
	    if (nJurOri * 100 / nVlrSld) - (nJurTot * 100 / nVlrSld) > nJurLim
			lRet := .F.	 	//Desconto excede o limite do usuario para MENOS
	 	else
			lRet := .T.	 	//Desconto esta entre o limite do usuario para MENOS
	 	endif
	endif
endif
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)	
	   
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExibe alerta ao usuario caso tenha excedido limite de jurosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if !lRet
	if Aviso(STR0046,STR0143 + STR0176,{STR0174,STR0175}) == 1//O valor digitado excede o limite mแximo de juros que este operador pode conceder.
	   if Fn220Super()
	   	
	   	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณAtualiza o campo get Valor Descontoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		lRet := .T.
		nVlrJur := nJurTot
		nVlrTot := nVlrSld + nVlrMul - nVlrDes + nVlrJur
		Fn220Troco()
		oGetVlrJur:Refresh()   
		oGetVlrTot:Refresh()
	   endif
	endif
else
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAtualiza o campo get Valor Descontoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	nVlrJur := nJurTot
	nVlrTot := nVlrSld + nVlrMul - nVlrDes + nVlrJur
	Fn220Troco()
	oGetVlrJur:Refresh()   
	oGetVlrTot:Refresh()
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณValida se o desconto eh superior ao valor do tituloณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if lRet .and. oGetD:aCols[oGetD:nAt,nPosDes] > oGetD:aCols[oGetD:nAt,nPosSld] + oGetD:aCols[oGetD:nAt,nPosMul] + M->E1_JUROS
	Aviso(STR0046,STR0105,{STR0048})  //Desconto ้ maior que o valor do tํtulo acrescido de multa.
	lRet := .F.
endif

RestArea(aArea)	
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220TrocoบAutor  ณCesar A. Bianchi    บ Data ณ  08/12/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCalcula o valor de troco e alimenta a get "Valor Troco"     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220Troco() 
Local lRet := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se o valor pago eh menor que o valor totalณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if nVlrRec >= nVlrTot
	nVlrTrc := nVlrRec - nVlrTot
else
	nVlrTrc := 0
endif


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAtualiza as combosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGetVlrTrc:Refresh()


Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220DspF บAutor  ณCesar A. Bianchi    บ Data ณ  08/12/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExibe uma interface de acordo com a forma de pagamento esco บฑฑ
ฑฑบ          ณlhida e apos digitar o valor recebido                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220DspF()

if '2' $ cForma .and. ValType(nVlrRec) == "N" .and. nVlrRec > 0 
	//Se forma de pagamento for cheque, abre o cadastro de cheques
	Fn220CChq()
	
elseif ('3' $ cForma .or. '4' $ cForma) .and. ValType(nVlrRec) == "N" .and. nVlrRec > 0
	//Se forma de pagamento for cartao, abre o cadastro de cartoes
	Fn220CartC()    

elseif '6' $ cForma .and. ValType(nVlrRec) == "N" .and. nVlrRec > 0
	//Se forma de pagamento for Mix, abre a tela de Mix    
	F220MixDlg()

endif

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220CleanบAutor  ณCesar A. Bianchi    บ Data ณ  08/12/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLimpa a tela com os dados apresentados.                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220Clean()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณReseta as variaveisณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cCodCli	:= Space(TamSx3('A1_COD')[1])
cNomCli := Space(TamSx3('A1_NOME')[1])
dDataIn := iif(lEnablePsq,CtoD("  /  /  "),CtoD("01/01/1950"))	 //Variavel auxiliar do objeto get - Data De
dDataFi := iif(lEnablePsq,CtoD("  /  /  "),CtoD("31/12/2049"))	 //Variavel auxiliar do objeto get - Data Ate
nVlrSld := 0
nVlrDes := 0
nVlrMul := 0
nVlrTot := 0
nVlrRec := 0
nVlrTrc := 0 
nVlrJur := 0 
cTitPre := Space(TamSx3('E1_PREFIXO')[1])
cTitNum := Space(TamSx3('E1_NUM')[1])
cTitPar := Space(TamSx3('E1_PARCELA')[1])
cTitTip := Space(TamSx3('E1_TIPO')[1])
aLinhasCC := {}
cCondicao := ""
cDescAdm := ""
cCodAdm	:= ""
cTrans  := Space(40)
cNumRa	:= ""
nMixDin := 0
nMixChq := 0
nMixDeb := 0
nMixCrd := 0
nMixNcc := 0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณLimpa a GetDados "Titulos a Baixar"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aLinhas := Fn220NLine()
oGetD:aCols := aClone(aLinhas)
oGetD:oBrowse:Refresh()
oGetD:Refresh()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณLimpa a MsSelect "Titulos Pendentes"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Fn220TRB()
iif(Select('TRC')>0,TRC->(dbCloseArea()),Nil)                                       
Iif(File(cArqTRC + GetDBExtension()),FErase(cArqTRC  + GetDBExtension()) ,Nil)
Iif(File(cIndTRC1 + OrdBagExt())    ,FErase(cIndTRC1 + OrdBagExt()     ) ,Nil) 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAtualiza os objetos graficosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oCmbForma:nAt := 1
oCmbForma:Refresh()
oGetVlrSld:Refresh()
oGetVlrTot:Refresh()
oGetVlrMul:Refresh()
oGetVlrDes:Refresh()
oGetVlrRec:Refresh()
oGetVlrTrc:Refresh()
oGetVlrJur:Refresh()
oGetTitPre:Refresh()
oGetTitNum:Refresh()
oGetTitPar:Refresh()
oGetTitTip:Refresh()
oGetCodCli:Refresh()
oGetNomCli:Refresh()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExibe o logo novamenteณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oMark:oBrowse:nHeight := 0
oGetNomCli:Refresh()
oBox2:lVisible		:= .F.	
oBox2:Refresh()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณLimpa as linhas do MixdePagamentoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aLin :=  {}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณLimpa o Cad. Chequesณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aColsSEF := {}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRetorna a busca para o padraoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
lConskey := .F.

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220BaixaบAutor  ณCesar A. Bianchi    บ Data ณ  08/12/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExecuta a funcao que realiza a baixa dos titulos presentes  บฑฑ
ฑฑบ          ณdentro da getDados "Titulos a Baixar". Valida os dados e PEsบฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220Baixa()
Local lContinue := .T.
Local cOk		:= ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se o caixa nao esta fechadoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if !Fn220CxaOk()
	Return
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se foi selecionada uma forma de pagamentoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if Empty(cForma)
	msgStop(STR0072) //'Selecione a Forma de Pagamento'
	Return
endif


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณValida se valor a baixar ้ maior que zeroณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if (nVlrTot > 0 .and. nVlrRec > 0)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica se data limite operacoes OKณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If SuperGetMv("MV_BXDTFIN",,"1") == "2" .and.!DtMovFin()
		lContinue := .F.
	Endif
		
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica se nao existe nehum titulo anterior ao de matricula em abertoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if GetNewPar("MV_RMCLASS",.F.)
		lContinue := Fn220ValTi()
	endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSe forma de pagamento for NCC, executa PE de validacaoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if lContinue .and. ExistBlock("Fn220NCC")
		Fn220DsbKy()		
		lContinue := ExecBlock("Fn220NCC", .F., .F.,{__cUserID,cLoteCx,cCodCli,oGetD:aCols,nVlrTot})
		Fn220EnbKy()
	Endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSe forma de pagamento igual a Cartao, verifica se selecionou Administradora e Condicaoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if lContinue .and. ('3' $ cForma .or. '4' $ cForma)
		if len(aLinhasCC) <= 0 .or. Empty(cCondicao)
			lContinue := .F.
			Aviso(STR0135,STR0136,{STR0048}) //"Selecione uma Administradora Financeira e uma condi็ใo de pagamento vแlida antes de prosseguir com a baixa dos titulos marcados." 
		endif
	endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSe for forma de pagamento Cheques, verifica se ao menos 1 foi cadastradoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if lContinue .and. '2' $ cForma .and. len(aColsSEF) <= 0
		Aviso(STR0138,STR0139,{STR0048})
		lContinue := .F.			
	endif
	 
   	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSe forma de pagamento for Mix e possuir cheques, verifica se ao menos 1 foi cadastradoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    if lContinue .and. '6' $ cForma .and. nMixChq > 0 .and. len(aColsSEF) <= 0
		Aviso(STR0138,STR0189,{STR0048}) //"Cadastre os cheques envolvidos na opera็ใo antes de proseguir com a baixa atrav้s da forma de pagamento '6-Mix'"
		lContinue := .F.
    endif

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica se o valor recebido ้ superior ao totalณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if '2345' $ cForma .and. nVlrRec > nVlrTot
		lContinue := .F.
		Aviso(STR0120,STR0195,{STR0048}) //'Valor recebido ้ superior ao total e a forma de pagamento escolhida nao permite troco. Impossivel continuar'		                                        	
	elseif '6' $ cForma .and. nMixDin <= nVlrTrc .and. nVlrRec > 0 .and. nVlrRec > nVlrTot
		//Se for mix, somente permite valor superior caso haja dinheiro superior ao troco (justifica o troco)
		lContinue := .F.
		Aviso(STR0120,STR0196,{STR0048}) // "O valor de troco da opera็ใo execede o total em dinheiro cadastrado no Mix. Troco nใo ้ suportado."				
	endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica se o valor recebido ้ inferior ao totalณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if nVlrRec < nVlrTot
		lContinue := msgYesNo(STR0071) //Valor recebido ้ inferior ao valor total
	endif

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณExecuta a funcao que concretiza a baixaณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	if lContinue
		//Desativa a tela principal
		oTela:lActive := .F.
		oTela:Refresh()
		//concretiza a baixa
		BeginTran()
		Fn220DsbKy()
		Processa({|| cOk := FN220BTit(), STR0073 })
		Fn220EnbKy()
		EndTran()
		//Ativa a tela principal
		oTela:lActive := .T.
		oTela:Refresh()
	endif
	
else
	Aviso(STR0074,STR0075 + STR0076,{STR0048}) //Impossํvel realizar a baixa dos titulos selecionados, pois ... 
endif

Return()

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFN220BTit บAutor  ณCesar A. Bianchi    บ Data ณ  12/09/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza a baixa dos titulos presentes dentro da getDados    บฑฑ
ฑฑบ          ณ"Titulos a Baixar"                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220BTit()
Local lAutOk  := .F.
Local cMotBxa := ""
Local cVlrAut := ""
Local cBaixou := "" 
Local cMens   := ""
Local nValor  := 0
Local nMulta  := 0
Local nDesc   := 0
Local nJuros  := 0
Local nI 	  := 0
Local aValTit := {}
Local aBaixa  := {}
Local cQuery  := ""
Local cBanco  := ""
Local cAgenc  := ""
Local cConta  := ""
Local aNewTit := {}
Local nAmbClassis := 0
Local nAmbTop := 0
Local cNum	  := 0
Local cPref := ""
Local cTipo := ""
Local cNatureza := ""
Local cAux	:= ""
Local aDet	:= {}
Local cPrTpNat := ""
Local aTitBxa := {}
Local nSldRes := nVlrRec - nVlrTrc 		//Variavel de Controle para multiplas baixas sendo a ultima parcial
Local nSldTit := 0
Local lExit	  := .F.
Local nMVFINQTDD := GetNewPar("MV_FINQTDD",0)   	//Quantidade de dias para desconto condicional - GE
Local nMVFINPRDS := GetNewPar("MV_FINPRDS",0)	 	//Percentual de desconto condicional - GE
Local nX, nY
Local aAuxMix 		:= {}
Local aAuxChq 		:= {}
Local aTitCartao	:= {}


Private nTrans  := 0	

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a regua de processamentoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ProcRegua(Len(oGetD:aCols))

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDefine o motivo de Baixa                                ณ
//ณNOR = Forma de pagamento Dinheiro                       ณ
//ณDAC = Forma de pagamento Cheque ou Cartao (Deb ou Cred) ณ
//ณ(eh baixado por dacao pois novos titulos sao criados    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if '2' $ cForma .or. '3' $ cForma .or. '4' $ cForma
	cMotBxa := 'DAC'
else
    cMotBxa := 'NOR'
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObtem qual e o BANCO, AGENCIA e CONTA deste operadorณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := " SELECT SA6.A6_COD BANCO, SA6.A6_AGENCIA AGENCIA, SA6.A6_NUMCON CONTA FROM "
cQuery += retsqlname('SA6') + " SA6, " + retsqlname('SX5') + " SX5, " + retsqlname('FID') + " FID "
cQuery += " WHERE SA6.A6_FILIAL = '" + xFilial('SA6') + "'"
cQuery += " 	AND SX5.X5_FILIAL = '" + xFilial('SX5') + "'"
cQuery += " 	AND FID.FID_FILIAL = '" + xFilial('FID') + "'"
cQuery += " 	AND FID.FID_USER = '" + __cUserID + "'"
cQuery += " 	AND SA6.A6_COD = FID.FID_NCAIXA "
cQuery += " 	AND SX5.X5_CHAVE = SA6.A6_COD "
cQuery += " 	AND SX5.X5_TABELA = '23' "
cQuery += " 	AND SA6.D_E_L_E_T_ = ' ' "
cQuery += "		AND SX5.D_E_L_E_T_ = ' ' "
cQuery += "		AND FID.D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery(cQuery)
iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .T.)
 
cBanco  := QRY->BANCO
cAgenc  := QRY->AGENCIA
cConta  := QRY->CONTA
QRY->(dbCloseArea())

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRegistra a operacao na tabela FICณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nTrans := Fn220RegOp()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ-- Ordena o array de titulos a baixar, por data de vencto  --         ณ
//ณeste controle ้ feito para que seja possivel a baixa de varios titulosณ
//ณquando valor total seja superior ao valor recebido                    ณ
//ณ(ultimo titulo eh baixado parcialmente)                               ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aTitBxa := aClone(oGetD:aCols)
aTitBxa := aSort(aTitBxa,,,{|x,y|y[6] > x[6]})

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBaixa todos os titulos presentes na getDados "Titulos a Baixar"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea('SE1')
SE1->(dbSetOrder(1))
For nI := 1 to len(aTitBxa)
	if !aTitBxa[nI,len(aTitBxa[nI])] //::Linha nao deletada
	    	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณGrava a E1_LTCXA, E1_MULTA e E1_DESCONT ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		dbSelectArea('SE1')
		SE1->(dbSetOrder(1))
		If SE1->(dbSeek(xFilial('SE1')+ aTitBxa[nI,nPosPre] + aTitBxa[nI,nPosNum] + aTitBxa[nI,nPosPar] + aTitBxa[nI,nPosTip] ))
		     RecLock('SE1',.F.)
		     SE1->E1_MULTA   := aTitBxa[nI,nPosMul]
		     SE1->E1_DESCONT := aTitBxa[nI,nPosDes]
		     SE1->E1_JUROS   := aTitBxa[nI,nPosJur]
			 SE1->E1_LTCXA   := cLoteCx
			 SE1->E1_NOPER	 := nTrans
		     //Se estiver utilizando o desconto condicional - GE e Integra็ใo Classis Net
		     if nMVFINQTDD > 0 .and. nMVFINPRDS > 0 .and. GetNewPar('MV_RMCLASS',.F.)
		      	SE1->E1_DESCFIN := Round(SE1->E1_VALOR *  nMVFINPRDS / 100,2)
		      	SE1->E1_LIDESCF := DataValida(SE1->E1_VENCTO - nMVFINQTDD)
		     endif	     		     
		     SE1->(msUnlock())
		endif	             
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณColeta os valores do titulo na linha correnteณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู		
		nValor := aTitBxa[nI,nPosSld]
		nMulta := aTitBxa[nI,nPosMul]
		nDesc  := aTitBxa[nI,nPosDes]
		nJuros := aTitBxa[nI,nPosJur]
		cMens := SE1->E1_PREFIXO+'-'+SE1->E1_NUM+'-'+SE1->E1_PARCELA+"-"+SE1->E1_TIPO
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณIncrementa a regua de processamentoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		IncProc(STR0077+cMens)
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณBaixa o titulo atraves da funcao padrao FaBaixaCrณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู		
		aValTit := {0,0,0}	
		if cMotBxa == 'DAC'
			if nSldRes < nVlrTot
			    //Baixa Parcial por Dacao			
				if nSldRes > nValor - nDesc + nMulta + nJuros
					//Utiliza o valor normal do titulo na baixa
					nSldTit := nValor - nDesc + nMulta + nJuros
					//Subtrai este valor do saldo interno
					nSldRes -= nSldTit
				else
					//Usa o saldo residual para a baixa parcial
					nSldTit := nSldRes
					lExit := .T.
				endif
			Else
				nSldTit := nValor - nDesc + nMulta + nJuros
			EndIf
			//Baixa por Dacao (cartao credito, debito ou cheque)		
			aBaixa  := {cMotBxa, cBanco, cAgenc, cConta, dDataBase, dDataBase,STR0078 + SE1->E1_HIST,nDesc,nMulta,nJuros,0,nSldTit}
		else
			if nSldRes < nVlrTot
			    //Baixa Parcial
				if nSldRes > nValor - nDesc + nMulta + nJuros
					//Utiliza o valor normal do titulo na baixa
					nSldTit := nValor - nDesc + nMulta + nJuros
					//Subtrai este valor do saldo interno
					nSldRes -= nSldTit
				else
					//Usa o saldo residual para a baixa parcial
					nSldTit := nSldRes
					lExit := .T.
				endif

				aBaixa  := {cMotBxa, cBanco, cAgenc, cConta, dDataBase, dDataBase, STR0078 +SE1->E1_HIST,nDesc,nMulta,nJuros,0,nSldTit}		    
			else
				//Baixa Normal
				nSldTit := nValor - nDesc + nMulta + nJuros
				aBaixa  := {cMotBxa, cBanco, cAgenc, cConta, dDataBase, dDataBase, STR0078 +SE1->E1_HIST,nDesc,nMulta,nJuros,0,nSldTit}
			endif
		endif		
		cBaixou := FaBaixaCR(aValTit,aBaixa,.F.,.F.,.F.)

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณIntegracao Protheus X CLASSIS.NET (RM)                                       ณ
		//ณAtencao ao realizar alteracoes nesta secao.                                  ณ
		//ณAplicavel somente aos casos aonde houver a integracao Protheus x Classis .NETณ
		//ณMaiores informacoes consultar GDP TOTVS EDUCACIONAL - SIGA3286               ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู		
		if GetNewPar("MV_RMCLASS", .F.) .and. !Empty(cBaixou)
			ClsProcBx(SE1->(Recno()),'1','FIN220')			
		endif

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณElimina as ocorrencias se o titulo for de Chequeณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		if GetNewPar("MV_RMCLASS", .F.) .and. !Empty(cBaixou) .and. ClsIsCheq(SE1->(Recno()))
			//Titulo de cheque nativo do FINA220 (Caixa-Tesouraria)
			//Elimina as ocorrencias de devolu็ใo (se houver)
			ClsEliOco(SE1->(Recno()))
		Endif
				                    
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณQuestiona ao usuario se deseja autenticar o titulo baixadoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		if GetNewPar('MV_FINAUT',.T.) .and. Aviso(STR0079,STR0080 +cMens+ STR0081,{STR0082,STR0083}) == 1  //Deseja realizar a autentica็ใo do titulo: 	
			
   		    //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณExecuta a funcao padrao do SIGALOJA para autenticacao de documentosณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		    cVlrAut := alltrim(Transform(SE1->E1_VALOR+SE1->E1_MULTA-SE1->E1_DESCONT,"@E 999,999.99"))
			lAutOk 	:= .F.
			While !lAutOk
				nRetAut := 	IFAutentic( nHdlECF, '2', cVlrAut, cLoteCx)
								
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณControle de erros na autenticacaoณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
				if nRetAut != 0
				 	if Aviso(STR0084,STR0085,{STR0082,STR0083}) == 2
				 	    msgInfo(STR0086) //A autenticacao deste titulo foi cancelada.
				 	    exit
				 	endif
				else
					lAutOk := .T.
				endif
			enddo	
		endif       
        
		if lAutOk .and. Aviso(STR0087,STR0088,{STR0082,STR0083}) == 1 //'Deseja realizar a autentica็ใo da via do cliente'
   		    //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณExecuta a funcao padrao do SIGALOJA para autenticacao de documentosณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			lAutOk 	:= .F.
			While !lAutOk
				nRetAut := 	IFAutentic( nHdlECF, '2', cVlrAut, cLoteCx)
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณControle de erros na autenticacaoณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
				if nRetAut != 0
				 	if Aviso(STR0084,STR0085,{STR0082,STR0083}) == 2
				 	    msgInfo(STR0086) //A autenticacao deste titulo foi cancelada.
				 	    exit
				 	endif
				else
					lAutOk := .T.
				endif
			enddo	
		endif    
	endif
		
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSe nao tem mais saldo para baixar, sai do lacoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if lExit
		exit	
	endif
Next nI
               
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExibe mensagem de alerta ao usuario, informando resultadoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if !Empty(cBaixou)
	CursorWait()
	if '3' $ cForma .or. '4' $ cForma 
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณColeta o Prefixo, Tipo e Natureza dos titulos a gerarณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cPrTpNat := getNewPar("MV_ADMPRE",'CAR|BOL|MENSALIDAD')
		For nI := 1 to len(cPrTpNat)
			if substr(cPrTpNat,nI,1) != "|" .and. nI < len(cPrTpNat)
				cAux += substr(cPrTpNat,nI,1)	
			elseif nI == len(cPrTpNat)
				cAux += substr(cPrTpNat,nI,1)
				aAdd(aDet,cAux)
				cAux := ""		
			else
				aAdd(aDet,cAux)
				cAux := ""
			endif
		Next nI	
		cPref := aDet[1]
		cTipo := aDet[2] 
		cNatureza := aDet[3] 

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณSe foi baixa via CC ou CD, cria os titulos da Administradora de Cartoesณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		For nI := 1 to len(aLinhasCC)
			aNewTit := {}
			aAdd(aNewTit,{"E1_FILIAL"	,xFilial('SE1')						})
			aAdd(aNewTit,{"E1_PREFIXO"	,aLinhasCC[nI,1]					})
			aAdd(aNewTit,{"E1_NUM"		,aLinhasCC[nI,2]					})
			aAdd(aNewTit,{"E1_PARCELA"	,aLinhasCC[nI,3]					})
			aAdd(aNewTit,{"E1_TIPO"		,cTipo								})
			aAdd(aNewTit,{"E1_NATUREZ"	,cNatureza							})
			aAdd(aNewTit,{"E1_VENCTO"	,aLinhasCC[nI,4]					})
			aAdd(aNewTit,{"E1_VALOR"	,aLinhasCC[nI,5]					})			
			aAdd(aNewTit,{"E1_SALDO"	,aLinhasCC[nI,5]					})			
			aAdd(aNewTit,{"E1_CLIENTE"	,Posicione('SAE',1,xFilial('SAE')+cCodAdm,'AE_CODCLI')})
			aAdd(aNewTit,{"E1_LOJA"		,"01"								})			//Na integracao Protheus x Classis A1_LOJA sempre eh 01
			aAdd(aNewTit,{"E1_NOMCLI"	,cDescAdm				  			})
			aAdd(aNewTit,{"E1_VENCREA"	,DataValida(SE1->E1_VENCTO,.T.)	})
			aAdd(aNewTit,{"E1_SITUACA"	,"0"								})
			aAdd(aNewTit,{"E1_EMISSAO"	,dDataBase							})
			aAdd(aNewTit,{"E1_STATUS"	,"A"								})
			aAdd(aNewTit,{"E1_ORIGEM"	,"FIN220"							})		
			aAdd(aNewTit,{"E1_EMISS1"	,dDataBase							})
			aAdd(aNewTit,{"E1_VENCORI"  ,aLinhasCC[nI,4]					})
			
			Fn220NewTi(aNewTit)  
			         
			aAdd( aTitCartao, aNewTit)
		Next nI	

	EndIf
	
	If '2' $ cForma .or. ('6' $ cForma .and. nMixChq > 0)		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณColeta o Prefixo, Tipo e Natureza dos titulos a gerarณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cPrTpNat := getNewPar("MV_CHEPRE",'CH |CH |MENSALIDAD')
		For nI := 1 to len(cPrTpNat)
			if substr(cPrTpNat,nI,1) != "|" .and. nI < len(cPrTpNat)
				cAux += substr(cPrTpNat,nI,1)	
			elseif nI == len(cPrTpNat)
				cAux += substr(cPrTpNat,nI,1)
				aAdd(aDet,cAux)
				cAux := ""		
			else
				aAdd(aDet,cAux)
				cAux := ""
			endif
		Next nI	
		cPref := aDet[1]
		cTipo := aDet[2] 
		cNatureza := aDet[3] 
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณSe foi baixa via Cheque, cria os titulos ref ao cheque "pre datado"ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		For nI := 1 to len(aColsSEF)
			If !aColsSEF[nI,len(aColsSEF[nI])]  //Linha Deletada
				//Busca o proximo numero de titulo
				if GetNewPar("MV_RMCLASS",.F.)
					if _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)	
						//Alterna o TOP para o ambiente do CLASSIS.NET (RM)
						TCSetConn( nAmbCLASSIS )
						//Busca o proximo IdLan
						cNum := alltrim(str(ClsNxtIdLa(nAmbTop,nAmbClassis)))
						//Ajuste Zeros a Esquerda
						cNum := Replicate("0",TamSx3("E1_NUM")[1] - len(cNum)) + cNum
						//Alterna o TOP para o ambiente do Protheus
						TCSetConn(nAmbTOP)
						//Finaliza a conexao com o ambiente Corpore
						TcUnLink(nAmbClassis)
					endif
	            else
	            	cNum := GetSxeNum('SE1','E1_NUM')
	            	ConfirmSx8()
	            endif
				
				//Alimenta as variaveis do novo titulo e em seguida gera-o
				aNewTit := {}
				aAdd(aNewTit,{"E1_FILIAL"	,xFilial('SE1')								})
				aAdd(aNewTit,{"E1_PREFIXO"	,cPref										})
				aAdd(aNewTit,{"E1_NUM"		,cNum										})
				aAdd(aNewTit,{"E1_PARCELA"	,"01"										})
				aAdd(aNewTit,{"E1_TIPO"		,cTipo										})
				aAdd(aNewTit,{"E1_NATUREZ"	,cNatureza									})
				aAdd(aNewTit,{"E1_VENCTO"	,aColsSEF[nI,9]								})
				aAdd(aNewTit,{"E1_VALOR"	,aColsSEF[nI,5]								})			
				aAdd(aNewTit,{"E1_SALDO"	,aColsSEF[nI,5]								})			
				aAdd(aNewTit,{"E1_CLIENTE"	,cCodCli									})
				aAdd(aNewTit,{"E1_LOJA"		,"01"										})		//Na integracao Protheus x Classis A1_LOJA sempre eh 01
				aAdd(aNewTit,{"E1_NOMCLI"	,cNomCli									})			
				aAdd(aNewTit,{"E1_VENCREA"	,DataValida(SE1->E1_VENCTO,.T.)			})
				aAdd(aNewTit,{"E1_SITUACA"	,"0"										})
				aAdd(aNewTit,{"E1_EMISSAO"	,dDataBase									})
				aAdd(aNewTit,{"E1_STATUS"	,"A"										})
				aAdd(aNewTit,{"E1_ORIGEM"	,"FIN220"									})
				aAdd(aNewTit,{"E1_ORIGEM"	,"FIN220"									})		
				aAdd(aNewTit,{"E1_EMISS1"	,dDataBase									})
				aAdd(aNewTit,{"E1_VENCORI" 	,aColsSEF[nI,9]		  						})
				aAdd(aNewTit,{"E1_EMITCHQ" 	,Substr(aColsSEF[nI,7],1,TamSx3("E1_EMITCHQ")[1])})
				Fn220NewTi(aNewTit)
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณExecuta o PE apos criar o tit de cheque.ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				if ExistBlock("Fn220NChq")
					Fn220DsbKy()				
					ExecBlock("Fn220NChq", .F., .F.,{__cUserID,cLoteCx,cCodCli,oGetD:aCols,nVlrTot,nVlrTrc,cTrans,cCodAdm,nTrans})
					Fn220EnbKy()
				Endif
				 
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณGrava o cheque do titulo criado na SEFณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
				aAuxChq := {}
				aAdd(aAuxChq,aColsSEF[nI])
				GravaChqCR("","FINA220",@aAuxChq,,.T.)				
			EndIf
		Next nI
	Endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSe forma de pagamento for Mix, gera os titulos de Cartao (se existir)ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if '6' $ cForma
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ                                  
		//ณColeta o Prefixo, Tipo e Natureza dos titulos a gerarณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cPrTpNat := getNewPar("MV_ADMPRE",'CAR|BOL|MENSALIDAD')
		For nI := 1 to len(cPrTpNat)
			if substr(cPrTpNat,nI,1) != "|" .and. nI < len(cPrTpNat)
				cAux += substr(cPrTpNat,nI,1)	
			elseif nI == len(cPrTpNat)
				cAux += substr(cPrTpNat,nI,1)
				aAdd(aDet,cAux)
				cAux := ""		
			else
				aAdd(aDet,cAux)
				cAux := ""
			endif
		Next nI	
		cPref := aDet[1]
		cTipo := aDet[2] 
		cNatureza := aDet[3] 
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณProcessa linha a linha da grid de Mix pagamentoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		For nI := 1 to len(aLin)
			//Gera o total de titulos que a condicao de pagamento mande.
			If '3' $ aLin[nI,1] .or. '4' $ aLin[nI,1] 
				aAuxMix := Fn220MxCrt(aLin[nI,2])
				For nX := 1 to len(aAuxMix)
					aNewTit := {}
					aAdd(aNewTit,{"E1_FILIAL"	,xFilial('SE1')						})
					aAdd(aNewTit,{"E1_PREFIXO"	,aAuxMix[nX,1]				   		})
					aAdd(aNewTit,{"E1_NUM"		,aAuxMix[nX,2]				  		})
					aAdd(aNewTit,{"E1_PARCELA"	,aAuxMix[nX,3]						})
					aAdd(aNewTit,{"E1_TIPO"		,cTipo								})
					aAdd(aNewTit,{"E1_NATUREZ"	,cNatureza							})
					aAdd(aNewTit,{"E1_VENCTO"	,aAuxMix[nX,4]				 		})
					aAdd(aNewTit,{"E1_VALOR"	,aAuxMix[nX,5]						})			
					aAdd(aNewTit,{"E1_SALDO"	,aAuxMix[nX,5]				 		})			
					aAdd(aNewTit,{"E1_CLIENTE"	,Posicione('SAE',1,xFilial('SAE')+aLin[nI,4],'AE_CODCLI')})
					aAdd(aNewTit,{"E1_LOJA"		,"01"								})			//Na integracao Protheus x Classis A1_LOJA sempre eh 01
					aAdd(aNewTit,{"E1_NOMCLI"	,Posicione('SAE',1,xFilial('SAE')+aLin[nI,4],'AE_DESC')})
					aAdd(aNewTit,{"E1_VENCREA"	,DataValida(aAuxMix[nX,4],.T.)		})
					aAdd(aNewTit,{"E1_SITUACA"	,"0"								})
					aAdd(aNewTit,{"E1_EMISSAO"	,dDataBase							})
					aAdd(aNewTit,{"E1_STATUS"	,"A"								})
					aAdd(aNewTit,{"E1_ORIGEM"	,"FIN220"							})		
					aAdd(aNewTit,{"E1_EMISS1"	,dDataBase							})
					aAdd(aNewTit,{"E1_VENCORI"  ,aAuxMix[nX,4]						})
		   			
		   			Fn220NewTi(aNewTit)	   
		   			     
		   			aAdd( aTitCartao, aNewTit)
				Next nX
			EndIf
		Next nI
	Endif
                                                                
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณExecuta o PE apos a baixa dos titulos.ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if ExistBlock("Fn220Bxa")
		Fn220DsbKy()		
		ExecBlock("Fn220Bxa", .F., .F.,{__cUserID,cLoteCx,cCodCli,oGetD:aCols,nVlrTot,nVlrTrc,cTrans,cCodAdm,aLin,aColsSEF,nVlrRec,nTrans,cCondicao,cForma, aTitCartao})
		Fn220EnbKy()
	Endif
	aColsSEF := {}
	
	CursorArrow()
	msgInfo(STR0089) //Titulo(s) baixado(s) com sucesso.
		
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณLimpa a tela para proxima operacaoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Fn220Clean()
else
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณExclui o registro da FICณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	cQuery := "DELETE FROM " + retsqlname('FIC') + " FIC "
	cQuery += " WHERE FIC.FIC_FILIAL = '" + xFilial('FIC') + "'"
	cQuery += " 	AND FIC.FIC_LOTE = '" + cLoteCx + "'" 
	cQuery += " 	AND FIC.FIC_TRANS = " + alltrim(str(nTrans))
	cQuery += " 	AND FIC.D_E_L_E_T_ = ' ' " 
	TCSqlExec(cQuery)		
	MsgAlert(STR0090) //"Nenhum titulo foi marcado para baixa."	
endif

Return cBaixou

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFN220RegOpบAutor  ณCesar A. Bianchi    บ Data ณ  09/12/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRegistra as operacoes de caixa na tabela FIC                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220RegOp()
Local nProxOp := 0
Local cQuery  := ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณColeta o codigo da Transacaoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if '3' $ cForma .or. '4' $ cForma
	Fn220CodTr()
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณIdentifica qual a proxima operacao da FICณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "SELECT MAX(FIC.FIC_TRANS) TRANS FROM " + retsqlname('FIC') + " FIC "
cQuery += " WHERE FIC.FIC_FILIAL = '" + xFilial('FIC') + "'"
cQuery += " 	AND FIC.FIC_LOTE = '" + cLoteCx + "'" 
cQuery += " 	AND FIC.D_E_L_E_T_ = ' ' " 
cQuery := ChangeQuery(cQuery)
iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .T.)
nProxOp := iif(QRY->TRANS > 0,QRY->TRANS+1,1)
iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณGrava a transacao na FICณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea('FIC')
RecLock('FIC',.T.)
FIC->FIC_FILIAL  := xFilial('FIC')
FIC->FIC_LOTE 	 := cLoteCx
FIC->FIC_TRANS   := nProxOp
FIC->FIC_VLRREC  := IIF(nVlrRec>nVlrTot,nVlrTot,nVlrRec)
FIC->FIC_TPPAG   := substr(alltrim(cForma),1,1)
FIC->FIC_DTREC   := iif(Valtype(FIC->FIC_DTREC) == 'D',dDataBase,dtos(dDataBase))
FIC->FIC_HRREC	 := Time()
FIC->FIC_ATIVO	 := '1'
FIC->FIC_CARTR	 := alltrim(cTrans)
FIC->FIC_CAROPE	 := alltrim(cCodAdm)
//Se forma de pagamento for Mix, grava os valores de cada forma na FIC
If alltrim(FIC->FIC_TPPAG) == '6'
	FIC->FIC_MIXDIN := nMixDin
	FIC->FIC_MIXCHQ := nMixChq
	FIC->FIC_MIXDEB := nMixDeb
	FIC->FIC_MIXCRD := nMixCrd
	FIC->FIC_MIXNCC := nMixNcc
endif
FIC->(msUnlock())

Return nProxOp

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFN220ImpChบAutor  ณCesar A. Bianchi    บ Data ณ  09/12/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExibe interface grafica para coletar os dados para impressaoบฑฑ
ฑฑบ          ณdos cheques e executa funcao GENERICA LJIMPCHEQUE (SIGALOJA)บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function FN220ImpCh()
Local oBoxPar
Local oBtnICh
Local oBtnSai
Local oSayBanco
Local oSayVlrChq
Local oSayFavor
Local oGetFavor
Local oGetBanco
Local oGetVlrChq
Local nVlrChq := nVlrTot
Local cBanco  := "000"
Local cFavor  := Space(60)
Private oDlgChq

//Desativa teclas de atalho
Fn220DsbKy()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a janela de parametros para impressao dos chequesณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oDlgChq:= MSDIALOG():Create()
oDlgChq:cName     		:= "ODlgChq"
oDlgChq:cCaption  		:= STR0091//"Impressใo de Cheques"
oDlgChq:nLeft     		:= 0
oDlgChq:nTop      		:= 0
oDlgChq:nWidth    		:= 300
oDlgChq:nHeight   		:= 160
oDlgChq:lShowHint 		:= .F.
oDlgChq:lCentered 		:= .T. 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Box "Parametros de Impressใo"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBoxPar:= TGROUP():Create(oDlgChq)
oBoxPar:cName 	   		:= "oBoxPar"
oBoxPar:cCaption  		:= STR0092 //"Parametros de impressใo"
oBoxPar:nLeft 	   		:= 7
oBoxPar:nTop  	   		:= 7
oBoxPar:nWidth 	   		:= 280
oBoxPar:nHeight 		:= 100
oBoxPar:lShowHint   	:= .F.
oBoxPar:lReadOnly    	:= .F.
oBoxPar:Align        	:= 0
oBoxPar:lVisibleControl := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o botao Imprimirณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBtnICh:= TButton():Create(oDlgChq)
oBtnICh:cName 		:= "oBtnICh"
oBtnICh:cCaption 	:= STR0093//"Imprimir"
oBtnICh:nLeft 		:= 150
oBtnICh:nTop  		:= 110
oBtnICh:nWidth    	:= 70
oBtnICh:nHeight 	:= 20
oBtnICh:lShowHint 	:= .F.
oBtnICh:lReadOnly 	:= .F.
oBtnICh:Align 		:= 0
oBtnICh:bAction		:= {|| Fn220ValCh(cBanco,nVlrChq,cFavor) }

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o botao Sair    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBtnSai:= TButton():Create(oDlgChq)
oBtnSai:cName 		:= "oBtnSai"
oBtnSai:cCaption 	:= STR0032 //"Sair"
oBtnSai:nLeft 		:= 230
oBtnSai:nTop  		:= 110
oBtnSai:nWidth    	:= 60
oBtnSai:nHeight 	:= 20
oBtnSai:lShowHint 	:= .F.
oBtnSai:lReadOnly 	:= .F.
oBtnSai:Align 		:= 0
oBtnSai:bAction 	:= {|| oDlgChq:end() }

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a legenda "Banco"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayBanco:= TSAY():Create(oDlgChq)
oSayBanco:cName				:= "oSayBanco"
oSayBanco:cCaption 			:= STR0094 //"Nบ Banco:"
oSayBanco:nLeft 			:= 20
oSayBanco:nTop 				:= 25
oSayBanco:nWidth 	   		:= 80
oSayBanco:nHeight 			:= 15
oSayBanco:lShowHint 		:= .F.
oSayBanco:lReadOnly 		:= .F.
oSayBanco:Align 			:= 0
oSayBanco:lVisibleControl	:= .T.
oSayBanco:lWordWrap 	  	:= .F.
oSayBanco:lTransparent 		:= .F.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a legenda valor do Chequeณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayVlrChq:= TSAY():Create(oDlgChq)
oSayVlrChq:cName			:= "oSayVlrChq"
oSayVlrChq:cCaption 		:= STR0095 //Valor R$:"
oSayVlrChq:nLeft 			:= 20
oSayVlrChq:nTop 			:= 50
oSayVlrChq:nWidth 	   		:= 80
oSayVlrChq:nHeight 			:= 15
oSayVlrChq:lShowHint 		:= .F.
oSayVlrChq:lReadOnly 		:= .F.
oSayVlrChq:Align 			:= 0
oSayVlrChq:lVisibleControl	:= .T.
oSayVlrChq:lWordWrap 	  	:= .F.
oSayVlrChq:lTransparent 	:= .F.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a legenda "Favorecido"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayFavor:= TSAY():Create(oDlgChq)
oSayFavor:cName				:= "oSayFavor"
oSayFavor:cCaption 			:= STR0096 //"Favorecido:"
oSayFavor:nLeft 			:= 20
oSayFavor:nTop 				:= 75
oSayFavor:nWidth 	   		:= 80
oSayFavor:nHeight 			:= 15
oSayFavor:lShowHint 		:= .F.
oSayFavor:lReadOnly 		:= .F.
oSayFavor:Align 			:= 0
oSayFavor:lVisibleControl	:= .T.
oSayFavor:lWordWrap 	  	:= .F.
oSayFavor:lTransparent 		:= .F.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a get "N banco"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGetBanco:= TGET():Create(oDlgChq)
oGetBanco:cName 	 		:= "oGetBanco"
oGetBanco:nLeft 	 		:= 80
oGetBanco:nTop 		 		:= 23
oGetBanco:nWidth 	 		:= 50
oGetBanco:nHeight 	 		:= 22
oGetBanco:lShowHint 		:= .F.
oGetBanco:lReadOnly 		:= .F.
oGetBanco:Align 	 		:= 0
oGetBanco:lVisibleControl 	:= .T.
oGetBanco:lPassword 		:= .F.
oGetBanco:lHasButton		:= .F. 
oGetBanco:cVariable 		:= "cBanco"
oGetBanco:bSetGet 	 		:= {|u| If(PCount()>0,cBanco:=u,cBanco)}
oGetBanco:Picture   		:= PesqPict("SE1","E1_PORTADO")
oGetBanco:bWhen     		:= {|| .T.}
oGetBanco:bChange			:= {|| .T.}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a get "Valor Cheque"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGetVlrChq:= TGET():Create(oDlgChq)
oGetVlrChq:cName 	 		:= "oGetVlrChq"
oGetVlrChq:nLeft 	 		:= 80
oGetVlrChq:nTop 		 	:= 48
oGetVlrChq:nWidth 	 		:= 80
oGetVlrChq:nHeight 	 		:= 22
oGetVlrChq:lShowHint 		:= .F.
oGetVlrChq:lReadOnly 		:= .F.
oGetVlrChq:Align 	 		:= 0
oGetVlrChq:lVisibleControl 	:= .T.
oGetVlrChq:lPassword 		:= .F.
oGetVlrChq:lHasButton		:= .F. 
oGetVlrChq:cVariable 		:= "nVlrChq"
oGetVlrChq:bSetGet 	 		:= {|u| If(PCount()>0,nVlrChq:=u,nVlrChq)}
oGetVlrChq:Picture   		:= "@E 999,999.99"
oGetVlrChq:bWhen     		:= {|| .T.}
oGetVlrChq:bChange			:= {|| .T.}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a get "Favorecido"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGetFavor:= TGET():Create(oDlgChq)
oGetFavor:cName 	 		:= "oGetFavor"
oGetFavor:nLeft 	 		:= 80
oGetFavor:nTop 		 		:= 73
oGetFavor:nWidth 	 		:= 160 
oGetFavor:nHeight 	 		:= 22
oGetFavor:lShowHint 		:= .F.
oGetFavor:lReadOnly 		:= .F.
oGetFavor:Align 	 		:= 0
oGetFavor:lVisibleControl 	:= .T.
oGetFavor:lPassword 		:= .F.
oGetFavor:lHasButton		:= .F. 
oGetFavor:cVariable 		:= "cFavor"
oGetFavor:bSetGet 	 		:= {|u| If(PCount()>0,cFavor:=u,cFavor)}
oGetFavor:Picture   		:= "@!"
oGetFavor:bWhen     		:= {|| .T.}
oGetFavor:bChange			:= {|| .T.}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExibe a telaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤู
oDlgChq:Activate()

//Reativa teclas de atalho
Fn220EnbKy()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFN220ValChบAutor  ณCesar A. Bianchi    บ Data ณ  09/12/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida os parametros utilizados para impressao do cheque.   บฑฑ
ฑฑบ          ณFecha a tela de parametros e chama a funcao LjImpCheque     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220ValCh(cBanco,nValor,cFavor)
Local cCidade := ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObtem a cidade padrao para impressao no cheque.          ณ
//ณOBS: ESTA VARIAVEL EH OBRIGATORIA NA FUNCAO DO SIGALOJA. ณ
//ณNAO UTILIZAR A CIDADE DO SIGAMAT POIS NA SQA-N4 O SIGAMATณ
//ณDISPONIVEL NAO POSSUI CIDADE CADASTRADA - SIGA3286       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cCidade := alltrim(getNewPar('MV_FINCHQC','SรO PAULO'))

if !Empty(cBanco) .and. !Empty(cFavor) .and. alltrim(cBanco) != "000" .and. nValor > 0
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณFecha a tela de parametrosณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	oDlgChq:End()

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณChama a rotina de impressao do SIGALOJAณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	//LjImpCheque(cBanco,'','','',nValor,cFavor,'',dDatabase,'','',.F.,0)
	CHImprime( nHdlCH, cBanco, StrZero(nValor,12,2), cFavor, cCidade, DTOS(dDataBase), '', '' )
else
	msgInfo(STR0097) //'Parโmetros Invแlidos'
endif

Return 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGE41FIB   บAutor  ณCesar A. Bianchi    บ Data ณ  12/12/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria o primeiro registro da FIB.                            บฑฑ
ฑฑบ          ณOBS: FUNCAO DESENVOLVIDA APENAS PARA USO DO CLIENTE PILOTO. บฑฑ
ฑฑบ          ณMaiores informacoes: SIGA3286								  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function Ge41FIB()
Local nTotReg := 0
Local cQuery  := ""

cQuery := "SELECT COUNT(*) NTOTREG FROM " + retsqlname('FIB') + " FIB "
cQuery += " WHERE FIB.FIB_FILIAL = '" + xFilial('FIB') + "'"
cQuery += " 	AND FIB.FIB_USER = '" + __cUserID + "'"
cQuery += " 	AND FIB.D_E_L_E_T_ <> '*'"
cQuery := ChangeQuery(cQuery)
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQL", .F., .T.)
nTotReg := SQL->NTOTREG
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)

dbSelectArea('FIB')      
if nTotReg <= 0
	RecLock('FIB',.T.)
	FIB->FIB_FILIAL := xFilial('FIB')
	FIB->FIB_LOTE   := "0000000001"
	FIB->FIB_USER 	:= __cUserID
	FIB->FIB_DTABR  := iif(Valtype(FIB->FIB_DTABR),dDataBase,dtos(dDataBase))
	FIB->FIB_HRABR  := Time()
	FIB->FIB_VLRABR := 0
	FIB->(msUnlock())
endif

Return               

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFN220Upd  บAutor  ณCesar A. Bianchi    บ Data ณ  16/12/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se o ambiente possui a update necessaria para criarบฑฑ
ฑฑบ          ณas tabelas FIB e FIC necessarias.                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function Fn220Upd()
Local lRet := TCCanOpen(RetSqlName("FIB"))

if !lRet
	Aviso(STR0098,STR0099,{STR0005})  //"Este ambiente nao possui a UPDGE41 aplicada. Entre em contato com o suporte TOTVS para maiores informa็๕es"
endif

Return lRet                                   

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFN220Cli  บAutor  ณCesar A. Bianchi    บ Data ณ  16/12/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza o carregamento do Codigo do cliente e nome do clientบฑฑ
ฑฑบ          ณquando a consulta for realizada por titulo e nao por cod cliบฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220Cli()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se todos os parametros para a chave estao prontosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if !Empty(cTitPre) .and. !Empty(cTitNum) .and. !Empty(cTitPar) .and. !Empty(cTitTip)
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAlimenta o cCodCli e cNomCliณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cCodCli := Posicione('SE1',1,xFilial('SE1')+cTitPre+cTitNum+cTitPar+cTitTip,'E1_CLIENTE')
	cNomCli := Posicione('SE1',1,xFilial('SE1')+cTitPre+cTitNum+cTitPar+cTitTip,'E1_NOMCLI')

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAtualiza os objetos get Cod Cli e Nome Cliณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oGetCodCli:Refresh()
	oGetNomCli:Refresh()
endif

Return  

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFN220LeChqบAutor  ณCesar A. Bianchi    บ Data ณ  17/12/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao que realiza a leitura do cheques atraves do leitor deบฑฑ
ฑฑบ          ณCMC7. Utiliza as funcoes padrao do SIGALOJA                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220LeChq()

//Desativa teclas de atalho
Fn220DsbKy()

aCheq := {}
While len(aCheq) <= 0
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณDispara o comando para ler o Cheque no leitor CMC7ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aCheq := LjLeCMC7(1)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAlerta o usuario sobre o erro na leitura do chequeณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    if len(aCheq) <= 0
    	If Aviso(STR0100,STR0101,{STR0082,STR0083}) == 1 //Nใo foi possivel realizar a leitura do cheque atrav้s do equipamento CMC7. Deseja tentar novamente ?
			Loop     	
     	else
     		exit
     	endif	
    else
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณInsere as informacoes lidas para o cadastro de chequesณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		FN220CadCh(aCheq)	
		exit
    endif
EndDo

//Reativa teclas de atalho
Fn220EnbKy()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFN220CadChบAutor  ณCesar A. Bianchi    บ Data ณ  07/01/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณInsere as informacoes lidas pelo cheque no cadastro cheques บฑฑ
ฑฑบ          ณ(CadCheqCR)                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObs.      ณLayout do array de entrada, conforme funcao LjLeCMC7		  บฑฑ
ฑฑบ          ณ aCheq[1] - Cod Banco                                       บฑฑ
ฑฑบ          ณ aCheq[2] - Num Cheque                                      บฑฑ
ฑฑบ          ณ aCheq[3] - Cod Agencia                                     บฑฑ
ฑฑบ          ณ aCheq[4] - Cod Conta                                       บฑฑ
ฑฑบ          ณ aCheq[5] - Compensacao                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function FN220CadCh(aCheq)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณChama a rotina de cadastro de chequesณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if len(aCheq) > 0
	aAdd(aColsSEF,{aCheq[1],aCheq[3],aCheq[4],0,0,"",dDataBase,dDataBase,"","","","","",.F.})
	CadCheqCR(aCheq[1],aCheq[3],aCheq[4],0,dDataBase,1,@aColsSEF,.T.)
else
	
endif
		
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFN220Prof บAutor  ณCesar A. Bianchi    บ Data ณ  17/12/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna os campos editaveis da getDados "Titulos a Baixar" บฑฑ
ฑฑบ          ณConforme as permissoes do operador na FID                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function Fn220Prof(cUsuario)
Local cQuery := ""
Local aRet   := {}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณColeta as permissoes do usuario na FIDณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "SELECT FID.FID_DESC DESCONTO, FID.FID_MULTA MULTA, FID.FID_JUROS JUROS FROM " + retsqlname('FID') + " FID "
cQuery += " WHERE FID.FID_FILIAL = '" + xFilial('FID') + "'"
cQuery += " 	AND FID.FID_USER = '" +  cUsuario + "'"
cQuery += " 	AND FID.FID_BLOQ = '2' " 					//Somente nao bloqueados
cQuery += " 	AND FID.D_E_L_E_T_ = ' '"
cQuery := ChangeQuery(cQuery)
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQL", .F., .T.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se pode alterar o DESCONTO dos titulosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if SQL->DESCONTO == '1'
	aAdd(aRet,"E1_DESCONT")
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se pode alterar a MULTA dos titulosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if SQL->MULTA == '1'
	aAdd(aRet,"E1_MULTA")
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se pode alterar o JUROS dos titulosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if SQL->JUROS == '1'
	aAdd(aRet,"E1_JUROS")
endif

iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
Return aRet  

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFN220LeOptบAutor  ณCesar A. Bianchi    บ Data ณ  09/01/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza a leitura do codigo de barras de um boleto atraves  บฑฑ
ฑฑบ          ณde um leitor optico. Monta interface grafica com usuario.   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function FN220LeOpt()
Private oDlgOpt
Private oBoxOpt
Private oGetCodBar
Private oButOpt
Private oButCan
Private cCodBar := Space(TamSx3('E1_CODBAR')[1])

//Desativa teclas de atalho
Fn220DsbKy()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a janela de dialogoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oDlgOpt:= MSDIALOG():Create()
oDlgOpt:cName     		:= "oDlgOpt"
oDlgOpt:cCaption  		:= "Leitor ำptico"
oDlgOpt:nLeft     		:= 0
oDlgOpt:nTop      		:= 0
oDlgOpt:nWidth    		:= 300
oDlgOpt:nHeight   		:= 120
oDlgOpt:lShowHint 		:= .F.
oDlgOpt:lCentered 		:= .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Box "C๓digo de barras"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBoxOpt:= TGROUP():Create(oDlgOpt)
oBoxOpt:cName 	   		:= "oBoxOpt"
oBoxOpt:cCaption  		:= "C๓digo de Barras"
oBoxOpt:nLeft 	   		:= 7
oBoxOpt:nTop  	   		:= 7
oBoxOpt:nWidth 	   		:= 280
oBoxOpt:nHeight 		:= 60
oBoxOpt:lShowHint   	:= .F.
oBoxOpt:lReadOnly    	:= .F.
oBoxOpt:Align        	:= 0
oBoxOpt:lVisibleControl := .T.
             
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o botao Procurarณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oButOpt:= TButton():Create(oDlgOpt)
oButOpt:cName 		:= "oButOpt"
oButOpt:cCaption 	:= "Procurar" 
oButOpt:nLeft 		:= 160
oButOpt:nTop  		:= 70
oButOpt:nWidth    	:= 60
oButOpt:nHeight 	:= 20
oButOpt:lShowHint 	:= .F.
oButOpt:lReadOnly 	:= .F.
oButOpt:Align 		:= 0
oButOpt:bAction 	:= {|| Fn220CodBa(cCodBar) }
 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o botao cancelarณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oButCan:= TButton():Create(oDlgOpt)
oButCan:cName 		:= "oButCan"
oButCan:cCaption 	:= "Cancelar" 
oButCan:nLeft 		:= 227
oButCan:nTop  		:= 70
oButCan:nWidth    	:= 60
oButCan:nHeight 	:= 20
oButCan:lShowHint 	:= .F.
oButCan:lReadOnly 	:= .F.
oButCan:Align 		:= 0
oButCan:bAction 	:= {|| oDlgOpt:end() }  
             
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o get "Cod Barras"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGetCodBar:= TGET():Create(oDlgOpt)
oGetCodBar:cName 	 		:= "oGetCodBar"
oGetCodBar:nLeft 	 		:= 15
oGetCodBar:nTop 	 		:= 30
oGetCodBar:nWidth 	 		:= 260 
oGetCodBar:nHeight 	 		:= 22
oGetCodBar:lShowHint 		:= .F.
oGetCodBar:lReadOnly 		:= .F.
oGetCodBar:Align 	 		:= 0
oGetCodBar:lVisibleControl 	:= .T.
oGetCodBar:lPassword 		:= .F.
oGetCodBar:lHasButton		:= .F. 
oGetCodBar:cVariable 		:= "cCodBar"
oGetCodBar:bSetGet 	 		:= {|u| If(PCount()>0,cCodBar:=u,cCodBar)}
oGetCodBar:Picture   		:= PesqPict("SE1","E1_CODBAR")
oGetCodBar:bWhen     		:= {|| .T.}
oGetCodBar:bChange			:= {|| .T.}        
        
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExibe a interfaceณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oDlgOpt:Activate()

//Reativa teclas de atalho
Fn220EnbKy()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFN220CodBaบAutor  ณCesar A. Bianchi    บ Data ณ  09/01/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณBusca pelo codigo de barras coletado pelo leitor optico     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220CodBa(cCodBar)
Local cQuery := ""

if !Empty(cCodBar)
	cQuery := "SELECT SE1.E1_PREFIXO PREFIXO, SE1.E1_NUM NUMERO, SE1.E1_PARCELA PARCELA, SE1.E1_TIPO TIPO, 
	cQuery += " SE1.E1_CLIENTE CLIENTE, SE1.E1_BAIXA BAIXA, SA1.A1_NOME NOME FROM " 
	cQuery += retsqlname('SE1') + " SE1, " + retsqlname('SA1') + " SA1 "
	cQuery += " WHERE SE1.E1_FILIAL = '" + xFilial('SE1') + "'"
	cQuery += " 	AND SA1.A1_FILIAL = '" + xFilial('SA1') + "'"
	cQuery += " 	AND SE1.E1_CODBAR = '" + alltrim(cCodBar) + "'"
	cQuery += " 	AND SE1.E1_CLIENTE = SA1.A1_COD "
	cQuery += " 	AND SE1.D_E_L_E_T_ = ' ' "
	cQuery += " 	AND SA1.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQL", .F., .T.)
		
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSe encontrou o titulo, atualiza as variaveis prefixo, num, tipoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	if !Empty(SQL->PREFIXO) .and. Empty(SQL->BAIXA)
		CursorWait()
		cTitPre  := alltrim(SQL->PREFIXO)
		cTitNum	 := alltrim(SQL->NUMERO)
		cTitPar	 := alltrim(SQL->PARCELA)
		cTitTip  := alltrim(SQL->TIPO)
		cCodCli  := alltrim(SQL->CLIENTE)
		cNomCli  := alltrim(SQL->NOME)
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณAtualiza os objetos graficosณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		oGetCodCli:Refresh()
		oGetNomCli:Refresh()
		oGetTitPre:Refresh()
		oGetTitNum:Refresh()
		oGetTitPar:Refresh()
		oGetTitTip:Refresh()
	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณExecuta a funcao generica de buscaณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	   	oDlgOpt:End()
	   	CursorArrow()
	   	lConsKey := .T.
	   	Fn220Seek()
	
	
	elseif !Empty(SQL->PREFIXO) .and. !Empty(SQL->BAIXA)
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณTitulo ja foi baixado anteriormenteณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	   	Aviso(STR0102, STR0103 + dtoc(stod(SQL->BAIXA)),{STR0048}) //O Tํtulo consultado ja foi baixado anteriormente na data de: 
	else
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณTitulo nao foi localizadoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู		
		if Aviso(STR0104 ,STR0105,{STR0082,STR0083}) == 2 //Deseja buscar novamente ?
		    oDlgOpt:End()
		endif	
	endif
endif

Return                                         	
                   
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFN220CChq บAutor  ณCesar A. Bianchi    บ Data ณ  24/03/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExecuta a funcao padrao de CadastroCheques "CadChequeCR"    บฑฑ
ฑฑบ          ณCaso o cliente nao possua o PE FN220Chq.                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function Fn220CChq()

if ExistBlock("Fn220Chq")
	Fn220DsbKy()
	aColsSEF :=	ExecBlock("Fn220Chq", .F., .F.,{__cUserID,cLoteCx})
	Fn220EnbKy()
else
	//CadCheqCR(Space(10),Space(10),Space(10),iif(nMixChq > 0,nMixChq,nVlrTot),dDataBase,1,@aColsSEF,.T.)
	CadCheqCR(Space(10),Space(10),Space(10),0,dDataBase,1,@aColsSEF,.T.)
endif

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFN220JurosบAutor  ณCesar A. Bianchi    บ Data ณ  27/03/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCalcula o valor financeiro dos juros de acorco com o percen-บฑฑ
ฑฑบ          ณtual x Valor do titulo. Verifica se o titulo esta em atraso บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function Fn220Juros(cPref,cNum,cParc,cTipo)
Local nVlrJur := 0
Local nDiasAtr:= 0
Local nVlrJurDia := 0
Local aArea := getArea()
Local nPerJur := 0
Local cVenc := ""
Local nVlrTit := 0

dbSelectArea('SE1')
SE1->(dbSetOrder(1))

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPonto de Entrada para customizacao do calculo de jurosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If ExistBlock("Fn220UsJ")
	nVlrJur := ExecBlock("FN220UsJ", .F., .F.,{__cUserID,cLoteCx,cCodCli,nPerJur,cVenc,nVlrTit})
else
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica se o titulo esta em atrasoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If SE1->(dbSeek(xFilial('SE1')+cPref+cNum+cParc+cTipo))	
		
		nPerJur := SE1->E1_PORCJUR
		cVenc 	:= dtos(SE1->E1_VENCTO) 
		nVlrTit := SE1->E1_SALDO
		
		if cVenc < dtos(dDataBase)
			nDiasAtr := dDataBase - stod(cVenc)
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณCalcula o valor dos juros por diaณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			nVlrJurDia := (nPerJur * nVlrTit) / 100
			                                
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณCalcula o valor dos juros considerando todo o atrasoณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
			nVlrJur := nVlrJurDia * nDiasAtr
		endif
	endif
endif

RestArea(aArea)
Return nVlrJur

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFN220ToolsบAutor  ณCesar A. Bianchi    บ Data ณ  14/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta o menu do botao "Ferramentas".                        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function FN220Tools()
Local oMenu
Local aMenu			:= {}
Local aUsrButons	:= {}
Local nFor			:= 0
Local bMenu         := {|| .T.}
Local nPos          := 0
Local nInd          := 0
Local lNoRepeat     := .F.
Local lVisualiza    := .F.
Local cFunction     := ""
Local i				:= 0
Local cTexto        := ""
Local nTamFunct     := 0
Local cValorAdd     := ""
Local nPosAt        := 0
Local lStop         := .F.
 
CursorWait()
 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณArray com os itens a serem exibidos no menuณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Aadd( aMenu , { STR0148  	, '{|| Fn220DsbKy(), Fn220Leg() , Fn220EnbKy() }' 							, "BR_LARANJA" 		, STR0148, .T.	} ) //Calculadora
Aadd( aMenu , { STR0110  	, '{|| ShellExecute("open", "c:\WINDOWS\system32\calc.exe", "", "", 1) }' 	, "NOVACELULA" 		, STR0110, .T.	} ) //Calculadora
Aadd( aMenu , { STR0112    	, '{|| Fn220DsbKy(), Fina460() , Fn220EnbKy()}'								, "PROCESSA" 		, STR0112, .T.	} ) //Neg. Titulos (Liquidacao)
Aadd( aMenu , { STR0111	 	, '{|| Fn220DsbKy(), Fina330() , Fn220EnbKy()}'								, "BMPVISUAL" 		, STR0111, .T.	} ) //Cons. NCC
Aadd( aMenu , { STR0113 	, '{|| Fn220DsbKy(), Fina740() , Fn220EnbKy()}'								, "AUTOM" 			, STR0113, .T.	} ) //Funcoes Contas Receber
Aadd( aMenu , { STR0114 	, '{|| Fn220DsbKy(), Fina223() , Fn220EnbKy()}'								, "NOCHECKED" 		, STR0114, .T.	} ) //Estorno Operacoes.
Aadd( aMenu , { STR0115 	, '{|| Fn220DsbKy(), Fina224() , Fn220EnbKy()}'								, "CHECKED"   		, STR0114, .T.	} ) //Encerramento de Caixa
Aadd( aMenu , { STR0124 	, '{|| Fn220DsbKy(), Fn220CartC() , Fn220EnbKy()}'							, "SOLICITA" 		, STR0124, .T.	} ) //Sel. Cartao Credito
Aadd( aMenu , { STR0177 	, '{|| Fn220DsbKy(), F220MixDlg() , Fn220EnbKy()}'							, "SALARIOS" 		, STR0177, .T.	} ) //Valores do Mix

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Ponto de entrada utilizado para inclusao de itens de menu customizados ณ
//ณ Retorno    : Array contendo as rotinas a serem adicionados na planilha ณ
//ณ              [1] : Titulo                                              ณ
//ณ              [2] : Codeblock contendo a funcao do usuario              ณ
//ณ              [3] : Resource utilizado no bitmap                        ณ
//ณ              [4] : Tooltip do bitmap                                   ณ
//ณ              Exemplo :                                                 ณ
//ณ              User Function FN220Menu                                   ณ
//ณ              Return {{"Titulo", {|| U_Botao() }, "BPMSDOC","Titulo" }} ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
If ExistBlock("FN220Menu")	
	aUsrButons := ExecBlock("Fn220Menu", .F., .F.,{__cUserID,cLoteCx,cCodCli,oGetD:aCols,nVlrTot})
	For nFor := 1 To Len(aUsrButons)
		aAdd(aMenu,{aUsrButons[nFor,1],aUsrButons[nFor,2],aUsrButons[nFor,3],aUsrButons[nFor,4],.T.})
	Next
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o menu com os itens de aMenuณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
MENU oMenu POPUP
For nFor:= 1 To Len(aMenu)	
        MenuAddItem( aMenu[nFor,1] ,/*<cMsg>*/,/*<.checked.>*/,.T.,/*aMenu[nFor,2]*/,/*<cBmpFile>*/,aMenu[nFor,3],oMenu,;
				     &(aMenu[nFor][2]),/*<nState>*/,/*<nVirtKey>*/,/*<.help.>*/,/*<nHelpId>*/,/*[<{uWhen}>]*/,/*<.break.>*/ )
Next nFor
ENDMENU
CursorArrow()  

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExibe o menuณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤู
ACTIVATE POPUP oMenu AT MouseX(), MouseY()
Return  

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMouseX    บAutor  ณCesar A. Bianchi    บ Data ณ  14/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna a posicao X do cursor do mouse dentro do oTela      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function MouseX()
Return oTela:oCtlFocus:nLeft+2

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMouseY    บAutor  ณCesar A. Bianchi    บ Data ณ  14/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna a posicao Y do cursor do mouse dentro do oTela      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function MouseY()
Return oTela:nTop+oTela:oCtlFocus:nTop+oTela:oCtlFocus:nHeight+100

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFN220Exit บAutor  ณCesar A. Bianchi    บ Data ณ  15/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFecha a tela de Caixa-Tesouraria. FINA220.                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function Fn220Exit()

if ValType(oTela) == "O"
	oTela:End()	
endif

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFN220VlRecบAutor  ณCesar A. Bianchi    บ Data ณ  16/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida se a operacao pode permitir a existencia de troco conบฑฑ
ฑฑบ          ณforme a forma de pagamento selecionada.                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220VlRec()
Local aArea := getArea()
Local lRet := .T.
     
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCaso haja troco e forma nao for DINHEIROณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if nVlrRec - nVlrTot > 0 .and. alltrim(cForma) <> '1' .and. alltrim(cForma) <> '6' 
     Aviso(STR0120,STR0121+STR0122,{STR0048})
     lRet := .F.
elseif '6' $ cForma .and. nMixDin <= nVlrTrc  .and. nVlrRec > 0 .and. nVlrRec > nVlrTot
	//Se for mix, somente permite valor superior caso haja dinheiro superior ao troco (justifica o troco)
	lRet := .F.
	Aviso(STR0120,STR0196,{STR0048}) // "O valor de troco da opera็ใo execede o total em dinheiro cadastrado no Mix. Troco nใo ้ suportado."	
endif                                                                                                                                                           

RestArea(aArea)
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220ValTiบAutor  ณCesar A. Bianchi    บ Data ณ  19/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se existem titulos em aberto com emissao anterior  บฑฑ
ฑฑบ          ณao titulo de matricula marcado para baixa                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220ValTi()
Local aArea		:= getArea()
Local aAreaSE1	:= SE1->(getArea())
Local lRet 		:= .T.
Local cPrefMat  := alltrim(GetNewPar("MV_FINPRE",""))
Local cPrefCons := alltrim(GetNewPar("MV_FINVERI",""))
Local aPrefCons := {}
Local nX		:= 0
Local nI		:= 0
Local aAlert    := {}
Local cRa		:= ""
Local cQuery	:= ""
Local cVencto	:= ""
Local lTemTit	:= .F.
Local cMens		:= ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se a opcao de analise esta ativada (parametro nao-vazio)ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if !Empty(cPrefMat) .and. (GetNewPar("MV_RMCLASS",.F.) .or. GetNewPar("MV_ACATIVO",.F.))

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSepara os prefixos a considerar do pipeณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if !Empty(cPrefCons)
		aPrefCons := Fn220WithP(cPrefCons)
	endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณPara cada titulo de matricula marcado, verifica se o aluno tem titulos em atrasoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	For nX := 1 to len(oGetD:aCols)
		if alltrim(oGetD:aCols[nX,nPosPre])	 == cPrefMat						

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณRetorna o RA amarrado ao titulo em questaoณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			cRa 	:= Posicione('SE1',1,xFilial('SE1')+oGetD:aCols[nX,nPosPre] + oGetD:aCols[nX,nPosNum] + oGetD:aCols[nX,nPosPar] + oGetD:aCols[nX,nPosTip],"E1_NUMRA")
			cVencto := dtos(Posicione('SE1',1,xFilial('SE1')+oGetD:aCols[nX,nPosPre] + oGetD:aCols[nX,nPosNum] + oGetD:aCols[nX,nPosPar] + oGetD:aCols[nX,nPosTip],"E1_VENCTO"))
			if !Empty(cRa)
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณBusca todos os titulos do RA selecionado em abertoณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				cQuery := " SELECT SE1.E1_PREFIXO PREFIXO, SE1.E1_NUM NUM, SE1.E1_PARCELA PARC, SE1.E1_TIPO TIPO, SE1.E1_VALOR VALOR "
				cQuery += " FROM " + retsqlname('SE1') + " SE1 "
				cQuery += " WHERE SE1.E1_FILIAL = '" + xFilial('SE1') + "'"
				cQuery += " 	AND SE1.E1_NUMRA = '" + cRa + "'"
				cQuery += " 	AND SE1.E1_STATUS = 'A' "
				cQuery += " 	AND SE1.E1_VENCTO < '" + cVencto + "'"
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณFiltro de prefixos a considerar (MV_FINVERI)ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู				
				if len(aPrefCons) > 0
					cQuery += " AND ( "
					For nI := 1 to len(aPrefCons)
					 	cQuery += " SE1.E1_PREFIXO = '" + aPrefCons[nI] + "' " 
					 	cQuery += iif(nI == len(aPrefCons)," ) ", " OR " )
					Next nI
				endif
				cQuery += " 	AND SE1.D_E_L_E_T_ = ' ' " 
				cQuery := ChangeQuery(cQuery)
				iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
  				dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)
			
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณVerifica se os titulos encontrados estao marcados na mesma operacao, se sim, desconsideraณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				While TCQ->(!Eof())
				     lTemTit := .T.
				     For nI := 1 to len(oGetD:aCols)
				     	  if alltrim(TCQ->PREFIXO)+alltrim(TCQ->NUM)+alltrim(TCQ->PARC)+alltrim(TCQ->TIPO) == ;
				     	     alltrim(oGetD:aCols[nI,nPosPre]) + alltrim(oGetD:aCols[nI,nPosNum]) + alltrim(oGetD:aCols[nI,nPosPar]) + alltrim(oGetD:aCols[nI,nPosTip]) 
				     	       lTemTit := .F.
				     	       exit
				     	  endif
				     Next nI
				     
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณCaso os titulos nao estejam marcados, adiciona no array de alertasณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู					
				     if lTemTit
						aAdd(aAlert,{cRa,TCQ->PREFIXO, TCQ->NUM,TCQ->VALOR})
				     endif
				     TCQ->(dbSkip())
				EndDo			
			endif
		endif	
	Next nX
   
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณExibe alerta ao usuario caso existam titulos pendentesณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    if len(aAlert) > 0
    	lRet := .F.
    	cMens := "Foram encontradas pendencias financeiras para os RA's abaixo listados."
    	cMens += " Por gentileza, realize a baixa destes tํtulos antes de proceder com a baixa do tํtulo de matricula selecionado. "
        cMens += chr(13)+chr(10)+chr(13)+chr(10)
    	For nI := 1 to len(aAlert)
			cMens += "RA: " + alltrim(aAlert[nI,1]) 
			cMens += " / Prefixo: " + aAlert[nI,2] 
			cMens += " / N๚mero: " + aAlert[nI,3]
			cMens += " / Valor: R$ " + Transform(aAlert[nI,4],"@E 9,999.99") +  chr(13)+chr(10)
    	Next nI
    	Aviso(STR0120,cMens,{STR0048})
    Endif
endif

RestArea(aAreaSE1)
RestArea(aArea)
Return lRet 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220WithPบAutor  ณCesar A. Bianchi    บ Data ณ  19/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณSepara uma string do caractere "pipe" e retorna os valores  บฑฑ
ฑฑบ          ณseparados em um array (tokenizador)                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220WithP(cLinha)
Local aRet := {}
Local cAux := ""	
Local nX   := 0
Default cLinha := ""

For nX := 1 to len(cLinha)
	if substr(cLinha,nX,1) != "|"
		cAux += substr(cLinha,nX,1)
	else
		aAdd(aRet,cAux)
		cAux := ""
	endif
Next nX

Return aRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220CartCบAutor  ณCesar A. Bianchi    บ Data ณ  20/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta a interface para o usuario selecionar a administradoraบฑฑ
ฑฑบ          ณde cartao de credito e a quantidade de parcelas divididas.  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function Fn220CartC()
Local oDlgCC
Local aCamposCC := {}

//Desabilita teclas de atalho
Fn220DsbKy()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o formularioณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oDlgCC:= MSDIALOG():Create()
oDlgCC:cName     		:= "oDlgCC"
oDlgCC:cCaption  		:= STR0123
oDlgCC:nLeft     		:= 0
oDlgCC:nTop      		:= 0
oDlgCC:nWidth    		:= 700
oDlgCC:nHeight   		:= 500
oDlgCC:lShowHint 		:= .F.
oDlgCC:lCentered 		:= .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Box "Selecione a Administradora de Cartao"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBoxOpe:= TGROUP():Create(oDlgCC)
oBoxOpe:cName 	   		:= "oBoxOpe"
oBoxOpe:cCaption  		:= STR0125
oBoxOpe:nLeft 	   		:= 15
oBoxOpe:nTop  	   		:= 15
oBoxOpe:nWidth 	   		:= 665
oBoxOpe:nHeight 		:= 170
oBoxOpe:lShowHint   	:= .F.
oBoxOpe:lReadOnly    	:= .F.
oBoxOpe:Align        	:= 0
oBoxOpe:lVisibleControl := .T. 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Box "Selecione a Administradora de Cartao"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBoxPar:= TGROUP():Create(oDlgCC)
oBoxPar:cName 	   		:= "oBoxPar"
oBoxPar:cCaption  		:= STR0126
oBoxPar:nLeft 	   		:= 15
oBoxPar:nTop  	   		:= 190
oBoxPar:nWidth 	   		:= 665
oBoxPar:nHeight 		:= 60
oBoxPar:lShowHint   	:= .F.
oBoxPar:lReadOnly    	:= .F.
oBoxPar:Align        	:= 0
oBoxPar:lVisibleControl := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Box "Selecione a Administradora de Cartao"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBoxTit:= TGROUP():Create(oDlgCC)
oBoxTit:cName 	   		:= "oBoxTit"
oBoxTit:cCaption  		:= STR0127
oBoxTit:nLeft 	   		:= 15
oBoxTit:nTop  	   		:= 260
oBoxTit:nWidth 	   		:= 665
oBoxTit:nHeight 		:= 160
oBoxTit:lShowHint   	:= .F.
oBoxTit:lReadOnly    	:= .F.
oBoxTit:Align        	:= 0
oBoxTit:lVisibleControl := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o botao "Confirmar"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBtnConf:= TButton():Create(oDlgCC)
oBtnConf:cName 		:= "oBtnConf"
oBtnConf:cCaption 	:= STR0128 //"Confirmar"
oBtnConf:nLeft 		:= 600
oBtnConf:nTop  		:= 430
oBtnConf:nWidth    	:= 80
oBtnConf:nHeight 	:= 30
oBtnConf:lShowHint 	:= .F.
oBtnConf:lReadOnly 	:= .F.
oBtnConf:Align 		:= 0
oBtnConf:bAction 	:= {|| oDlgCC:end() }

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a MsSelect "Administradora Cartใo"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Fn220TRC()		//Monta o arquivo de trabalho TRC
Fn220TRCLo()	//Carrega o arquivo de trabalho TRC
oMarkTRC:= MsSelect():New("TRC","TRC_OK",,aCmpBrwTRC,,cMarca,{ 15, 11, 90, 337 },,,)
oMarkTRC:bAval  := { || Fn220MarkC()}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Label "Adm Cartao"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayAdmCar:= TSAY():Create(oDlgCC)
oSayAdmCar:cName			:= "oSayFavor"
oSayAdmCar:cCaption 		:= STR0133 //"Adm Cartao"
oSayAdmCar:nLeft 			:= 30
oSayAdmCar:nTop 			:= 220
oSayAdmCar:nWidth 	   		:= 80
oSayAdmCar:nHeight 			:= 15
oSayAdmCar:lShowHint 		:= .F.
oSayAdmCar:lReadOnly 		:= .F.
oSayAdmCar:Align 			:= 0
oSayAdmCar:lVisibleControl	:= .T.
oSayAdmCar:lWordWrap 	  	:= .F.
oSayAdmCar:lTransparent 	:= .F.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o get "Adm Cartao"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGetAdmCar:= TGET():Create(oDlgCC)
oGetAdmCar:cName 	 		:= "oGetAdmCar"
oGetAdmCar:nLeft 	 		:= 100
oGetAdmCar:nTop 	 		:= 217
oGetAdmCar:nWidth 	 		:= 180 
oGetAdmCar:nHeight 	 		:= 22
oGetAdmCar:lShowHint 		:= .F.
oGetAdmCar:lReadOnly 		:= .F.
oGetAdmCar:Align 	 		:= 0
oGetAdmCar:lVisibleControl 	:= .T.
oGetAdmCar:lPassword 		:= .F.
oGetAdmCar:lHasButton		:= .F. 
oGetAdmCar:cVariable 		:= "cDescAdm"
oGetAdmCar:bSetGet 	 		:= {|u| If(PCount()>0,cDescAdm:=u,cDescAdm)}
oGetAdmCar:Picture   		:= PesqPict("SAE","AE_DESC")
oGetAdmCar:bWhen     		:= {|| .F.}
oGetAdmCar:bChange			:= {|| .T.}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Say "Condicao"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayParce:= TSAY():Create(oDlgCC)
oSayParce:cName				:= "oSayParce"
oSayParce:cCaption 			:= STR0134 //"Condicao"
oSayParce:nLeft 			:= 305
oSayParce:nTop 				:= 220
oSayParce:nWidth 	   		:= 80
oSayParce:nHeight 			:= 15
oSayParce:lShowHint 		:= .F.
oSayParce:lReadOnly 		:= .F.
oSayParce:Align 			:= 0
oSayParce:lVisibleControl	:= .T.
oSayParce:lWordWrap 	  	:= .F.
oSayParce:lTransparent 		:= .F.
oSayParce:nClrText 			:= CLR_HBLUE

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o get "Condicao"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGetCondic:= TGET():Create(oDlgCC)
oGetCondic:cName 	 		:= "oGetCondic"
oGetCondic:nLeft 	 		:= 355
oGetCondic:nTop 	 		:= 217
oGetCondic:nWidth 	 		:= 60 
oGetCondic:nHeight 	 		:= 22
oGetCondic:lShowHint 		:= .F.
oGetCondic:lReadOnly 		:= .F.
oGetCondic:Align 	 		:= 0
oGetCondic:lVisibleControl 	:= .T.
oGetCondic:lPassword 		:= .F.
oGetCondic:cF3       		:= "SE4001"     
oGetCondic:lHasButton		:= .F. 
oGetCondic:cVariable 		:= "cCondicao"
oGetCondic:bSetGet 	 		:= {|u| If(PCount()>0,cCondicao:=u,cCondicao)}
oGetCondic:Picture   		:= PesqPict("SE4","E4_CODIGO")
oGetCondic:bWhen     		:= {|| lCondOk }
oGetCondic:bChange			:= {|| Fn220DesCo(cCondicao)}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Say "Descricao"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayDesCon:= TSAY():Create(oDlgCC)
oSayDesCon:cName			:= "oSayParce"
oSayDesCon:cCaption 		:= STR0132 //"Descricao"
oSayDesCon:nLeft 			:= 430
oSayDesCon:nTop 			:= 220
oSayDesCon:nWidth 	   		:= 80
oSayDesCon:nHeight 			:= 15
oSayDesCon:lShowHint 		:= .F.
oSayDesCon:lReadOnly 		:= .F.
oSayDesCon:Align 			:= 0
oSayDesCon:lVisibleControl	:= .T.
oSayDesCon:lWordWrap 	  	:= .F.
oSayDesCon:lTransparent 	:= .F.
oSayDesCon:nClrText 		:= CLR_HBLUE

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o get "Condicao"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGetDesCon:= TGET():Create(oDlgCC)
oGetDesCon:cName 	 		:= "oGetDesCon"
oGetDesCon:nLeft 	 		:= 485
oGetDesCon:nTop 	 		:= 217
oGetDesCon:nWidth 	 		:= 180 
oGetDesCon:nHeight 	 		:= 22
oGetDesCon:lShowHint 		:= .F.
oGetDesCon:lReadOnly 		:= .F.
oGetDesCon:Align 	 		:= 0
oGetDesCon:lVisibleControl 	:= .T.
oGetDesCon:lPassword 		:= .F.
oGetDesCon:lHasButton		:= .F. 
oGetDesCon:cVariable 		:= "cDescCon"
oGetDesCon:bSetGet 	 		:= {|u| If(PCount()>0,cDescCon:=u,cDescCon)}
oGetDesCon:Picture   		:= PesqPict("SE4","E4_DESCRI")
oGetDesCon:bWhen     		:= {|| .F.}
oGetDesCon:bChange			:= {|| .T.}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a getDados com as parcelas a gerarณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aHeaderCC := Fn220HdCC()
if len(aLinhasCC) == 0
	aLinhasCC := Fn220NLCC()
endif
oGetCC    := MsNewGetDados():New( 138, 12, 205, 336 ,GD_UPDATE, /*cLinhaOk*/, /*cTudoOk*/,/*incremento*/,aCamposCC,/*lVazio*/,999,/*cCampoOk*/,/*Superdel*/,/*cApagaOk*/,oDlgCC,aHeaderCC,aLinhasCC)
                            
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExibe o formulario de CCณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oDlgCC:Activate()

//Habilita Teclas
Fn220EnbKy()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220TRC  บAutor  ณCesar A. Bianchi    บ Data ณ  21/05/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta o arquivo de trabalho TRC com as administradoras de   บฑฑ
ฑฑบ          ณCartao de Credito disponiveis em SAE/SA1                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220TRC()
Private aCmpTRC   	:= {}                      //Array com a estrutura do arquivo de trabalho TRC

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTrava o cursor enquanto carrega o arquivo de trabalhoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CursorWait()
       
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a aCmpBrw do arquivo de Trabalhoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aCmpBrwTRC := {}
aCmpBrwTRC := {{ "TRC_OK"     	 ,,	"" 		       	, " " },;
				{ "TRC_COD"  	 ,, STR0129    	  	, "@C" },;
				{ "TRC_NOME"     ,, STR0130     	, "@C" },; 
				{ "TRC_TIPO"     ,, STR0131       	, "@C" },;
				{ "TRC_DESTIP"   ,, STR0132      	, "@C" }}
			
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a estrutura do arquivo de trabalhoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aCmpTRC := {}
Aadd( aCmpTRC, {"TRC_OK"  	      ,"C"	,2      	      		 	,0    })
Aadd( aCmpTRC, {"TRC_COD" 	      ,"C"	,TamSx3("AE_COD")[1]     	,0    })
Aadd( aCmpTRC, {"TRC_NOME"        ,"C"	,TamSx3("AE_DESC")[1]      	,0    })
Aadd( aCmpTRC, {"TRC_TIPO"     	  ,"C"	,TamSx3("AE_TIPO")[1]     	,0    })
Aadd( aCmpTRC, {"TRC_DESTIP"      ,"C"	,TamSx3("X5_DESCRI")[1]    	,0    })

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria o arquivo de trabalhoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
iif(Select('TRC')>0,TRC->(dbCloseArea()),Nil)
Iif(File(cArqTRC + GetDBExtension()),FErase(cArqTRC  + GetDBExtension()) ,Nil)
cArqTRC := CriaTrab(aCmpTRC, .T.)		
dbUseArea(.T.,,cArqTRC,"TRC",.F.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria o indice 1 do arquivo de trabalhoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Iif(File(cIndTRC1 + OrdBagExt())    ,FErase(cIndTRC1 + OrdBagExt()     ) ,Nil)   
cIndTRC1 := CriaTrab(Nil, .F.)
IndRegua("TRC",cIndTRC1,"TRC_COD",,,STR0067)
dbClearIndex()
dbSetIndex(cIndTRC1 + OrdBagExt())
    
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณLibera o cursor do mouseณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CursorArrow()

Return  

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFN220TRCLOบAutor  ณCesar A. Bianchi    บ Data ณ  21/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAlimenta o arquivo de trabalho TRC de acordo com as adminis-บฑฑ
ฑฑบ          ณtradoras de cartao cadastradas em SAE/SA1                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220TRCLo()
Local cQuery := ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTrava o cursor enquanto carrega o arquivo de trabalhoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CursorWait()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSeleciona as operadoras de cartao cadastradas na SA1/SAEณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := " SELECT SAE.AE_COD CODIGO, SAE.AE_DESC NOME, SAE.AE_TIPO TIPO, SX5.X5_DESCRI DESTIP "
cQuery += " FROM " + retsqlname('SAE') + " SAE, " + retsqlname("SA1") + " SA1, " + retsqlname("SX5") + " SX5 "
cQuery += " WHERE SAE.AE_FILIAL = '" + xFilial('SAE') + "'"
cQuery += " 	AND SA1.A1_FILIAL = '" + xFilial('SA1') + "'"
cQuery += " 	AND SX5.X5_FILIAL = '" + xFilial('SX5') + "'"
cQuery += " 	AND SAE.AE_CODCLI = SA1.A1_COD " 
cQuery += " 	AND SAE.AE_TIPO = SX5.X5_CHAVE "
cQuery += " 	AND SX5.X5_TABELA = '24' "
IF ExistBlock("Fn220AdmC")
	//Ponto de entrada para filtrar Administradoras CREDITO ou DEBITO	
	cQuery += " 	AND SAE.AE_TIPO = '" + ExecBlock("Fn220AdmC",.F.,.F.,{oCmbForma:aItems[oCmbForma:nAt]}) + "' "
Endif
cQuery += " 	AND SAE.D_E_L_E_T_ = ' ' "
cQuery += " 	AND SA1.D_E_L_E_T_ = ' ' "
cQuery += " 	AND SX5.D_E_L_E_T_ = ' ' "
cQuery += " ORDER BY SAE.AE_COD ASC "
cQuery := ChangeQuery(cQuery)
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQL", .F., .T.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPara cada registro grava na TRCณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea('TRC')
TRC->(dbSetOrder(1))
While SQL->(!Eof())
	RecLock('TRC',.T.)
	TRC->TRC_COD	:= alltrim(SQL->CODIGO)
	TRC->TRC_NOME  	:= alltrim(SQL->NOME)
	TRC->TRC_TIPO	:= alltrim(SQL->TIPO)
	TRC->TRC_DESTIP	:= alltrim(SQL->DESTIP)
	TRC->(msUnlock())
	SQL->(dbSkip())
EndDo
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
dbSelectArea('TRC')
TRC->(dbSetOrder(1))
TRC->(dbGoTop())  

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณLibera o cursor do mouseณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CursorArrow()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFN220MarkCบAutor  ณCesar A. Bianchi    บ Data ณ  21/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMarca a Adm de Cartao de Credito e elimina a marca anterior บฑฑ
ฑฑบ          ณ(se existir)                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220MarkC()
Local cCod := TRC->TRC_COD

dbSelectArea('TRC')
TRC->(dbSetOrder(1))
TRC->(dbGoTop())
While TRC->(!Eof())
	RecLock( "TRC", .F. )
	if TRC->TRC_COD == cCod
   		TRC->TRC_OK := cMarca
   		cDescAdm 	:= TRC->TRC_NOME
   		cCodAdm		:= TRC->TRC_COD
		lCondOk		:= .T.
		oGetCondic:Refresh()
 	else
 		TRC->TRC_OK := "  "
 	endif
	TRC->(MsUnlock() )
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAtualiza os objetos graficosณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oGetAdmCar:Refresh()
	oMarkTRC:oBrowse:Refresh(.T.)
	TRC->(dbSkip())	
EndDo

dbSelectArea('TRC')
TRC->(dbSetOrder(1))
TRC->(dbGoTop())  
oMarkTRC:oBrowse:Refresh(.T.)
oGetCondic:Refresh()
	
Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220HdTitบAutor  ณCesar A. Bianchi    บ Data ณ  23/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Carrega o aHeader (Campos que serao exibidos na getDados.  บฑฑ
ฑฑบ          ณ de titulos a serem gerados (Administradora Cartao          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220HdCC()
Local aArea	     := GetArea()
Local aRet       := {}
Local aCampos    := {"E1_PREFIXO","E1_NUM","E1_PARCELA","E1_VENCTO","E1_VALOR"}
Local aCmpAlt	 := {}	

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDefine quais os campos poderao ser editados pelo usuarioณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aCmpAlt := {"E1_VENCTO","E1_VALOR"}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPosiciona no SX3ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
SX3->(dbSetOrder(1))
SX3->(MsSeek("SE1"))

While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == 'SE1'
	If aScan(aCampos,alltrim(SX3->X3_CAMPO)) > 0 .and. cNivel >= SX3->X3_NIVEL /*.and. X3USO(SX3->X3_USADO)*/
		aAdd( aRet,{ TRIM(X3Titulo()),;
				SX3->X3_CAMPO	,;
				SX3->X3_PICTURE	,;
				SX3->X3_TAMANHO	,;
				SX3->X3_DECIMAL	,;
				SX3->X3_VALID 	,;
				SX3->X3_USADO	,;
				SX3->X3_TIPO	,;
				SX3->X3_F3		,;
				SX3->X3_CONTEXT	,;
				SX3->X3_CBOX	,;
				SX3->X3_RELACAO	,;
				".T."			,;
				SX3->X3_VISUAL	,;
				SX3->X3_VLDUSER	,;
				SX3->X3_PICTVAR	})
	EndIf	
	SX3->(dbSkip())
EndDo    

RestArea(aArea)
Return aRet 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220NLCC บAutor  ณCesar A. Bianchi    บ Data ณ  23/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza o carregamento da 1 linha da aCols em branco da getDบฑฑ
ฑฑบ          ณde titulos a gerar (Adm Financeira)                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220NLCC()
Local aRet   := {}
Local aArea  := getArea()
Local nI	 := 0
            
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria um linha do aLinhas em brancoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aAdd(aRet, Array( Len(aHeaderCC)+1 ) )

For nI := 1 To Len(aHeaderCC)
	aRet[Len(aRet),nI] := CriaVar( Alltrim(aHeaderCC[nI,2]))
Next nI

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAtribui .F. para a coluna que determina se alinha do aLinhas esta deletada ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aRet[Len(aRet)][Len(aHeaderCC)+1] := .F.

RestArea(aArea)
Return aRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220DesCoบAutor  ณCesar A. Bianchi    บ Data ณ  23/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza a alimentacao do campo "Descricao" da condicao de   บฑฑ
ฑฑบ          ณpagamento da administradora de cartao                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function Fn220DesCo(cCodigo)
Local aArea 	:= getArea()
Default cCodigo := ""

if !Empty(cDescAdm)
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAtualiza a descri็ใo da condicao financeiraณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if !Empty(cCodigo)
		cDescCon  := 	alltrim(Posicione('SE4',1,xFilial('SE4')+cCodigo,'E4_DESCRI'))
		oGetDesCon:Refresh()
	endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAtualiza a Grid de titulos a gerarณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	MsgRun("Calculando titulos a gerar",,{|| Fn220TitGe()})
else
	MsgStop("Selecione uma Administradora Financeira.")
	cCodigo := ""
	cCondicao := ""
	oGetCondic:Refresh()
endif

RestArea(aArea)
Return cCodigo

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFN220TitGeบAutor  ณCesar A. Bianchi    บ Data ณ  26/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCarrega a grid com os titulos a gerar para a Adm Financeira บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220TitGe()
Local cCond 		:= ""
Local aParcelas 	:= {}
Local nI			:= 0
Local cAux			:= ""
Local cPrTpNat		:= getNewPar("MV_ADMPRE",'CAR|BOL|MENSALIDAD')
Local cPref			:= ""
Local cNumTit		:= "000000001"
Local cParcela		:= "01"
Local nPercAdm		:= Posicione("SAE",1,xFilial('SAE')+cCodAdm,'AE_TAXA')
Local cDiaVenc		:= iif(empty(alltrim(Posicione("SAE",1,xFilial('SAE')+cCodAdm,'AE_VENCTO'))),"05",alltrim(Posicione("SAE",1,xFilial('SAE')+cCodAdm,'AE_VENCTO')))
Local cDtVenc		:= dtos(ctod(cDiaVenc + "/" + substr(dtos(dDataBase),5,2) + "/" + substr(dtos(dDataBase),1,4)))
Local nVlrCbr       := 0
Local nAmbTop		:= 0
Local nAmbClassis	:= 0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณColeta o Prefixo dos titulos a gerarณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nI := 1 to len(cPrTpNat)
	if substr(cPrTpNat,nI,1) != "|"
		cAux += substr(cPrTpNat,nI,1)	
	else
		cPref := cAux
		exit
	endif
Next nI

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณColeta a condicao de pagamentoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cCondicao 	:= iif(Empty(SE4->E4_CODIGO),cCondicao,SE4->E4_CODIGO)
cCond 		:= alltrim(Posicione('SE4',1,xFilial('SE4')+cCondicao,'E4_COND'))

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSepara as parcelas no array aParcelasณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CursorWait()
For nI := 1 to len(cCond)
	if substr(cCond,nI,1) != "," .and. nI < len(cCond)
		cAux += substr(cCond,nI,1)
	else
		aAdd(aParcelas,{cAux,,})
		cAux := ""	
	endif
Next nI

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSubtrai o percentual da administradora de cartao das parcelas a receberณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nVlrCbr := nVlrRec/len(aParcelas) 
nVlrCbr := nVlrCbr - (nVlrCbr * nPercAdm / 100)


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPara cada parcela, gera uma linha na gridณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aLinhasCC := {}
For nI := 1 to len(aParcelas)
	//Calcula a Data de Vencimento
	cDtVenc	:= dtos(stod(cDtVenc)+30)
	cDtVenc := substr(cDtVenc,1,6) + cDiaVenc
    
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณBusca numero do tituloณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if GetNewPar("MV_RMCLASS",.F.)
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณBusca o codigo de titulo de dentro da GAUTOINCณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู		
		if _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)
			//Alterna o TOP para o ambiente do CLASSIS.NET (RM)
			TCSetConn( nAmbCLASSIS )
			//Busca o proximo IdLan
			cNumTit := alltrim(str(ClsNxtIdLa(nAmbTop,nAmbClassis)))
			//Ajuste Zeros a Esquerda
			cNumTit := Replicate("0",TamSx3("E1_NUM")[1] - len(cNumTit)) + cNumTit
			//Alterna o TOP para o ambiente do Protheus
			TCSetConn(nAmbTOP)
			//Finaliza a conexao com o ambiente Corpore
			TcUnLink(nAmbClassis)
		endif
	else
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณBusca o codigo no SXEณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cNumTit := GetSxeNum("SE1","E1_NUM")
		ConfirmSx8()
	endif	
		
	//Adiciona na grid
	aAdd(aLinhasCC,{cPref,cNumTit,cParcela,stod(cDtVenc),nVlrCbr,.F.})
Next nI

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAtualiza os objetos graficosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGetCC:aCols:= aClone(aLinhasCC)
oGetCC:oBrowse:Refresh()
oGetCC:Refresh()

CursorArrow()
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFN220CC   บAutor  ณCesar A. Bianchi    บ Data ณ  28/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณChama a interface de Administradora de Financeira quando a  บฑฑ
ฑฑบ          ณforma de pagamento escolhida for Cartao Credito/Debito      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220CC()

if "3" $ cForma .or. "4" $ cForma
	//Fn220CartC()	 	
endif 

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFN220NewTiบAutor  ณCesar A. Bianchi    บ Data ณ  30/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria um novo titulo dentro da SE1 de acordo c/ os parametrosบฑฑ
ฑฑบ          ณrecebidos. (GENERICA)                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220NewTi(aNewTit)
Local nI := 0
Default aNewTit := {}

if len(aNewTit) > 0
	RecLock('SE1',.T.)
	For nI := 1 to Len(aNewTit)
		SE1->(FieldPut(FieldPos(aNewTit[nI][1]),aNewTit[nI][2]))
	Next nI
	SE1->(msUnlock())
endif
	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFN220CodTrบAutor  ณCesar A. Bianchi    บ Data ณ  30/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta a interface com o codigo da transacao do cartao de creบฑฑ
ฑฑบ          ณdito ou cartao de debito.                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220CodTr()
Private oDlgTr
Private oBoxTr
Private oGetCodTr
Private oButReg

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a janela de dialogoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oDlgTr:= MSDIALOG():Create()
oDlgTr:cName     		:= "oDlgTr"
oDlgTr:cCaption  		:= "Cartใo de Cr้dito/D้bito"
oDlgTr:nLeft     		:= 0
oDlgTr:nTop      		:= 0
oDlgTr:nWidth    		:= 300
oDlgTr:nHeight   		:= 120
oDlgTr:lShowHint 		:= .F.
oDlgTr:lCentered 		:= .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Box "Selecione Operad"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBoxTr:= TGROUP():Create(oDlgTr)
oBoxTr:cName 	   		:= "oBoxTr"
oBoxTr:cCaption  		:= "Nro Transa็ใo"
oBoxTr:nLeft 	   		:= 7
oBoxTr:nTop  	   		:= 7
oBoxTr:nWidth 	   		:= 280
oBoxTr:nHeight 			:= 60
oBoxTr:lShowHint   		:= .F.
oBoxTr:lReadOnly    	:= .F.
oBoxTr:Align        	:= 0
oBoxTr:lVisibleControl := .T.
             
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o botao Procurarณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oButReg:= TButton():Create(oDlgTr)
oButReg:cName 		:= "oButReg"
oButReg:cCaption 	:= "Registrar" 
oButReg:nLeft 		:= 220
oButReg:nTop  		:= 70
oButReg:nWidth    	:= 60
oButReg:nHeight 	:= 20
oButReg:lShowHint 	:= .F.
oButReg:lReadOnly 	:= .F.
oButReg:Align 		:= 0
oButReg:bAction 	:= {||  Iif(!Empty(cTrans),oDlgTr:End(),MsgStop('N๚mero de Transa็ใo nulo ou invแlido')) }
             
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o get "Cod Barras"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGetCodTr:= TGET():Create(oDlgTr)
oGetCodTr:cName 	 		:= "oGetCodTr"
oGetCodTr:nLeft 	 		:= 15
oGetCodTr:nTop 	 	   		:= 30
oGetCodTr:nWidth 	 		:= 260 
oGetCodTr:nHeight 	 		:= 22
oGetCodTr:lShowHint 		:= .F.
oGetCodTr:lReadOnly 		:= .F.
oGetCodTr:Align 	 		:= 0
oGetCodTr:lVisibleControl 	:= .T.
oGetCodTr:lPassword 		:= .F.
oGetCodTr:lHasButton		:= .F. 
oGetCodTr:cVariable 		:= "cTrans"
oGetCodTr:bSetGet 	 		:= {|u| If(PCount()>0,cTrans:=u,cTrans)}
oGetCodTr:Picture   		:= "@!"
oGetCodTr:bWhen     		:= {|| .T.}
oGetCodTr:bChange			:= {|| .T.}        
        
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExibe a interfaceณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oDlgTr:Activate()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFN220But  บAutor  ณCesar A. Bianchi    บ Data ณ  15/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta os botoes adicionais da EnchoiceBar                   บฑฑ
ฑฑบ          ณ	    					                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220But()
Local aButtons := {}
Local cMV_FINFPGT := GetNewPar("MV_FINFPGT","1|2|3|4|5|6|")	//Variavel com as formas de pagamento utilizados pela rotina

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAdiciona o botao Legendaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aAdd(aButtons,{'BR_LARANJA', {|| Fn220DsbKy(), Fn220Leg(), Fn220EnbKy() } 	, STR0148 , STR0148 }) //Legenda

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAdiciona o botao "Buscar Aluno"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if GetNewPar('MV_RMCLASS')
    aAdd(aButtons,{'BMPUSER', {|| Fn220DsbKy(), Fn220Ra(), Fn220EnbKy() } , STR0145 , STR0145 })
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAdiciona o botao Mix Pagamento - somente se parametro OKณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if '6' $ cMV_FINFPGT
	aAdd(aButtons,{'SALARIOS', {|| Fn220DsbKy(), F220MixDlg(), Fn220EnbKy()} , STR0177 , STR0177 }) //Valores do Mix de Pagamento
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAdiciona Botoes de Usuarioณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If ExistBlock("Fn220But")
	aButtons := ExecBlock("Fn220But", .F., .F., {aButtons} )
EndIf

Return aButtons

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFN220Leg  บAutor  ณCesar A. Bianchi    บ Data ณ  15/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExibe dialog com a Legenda dos titulos exibidos		      บฑฑ
ฑฑบ          ณ	    					                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function Fn220Leg()

Local aLegenda := { 	{"BR_VERDE", 	STR0149 },;	//"Titulo em aberto"
						{"BR_AZUL", 	STR0150 },;	//"Baixado parcialmente"
						{"BR_VERMELHO", STR0151 },;	//"Titulo Baixado"   
						{"BR_LARANJA", 	STR0152 },;//"Titulo em Custodia"   
						{"BR_PINK", 	STR0167 },;//Titulo em Cobran็a
						{"BR_BRANCo", 	STR0201 },;//"Tํtulo de Cr้dito ou D้bito"
						{"BR_PRETO", 	STR0200 },;//"Tํtulo de abatimento ou imposto"
						{"BR_MARROM", 	STR0205 }} //"Tํtulo com tํtulos-filhos de imposto""
						

BrwLegenda(STR0001,STR0148,	aLegenda)

Return                                                                       

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220LegCoบAutor  ณCesar A. Bianchi    บ Data ณ  15/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta o array de Cores da Legenda						      บฑฑ
ฑฑบ          ณ	    					                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/ 
Static Function Fn220LegCo(aCores)
Default aCores := {}

aAdd(aCores,{"TRB->TRB_LEG == '0'","BR_VERDE"})		//"Titulo em aberto"
aAdd(aCores,{"TRB->TRB_LEG == '1'","BR_AZUL"})		//"Baixado parcialmente"
aAdd(aCores,{"TRB->TRB_LEG == '2'","BR_VERMELHO"})	//"Titulo Baixado"   
aAdd(aCores,{"TRB->TRB_LEG == '3'","BR_LARANJA"})	//"Titulo em Custodia"   
aAdd(aCores,{"TRB->TRB_LEG == '4'","BR_PINK"})		//"Titulo em Custodia" 
aAdd(aCores,{"TRB->TRB_LEG == '5'","BR_PRETO"})		//"Titulo de abatimento ou imposto" 
aAdd(aCores,{"TRB->TRB_LEG == '6'","BR_BRANCO"})	//"Tํtulo de Cr้dito ou D้bito"
aAdd(aCores,{"TRB->TRB_LEG == '7'","BR_MARROM"})	//"Tํtulo com tํtulos-filhos de imposto"

Return aCores
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFN220RA   บAutor  ณCesar A. Bianchi    บ Data ณ  15/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta consulta padrao dinamica para buscar titulo por RA    บฑฑ
ฑฑบ          ณ	    					                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function Fn220Ra()
Local aRegs    := {}
Local cQuery   := ""
Local nIndPesq := 1
Local cIndPesq := ""
Local cExp	   := Space(100)
Local aHeader  :={}	

if GetNewPar('MV_RMCLASS',.F.)
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSeleciona os alunos + resp. financeiro dentro da INT_ALUNOณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	CursorWait()
	cNumRa := ""
	cQuery := "SELECT DISTINCT ALU.ALU_NUMRA NUMRA, ALU.ALU_NOME NOME_ALUNO, "
	cQuery += "	ALU.ALU_CODCFO CODCLI, SA1.A1_NOME NOME_RESP "
	cQuery += " FROM INT_ALUNO ALU, " + RetSqlName('SA1') + " SA1 "
	cQuery += " WHERE SA1.A1_FILIAL = '" + xFilial('SA1') + "'"
	cQuery += " 	AND ALU.ALU_COLIGADA = '" + xFilial('SE1') + "'"
	cQuery += "		AND ALU.ALU_CODCFO = SA1.A1_COD "
	cQuery += " 	AND SA1.D_E_L_E_T_ = ' ' "
	if nIndPesq == 1
		cQuery += " ORDER BY ALU.ALU_NUMRA ASC, ALU.ALU_NOME ASC "
	elseif nIndPesq == 2
		cQuery += " ORDER BY ALU.ALU_NOME ASC, ALU.ALU_NUMRA ASC, "
	endif
	cQuery := ChangeQuery(cQuery)
	iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .T.)	
	While QRY->(!Eof())
		aAdd(aRegs,{QRY->NUMRA,QRY->NOME_ALUNO,QRY->CODCLI,QRY->NOME_RESP,.F.})
		QRY->(dbSkip())
	EndDo
		
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMonta a tela de buscaณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oDlgSeekRA:= MSDIALOG():Create()
	oDlgSeekRA:cName     := "oDlgSeek"
	oDlgSeekRA:cCaption  := STR0161 //"Pesquisar via RA/Aluno"
	oDlgSeekRA:nLeft     := 0
	oDlgSeekRA:nTop      := 10
	oDlgSeekRA:nWidth    := 580
	oDlgSeekRA:nHeight   := 450
	oDlgSeekRA:lShowHint := .F.
	oDlgSeekRA:lCentered := .T.
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMonta o Box "Filtro"			 ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oBoxRa:= TGROUP():Create(oDlgSeekRA)
	oBoxRa:cName 	   		:= "oBoxRa"
	oBoxRa:cCaption  		:= STR0160 //"Filtro"
	oBoxRa:nLeft 	   		:= 5
	oBoxRa:nTop  	   		:= 4
	oBoxRa:nWidth 	   		:= 560
	oBoxRa:nHeight 			:= 65
	oBoxRa:lShowHint   		:= .F.
	oBoxRa:lReadOnly    	:= .F.
	oBoxRa:Align        	:= 0
	oBoxRa:lVisibleControl  := .T.	
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMonta o Say "Expressใo"ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oSayExp:= TSAY():Create(oDlgSeekRA)
	oSayExp:cName			:= "oSayoSayExp"
	oSayExp:cCaption 		:= STR0159 //Expressao
	oSayExp:nLeft 			:= 10
	oSayExp:nTop 			:= 20
	oSayExp:nWidth 	   		:= 80
	oSayExp:nHeight 		:= 15
	oSayExp:lShowHint 		:= .F.
	oSayExp:lReadOnly 		:= .F.
	oSayExp:Align 			:= 0
	oSayExp:lVisibleControl	:= .T.
	oSayExp:lWordWrap 	  	:= .F.
	oSayExp:lTransparent 	:= .F.
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMonta o Get "Expressใo"ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	oGetExp:= TGET():Create(oDlgSeekRA)
	oGetExp:cName 	 		:= "oGetExp"
	oGetExp:nLeft 	 		:= 77
	oGetExp:nTop 	 	   	:= 16
	oGetExp:nWidth 	 		:= 360 
	oGetExp:nHeight 	 	:= 22
	oGetExp:lShowHint 		:= .F.
	oGetExp:lReadOnly 		:= .F.
	oGetExp:Align 	 		:= 0
	oGetExp:lVisibleControl := .T. 
	oGetExp:lPassword 		:= .F.
	oGetExp:lHasButton		:= .F. 
	oGetExp:cVariable 		:= "cExp"
	oGetExp:bSetGet 	 	:= {|u| If(PCount()>0,cExp:=u,cExp)}
	oGetExp:Picture   		:= "@!"
	oGetExp:bWhen     		:= {|| .T.}
	oGetExp:bChange			:= {|| .T.}  
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMonta o Say "Indice"	  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oSayIndP:= TSAY():Create(oDlgSeekRA)
	oSayIndP:cName			:= "oSayIndP"
	oSayIndP:cCaption 		:= STR0158  //Indice
	oSayIndP:nLeft 			:= 10
	oSayIndP:nTop 			:= 45
	oSayIndP:nWidth 	   	:= 50
	oSayIndP:nHeight 		:= 15
	oSayIndP:lShowHint 		:= .F.
	oSayIndP:lReadOnly 		:= .F.
	oSayIndP:Align 			:= 0
	oSayIndP:lVisibleControl:= .T.
	oSayIndP:lWordWrap 	  	:= .F.
	oSayIndP:lTransparent 	:= .F.
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMonta a Combo "Indice"		       ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oCmbIndP:= TCOMBOBOX():Create(oDlgSeekRA)
	oCmbIndP:cName 	  	  		:= "oCmbIndP"
	oCmbIndP:nLeft 	  	  		:= 77
	oCmbIndP:nTop 	  			:= 40
	oCmbIndP:nWidth 	  		:= 360
	oCmbIndP:nHeight   			:= 22
	oCmbIndP:lShowHint 			:= .F.
	oCmbIndP:lReadOnly 			:= .F.
	oCmbIndP:Align 	  			:= 0
	oCmbIndP:cVariable 			:= "cIndPesq"
	oCmbIndP:bSetGet   			:= {|u| If(PCount()>0,cIndPesq:=u,cIndPesq)}
	oCmbIndP:lVisibleControl 	:= .T.
	oCmbIndP:aItems    			:= {"Registro Academico","Nome do Aluno"}
	oCmbIndP:bWhen     			:= {|| .T.} 
	oCmbIndP:bChange			:= {|| nIndPesq := oCmbIndP:nAt, Fn220OrdAl(oCmbIndP:nAt) }

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMonta a getDados Alunosณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aHeader := Fn220HdRa()
	oGetDaRa:= MsNewGetDados():New( 40, 3, 210, 283 ,/*GD_DELETE+GD_UPDATE*/, /*cLinhaOk*/, /*cTudoOk*/,/*incremento*/,/*aAltera*/,/*lVazio*/,999,/*cCampoOk*/,/*Superdel*/,/*cApagaOk*/,oDlgSeekRA,aHeader,aRegs)	
    oGetDaRa:oBrowse:bLdblClick := {|| Fn220RaOk()}
    
   	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMonta o botao Pesquisar ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู   
	oBtnRaPsq:= TButton():Create(oDlgSeekRA)
	oBtnRaPsq:cName 		:= "oBtnRaPsq"
	oBtnRaPsq:cCaption 		:= STR0057 //"Pesquisar"
	oBtnRaPsq:nLeft 		:= 450
	oBtnRaPsq:nTop  		:= 18
	oBtnRaPsq:nWidth    	:= 110
	oBtnRaPsq:nHeight 		:= 17
	oBtnRaPsq:lShowHint 	:= .F.
	oBtnRaPsq:lReadOnly 	:= .F.
	oBtnRaPsq:Align 		:= 0
	oBtnRaPsq:bAction 		:= {|| Fn220SekRa(aRegs,nIndPesq,allTrim(cExp))}    
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMonta o botao Cancelณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู   
	oBtnRaEnd := SButton():Create(oDlgSeekRA)
	oBtnRaEnd:cName    := "oBtnRaEnd"
	oBtnRaEnd:nLeft    := 450
	oBtnRaEnd:nTop 	   := 37
	oBtnRaEnd:nWidth   := 30
	oBtnRaEnd:nHeight  := 24
	oBtnRaEnd:nType	   := 02
	oBtnRaEnd:bAction  := {|| oDlgSeekRa:End() }

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMonta o botao OKณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู   
	oBtnRaOK := SButton():Create(oDlgSeekRA)
	oBtnRaOK:cName 	  := "oBtnRaOk"
	oBtnRaOK:nLeft 	  := 510
	oBtnRaOK:nTop 	  := 37
	oBtnRaOK:nWidth   := 30
	oBtnRaOK:nHeight  := 24
	oBtnRaOK:nType	  := 01
	oBtnRaOk:bAction  := {|| Fn220RaOk()}

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณExibe a telaณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤู	
	oDlgSeekRA:Activate()
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220OrdAlบAutor  ณCesar A. Bianchi    บ Data ณ  23/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณOrdena a getDados Aluno de acordo com o indice escolhido    บฑฑ
ฑฑบ          ณ			  										          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220OrdAl(nInd)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRe-Ordena a Grid com o indice selecionadoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if nInd == 1 
	oGetDaRa:aCols := ASort(oGetDaRa:aCols,,,{|x,y|y[1] > x[1]}) 	
else
	oGetDaRa:aCols := ASort(oGetDaRa:aCols,,,{|x,y|y[2] > x[2]}) 	
endif
	aLinhas := oGetDaRa:aCols
	oGetDaRa:Refresh()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220RaOk บAutor  ณCesar A. Bianchi    บ Data ณ  23/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณFecha a consulta de alunos e preenche o cliente selecionado บฑฑ
ฑฑบ          ณ			  										          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220RaOk()
Local cQuery := ""

cNumRa := alltrim(oGetDaRa:aCols[oGetDaRa:nAt,1])
If !Empty(cNumRa)
	cQuery := " SELECT ALU.ALU_CODCFO CODCFO, SA1.A1_NOME NOME FROM "
	cQuery += " INT_ALUNO ALU, " + RetSqlName('SA1') + " SA1 "
	cQuery += " WHERE ALU.ALU_COLIGADA = '" + xFilial('SE1') + "'"
	cQuery += " 	AND SA1.A1_FILIAL = '" + xFilial('SA1') + "'"
	cQuery += " 	AND ALU.ALU_NUMRA = '" + cNumRa + "'"
	cQuery += " 	AND ALU.ALU_CODCFO = SA1.A1_COD "
	cQuery += " 	AND SA1.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .T.)
	cCodCli :=  alltrim(QRY->CODCFO)
	cNomCli :=  alltrim(QRY->NOME)
 
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSe o intervalo de vencimento esta bloqueado, entao pesquisa automaticoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	if !lEnablePsq
		dbSelectArea('SX6')
		Fn220Seek()	 	
	endif
	
	oDlgSeekRa:End()
	oGetNomCli:Refresh()
	oGetCodCli:Refresh()	
EndIF

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220SekRaบAutor  ณCesar A. Bianchi    บ Data ณ  23/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณPosiciona Carrega o aHeader (Campos que serao exibidos na   บฑฑ
ฑฑบ          ณgetDados.  										          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220SekRa(aLinhas,nInd,cTermo)
Local nI := 0
Local nTamExp := len(cTermo)

For nI := 1 to len(aLinhas)
	if upper(cTermo) == upper(substr(alltrim(oGetDaRa:aCols[nI,nInd]),1,nTamExp))
		oGetDaRa:GoTo(nI)
		oGetDaRa:Refresh()
		oGetDaRa:oBrowse:Refresh()
		Return
	Endif
Next nI

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCaso nao tenha encontrado, emite um bipณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
MsgInfo('Aluno nใo encontrado.')
	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220HdRa บAutor  ณCesar A. Bianchi    บ Data ณ  23/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Carrega o aHeader (Campos que serao exibidos na getDados.  บฑฑ
ฑฑบ          ณ de Alunos										          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220HdRa()
Local aArea	     := GetArea()
Local aRet       := {}
Local aCamposA1  := {"A1_COD","A1_NOME"}
Local nPos		 := 0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPosiciona no SX3 - Campos da E1ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
SX3->(dbSetOrder(2))
if SX3->(dbSeek('E1_NUMRA'))
		aAdd( aRet,{ alltrim(SX3->X3_TITULO),;
				SX3->X3_CAMPO	,;
				SX3->X3_PICTURE	,;
				SX3->X3_TAMANHO	,;
				SX3->X3_DECIMAL	,;
				SX3->X3_VALID 	,;
				SX3->X3_USADO	,;
				SX3->X3_TIPO	,;
				SX3->X3_F3		,;
				SX3->X3_CONTEXT	,;
				SX3->X3_CBOX	,;
				SX3->X3_RELACAO	,;
				".T."			,;
				SX3->X3_VISUAL	,;
				SX3->X3_VLDUSER	,;
				SX3->X3_PICTVAR	})
EndIf	

SX3->(dbSetOrder(2))
if SX3->(dbSeek('E1_NOMCLI'))
		aAdd( aRet,{ "Nome Aluno",;
				SX3->X3_CAMPO	,;
				SX3->X3_PICTURE	,;
				SX3->X3_TAMANHO	,;
				SX3->X3_DECIMAL	,;
				SX3->X3_VALID 	,;
				SX3->X3_USADO	,;
				SX3->X3_TIPO	,;
				SX3->X3_F3		,;
				SX3->X3_CONTEXT	,;
				SX3->X3_CBOX	,;
				SX3->X3_RELACAO	,;
				".T."			,;
				SX3->X3_VISUAL	,;
				SX3->X3_VLDUSER	,;
				SX3->X3_PICTVAR	})
EndIf


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPosiciona no SX3 - Campos da A1ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
SX3->(dbSetOrder(1))
SX3->(MsSeek("SA1"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == 'SA1'
	nPos := aScan(aCamposA1,alltrim(SX3->X3_CAMPO))
	If nPos > 0 .and. alltrim(SX3->X3_CAMPO) == aCamposA1[nPos]
		aAdd( aRet,{ alltrim()(SX3->X3_TITULO),;
				SX3->X3_CAMPO	,;
				SX3->X3_PICTURE	,;
				SX3->X3_TAMANHO	,;
				SX3->X3_DECIMAL	,;
				SX3->X3_VALID 	,;
				SX3->X3_USADO	,;
				SX3->X3_TIPO	,;
				SX3->X3_F3		,;
				SX3->X3_CONTEXT	,;
				SX3->X3_CBOX	,;
				SX3->X3_RELACAO	,;
				".T."			,;
				SX3->X3_VISUAL	,;
				SX3->X3_VLDUSER	,;
				SX3->X3_PICTVAR	})
	EndIf	
	SX3->(dbSkip())
EndDo


RestArea(aArea)
Return aRet 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220NomAlบAutor  ณCesar A. Bianchi    บ Data ณ  15/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna o Nome do Aluno de acordo com o RA passado como paraบฑฑ
ฑฑบ          ณmetro   					                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220NomAlu(cNumRa)
Local cRet 		:= "ABCDEFGHIJKLMNOPQRSTUVXYWZ"
Local cQuery 	:= ""
Local aArea		:= getArea()

If GetNewPar('MV_RMCLASS',.F.) .and. TcCanOpen('INT_ALUNO')
	cQuery := "SELECT ALU_NOME ALUNO FROM INT_ALUNO "
 	cQuery += " WHERE ALU_COLIGADA = '" + xFilial('SE1') + "'"
 	cQuery += " 	AND ALU_NUMRA = '" + cNumRa + "'"
	cQuery := ChangeQuery(cQuery)
	iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .T.)
	cRet :=  alltrim(QRY->ALUNO)
	QRY->(dbCloseArea())
endif

RestArea(aArea)
Return cRet                                                                  

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220SuperบAutor  ณCesar A. Bianchi    บ Data ณ  15/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณSolicita a senha de supervisor e retorna True se o OK       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function Fn220Super()
Local lRet  := .F.
Local cCodSup := Space(25)
Local cSenSup := Space(20)

Fn220DsbKy()
           
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o formulario oDlgSenณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oDlgSen:= MSDIALOG():Create()
oDlgSen:cName     		:= "oDlgSen"
oDlgSen:cCaption  		:= STR0046 //"Usuario e senha de supervisor"
oDlgSen:nLeft     		:= 50
oDlgSen:nTop      		:= 50
oDlgSen:nWidth    		:= 400
oDlgSen:nHeight   		:= 200
oDlgSen:lShowHint 		:= .F.
oDlgSen:lCentered 		:= .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Say "Descricao"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayDescr:= TSAY():Create(oDlgSen)
oSayDescr:cName				:= "oSayDescr"
oSayDescr:cCaption 			:= STR0169 //"Digite abaixo o codigo e senha do usuario supervisor"
oSayDescr:nLeft 			:= 10
oSayDescr:nTop 				:= 10
oSayDescr:nWidth 	   		:= 380
oSayDescr:nHeight 			:= 70
oSayDescr:lShowHint 		:= .F.
oSayDescr:lReadOnly 		:= .F.
oSayDescr:Align 			:= 0
oSayDescr:lVisibleControl	:= .T.
oSayDescr:lWordWrap 	  	:= .T. 
oSayDescr:lTransparent 	:= .F.

//ฺฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Boxณ
//ภฤฤฤฤฤฤฤฤฤฤฤู
oBox1:= TGROUP():Create(oDlgSen)
oBox1:cName 	   := "oBox1"
oBox1:cCaption     := ""
oBox1:nLeft 	   := 10
oBox1:nTop  	   := 80
oBox1:nWidth 	   := 300
oBox1:nHeight 	   := 70
oBox1:lShowHint    := .F.
oBox1:lReadOnly    := .F.
oBox1:Align        := 0
oBox1:lVisibleControl := .T.   

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Say "Cod Operador"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSayCodSup:= TSAY():Create(oDlgSen)
oSayCodSup:cName			:= "oSayCodSup"
oSayCodSup:cCaption 		:= STR0170 //Cod. Supervisor
oSayCodSup:nLeft 			:= 20
oSayCodSup:nTop 			:= 95
oSayCodSup:nWidth 	   		:= 100
oSayCodSup:nHeight 			:= 15
oSayCodSup:lShowHint 		:= .F.
oSayCodSup:lReadOnly 		:= .F.
oSayCodSup:Align 			:= 0
oSayCodSup:lVisibleControl	:= .T.
oSayCodSup:lWordWrap 	  	:= .T. 
oSayCodSup:lTransparent 	:= .F.
oSayCodSup:nClrText 		:= CLR_HBLUE

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Say "Senha Operador"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSaySenSup:= TSAY():Create(oDlgSen)
oSaySenSup:cName			:= "oSaySenSup"
oSaySenSup:cCaption 		:= STR0171 //Senha:
oSaySenSup:nLeft 			:= 20
oSaySenSup:nTop 			:= 125
oSaySenSup:nWidth 	   		:= 100
oSaySenSup:nHeight 			:= 15
oSaySenSup:lShowHint 		:= .F.
oSaySenSup:lReadOnly 		:= .F.
oSaySenSup:Align 			:= 0
oSaySenSup:lVisibleControl	:= .T.
oSaySenSup:lWordWrap 	  	:= .T. 
oSaySenSup:lTransparent 	:= .F.
oSaySenSup:nClrText 		:= CLR_HBLUE

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Get "Cod. Supervisor"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGetCodSup:= TGET():Create(oDlgSen)
oGetCodSup:cName 	 		:= "oGetCodSup"
oGetCodSup:nLeft 	 		:= 100
oGetCodSup:nTop 	 		:= 92
oGetCodSup:nWidth 	 		:= 80
oGetCodSup:nHeight 	 		:= 20
oGetCodSup:lShowHint 		:= .F.
oGetCodSup:lReadOnly 		:= .F.
oGetCodSup:Align 	 		:= 0
oGetCodSup:lVisibleControl 	:= .T.
oGetCodSup:lPassword 		:= .F.
oGetCodSup:lHasButton		:= .F.
oGetCodSup:cVariable 		:= "cCodSup"
oGetCodSup:cF3       		:= "FID"
oGetCodSup:bSetGet 	 		:= {|u| If(PCount()>0,cCodSup:=u,cCodSup)}
oGetCodSup:Picture   		:= "@!"
oGetCodSup:bWhen     		:= {|| .T. }
oGetCodSup:bChange			:= {||  }
oGetCodSup:bValid			:= {|| .T. }	

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a Get "Senha Sup"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGetSenSup:= TGET():Create(oDlgSen)
oGetSenSup:cName 	 		:= "oGetCodSup"
oGetSenSup:nLeft 	 		:= 100
oGetSenSup:nTop 	 		:= 122
oGetSenSup:nWidth 	 		:= 80
oGetSenSup:nHeight 	 		:= 20
oGetSenSup:lShowHint 		:= .F.
oGetSenSup:lReadOnly 		:= .F.
oGetSenSup:Align 	 		:= 0
oGetSenSup:lVisibleControl 	:= .T.
oGetSenSup:lPassword 		:= .F.
oGetSenSup:lHasButton		:= .F.
oGetSenSup:cVariable 		:= "cSenSup"
oGetSenSup:bSetGet 	 		:= {|u| If(PCount()>0,cSenSup:=u,cSenSup)}
//oGetSenSup:Picture   		:= "@!"
oGetSenSup:bWhen     		:= {|| .T. }
oGetSenSup:bChange			:= {|| }
oGetSenSup:bValid			:= {|| .T. }
oGetSenSup:lPassword        := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Botao Okณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
oBtnOk:= TButton():Create(oDlgSen)
oBtnOk:cName 		:= "oBtnOk"
oBtnOk:cCaption 	:= STR0172 //"Ok"
oBtnOk:nLeft 		:= 320 
oBtnOk:nTop  		:= 90
oBtnOk:nWidth    	:= 70
oBtnOk:nHeight 		:= 25
oBtnOk:lShowHint 	:= .F.
oBtnOk:lReadOnly 	:= .F.
oBtnOk:Align 		:= 0
oBtnOk:bAction 		:= {|| lRet := FN223ValSe(cCodSup,cSenSup)}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Botao Cancelณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
oBtnCan:= TButton():Create(oDlgSen)
oBtnCan:cName 		:= "oBtnCan"
oBtnCan:cCaption 	:= STR0173 //"Cancelar"
oBtnCan:nLeft 		:= 320 
oBtnCan:nTop  		:= 120
oBtnCan:nWidth    	:= 70
oBtnCan:nHeight 	:= 25
oBtnCan:lShowHint 	:= .F.
oBtnCan:lReadOnly 	:= .F.
oBtnCan:Align 		:= 0
oBtnCan:bAction 	:= {|| oDlgSen:End(), lContinue := .F. }		

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExibe a interface para o usuarioณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
oDlgSen:Activate() 

Fn220EnbKy()

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณF220MixDlgบAutor  ณCesar A. Bianchi    บ Data ณ  22/05/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta a dialog de valores quando a forma de pagamento  esco-บฑฑ
ฑฑบ          ณlhida for "Mix de Pagamento"                            	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function F220MixDlg()
Local cMV_FINFPGT := GetNewPar("MV_FINFPGT","1|2|3|4|5|6|")	//Variavel com as formas de pagamento utilizados pela rotina
Local aHeader 	:= {}
Local nTop, nLeft, nDown, nRight
Private oDlgMix

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o objeto fonte em Negritoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Define FONT oFontMix NAME "Arial" SIZE 7, 15  BOLD 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a dialog de Mix de Pagamentoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oDlgMix:= MSDIALOG():Create()
oDlgMix:cName     		:= "oDlgMix"
oDlgMix:cCaption  		:= STR0177 //"Mix de Pagamento"
oDlgMix:nLeft     		:= 10//Fn220Res(25,.T.)
oDlgMix:nTop      		:= 10//Fn220Res(15,.F.)
oDlgMix:nWidth    		:= 755//Fn220Res(50,.T.)
oDlgMix:nHeight   		:= 320//Fn220Res(40,.F.)
oDlgMix:lShowHint 		:= .F.
oDlgMix:lCentered 		:= .T.
oDlgMix:bInit 			:= {|| EnchoiceBar(oDlgMix, {||(Fn220VOk() .and. Fn220MixOk() )} , {||( oDlgMix:End() )} ,, F220EncMix()) }

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o Box "Selecione as formas de pagamento"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oBoxMix:= TGROUP():Create(oDlgMix)
oBoxMix:cName 	   	:= "oBoxMix"
oBoxMix:cCaption    := STR0190 //"Selecione as formas de pagamento"
oBoxMix:nLeft 	    := 10//Fn220Res(1,.T.)
oBoxMix:nTop  	    := 25//Fn220Res(4,.F.)
oBoxMix:nWidth 	    := 728//Fn220Res(48,.T.)
oBoxMix:nHeight 	:= 260//Fn220Res(32.5,.F.)
oBoxMix:lShowHint   := .F.
oBoxMix:lReadOnly   := .F.
oBoxMix:Align      	:= 0
oBoxMix:lVisibleControl := .T. 
oBoxMix:oFont		:= oFontStand

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a getDados de condicao financeiraณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aHeader := Fn220HdMix()
if Len(aLin) <= 0
	aLin 	:= Fn220NLM(aHeader)
endif
nLeft 	:= 8
nTop  	:= 20
nDown 	:= 140
nRight	:= 367
oGetDaMix:= MsNewGetDados():New(nTop,nLeft,nDown,nRight,GD_INSERT+GD_DELETE+GD_UPDATE,"Fn220MxVal()",/*cTudoOk*/,/*incremento*/,/*aAltera*/,/*lVazio*/,999,/*cCampoOk*/,/*Superdel*/,/*cApagaOk*/,oDlgMix,aHeader,aLin)	

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExibe a interface do mixณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oDlgMix:Activate()      

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220HdMixบAutor  ณCesar A. Bianchi    บ Data ณ  28/05/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta a Header da grid de "Mix de Pagamento"                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function Fn220HdMix()
Local aRet := {}
Local aArea:= getArea()
Local aCampos  := {"FIC_CARTR","FIC_CAROPE","FIC_VLRREC","FIC_TPPAG"}
Local nPos	   := 0
Local aAux 	   := {}
Local nI	   := 0
Local aOrdem   := {"FIC_TPPAG","FIC_VLRREC","E4_CODIGO","FIC_CAROPE","FIC_CARTR"}
Local cTipos   := ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณColeta os titpos de pagamento presentes no parametro MV_FINFPGTณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nI := 1 to len(oCmbForma:aItems)
	if !'6' $ oCmbForma:aItems[nI]
		cTipos += oCmbForma:aItems[nI] + iif(nI==len(oCmbForma:aItems),"",";")
	endif
Next nI
cTipos := Replace(cTipos,"-","=")

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAdiciona a forma de Pagamentoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
SX3->(dbSetOrder(2))
if SX3->(dbSeek("E4_CODIGO"))
		aAdd( aRet,{ "Condi็ใo Pgto",;
				SX3->X3_CAMPO	,;
				SX3->X3_PICTURE	,;
				SX3->X3_TAMANHO	,;
				SX3->X3_DECIMAL	,;
				SX3->X3_VALID 	,;
				SX3->X3_USADO	,;
				SX3->X3_TIPO	,;
				"SE4002"		,;
				SX3->X3_CONTEXT	,;
				SX3->X3_CBOX	,;
				SX3->X3_RELACAO	,;
				"Fn220MxLin()"  ,;
				SX3->X3_VISUAL	,;
				SX3->X3_VLDUSER	,;
				SX3->X3_PICTVAR	})
EndIf	

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPosiciona no SX3 - Campos da E1ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
SX3->(dbSetOrder(1))
SX3->(MsSeek("FIC"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == 'FIC'
	nPos := aScan(aCampos,alltrim(SX3->X3_CAMPO))
	If nPos > 0 .and. alltrim(SX3->X3_CAMPO) == aCampos[nPos]
		aAdd( aRet,{ alltrim(SX3->X3_TITULO),;
				SX3->X3_CAMPO	,;
				SX3->X3_PICTURE	,;
				SX3->X3_TAMANHO	,;
				SX3->X3_DECIMAL	,;
				SX3->X3_VALID 	,;
				SX3->X3_USADO	,;
				SX3->X3_TIPO	,;
				Iif((alltrim(SX3->X3_CAMPO))=="FIC_CAROPE","SAE",SX3->X3_F3),;
				SX3->X3_CONTEXT	,;
				iif(alltrim(SX3->X3_CAMPO) == "FIC_TPPAG",cTipos,SX3->X3_CBOX),;
				SX3->X3_RELACAO	,;
				iif(alltrim(SX3->X3_CAMPO) == "FIC_TPPAG" .or. alltrim(SX3->X3_CAMPO) == "FIC_VLRREC",".T.","Fn220MxLin()")	,;
				SX3->X3_VISUAL	,;
				SX3->X3_VLDUSER	,;
				SX3->X3_PICTVAR	})
	EndIf	
	SX3->(dbSkip())
EndDo

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณOrdena os camposณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aAux := aClone(aRet)
aRet := {}
For nI := 1 to 5
	nPos := aScan(aAux, {|x| alltrim(x[2]) == aOrdem[nI]})
	aAdd(aRet,aAux[nPos])
Next nI

  
RestArea(aArea)
Return aRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220NLM  บAutor  ณCesar A. Bianchi    บ Data ณ  28/05/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria uma nova linha para a getDados do Mix de Pagamento     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220NLM(aHeader)
Local aRet   := {}
Local aArea  := getArea()
Local nI	 := 0
            
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria um linha do aLin em brancoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aAdd(aRet, Array( Len(aHeader)+1 ) )

For nI := 1 To Len(aHeader)
	aRet[Len(aRet),nI] := CriaVar( Alltrim(aHeader[nI,2]))
Next nI

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAtribui .F. para a coluna que determina se alinha do aLinhas esta deletada ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aRet[Len(aRet)][Len(aHeader)+1] := .F.

RestArea(aArea)
Return aRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณF220EncMixบAutor  ณCesar A. Bianchi    บ Data ณ  22/05/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta os botoes da EnchoiceButtons presente na Dialog do Mixบฑฑ
ฑฑบ          ณde Pagamento                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function F220EncMix()
Local aButtons := {}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAdiciona Botoes de Usuarioณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If ExistBlock("Fn220MxBt")
	aButtons := ExecBlock("Fn220MxBt", .F., .F., {aButtons} )
EndIf

Return aButtons

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFN220MixOkบAutor  ณCesar A. Bianchi    บ Data ณ  22/05/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza a get e variavel "Valor Recebido" atraves da soma  บฑฑ
ฑฑบ          ณdos valores do mix (Dinheiro + Cheque + C. Credito + C. Deb บฑฑ
ฑฑบ          ณ + NCC.													  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220MixOk()
Local nI   := 0
Local lRet := .T.
Local nTotChq := 0

//Seta os valores recebidos de cada forma
aLin := aClone(oGetDaMix:aCols)
nMixDin := 0
nMixChq := 0
nMixCrd := 0
nMixDeb := 0
nMixNcc := 0
if ValType(aLin) == "A" .and. !Empty(aLin[1,1])
	For nI := 1 to len(aLin)
		if !aLin[nI,len(aLin[nI])]
			Do Case
				Case '1' $ aLin[nI,1]
					nMixDin += aLin[nI,2]
				Case '2' $ aLin[nI,1]	
					nMixChq += aLin[nI,2]
				Case '3' $ aLin[nI,1]
					nMixDeb += aLin[nI,2]		            
				Case '4' $ aLin[nI,1]
					nMixCrd += aLin[nI,2]
				Case '5' $ aLin[nI,1]
					nMixNcc += aLin[nI,2]
			EndCase
		endif
	Next nI
EndIf	

//Seta o valor total recebido
nVlrRec := nMixDin + nMixChq + nMixDeb + nMixCrd + nMixNcc   
oGetVlrRec:Refresh()

//Seta o valor de troco
nVlrTrc := iif(nVlrRec - nVlrTot >= 0, nVlrRec - nVlrTot,0)
oGetVlrTrc:Refresh()

//Seta a forma de pgto como Mix				
if Len(aLin) > 0 .and. !Empty(aLin[1,1])
	For nI := 1 to len(oCmbForma:aItems)
		if '6' $ oCmbForma:aItems[nI]
			oCmbForma:nAt := nI
			exit
		endif
	Next nI
	oCmbForma:Refresh()
endif

//Refresh da tela principal
oTela:Refresh() 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณChama o cadastro de cheques se houver tipo de cheques no mixณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nMixChq > 0
	lRet := .F.
	While !lRet
	 	//Chama a rotina de cadastro de cheques
	 	//Verifica se o total de cheques cadastrados ้ igual ao total de cheques presentes no Mix 
	 	//Considera apenas o total. nao compara um a um
	 	Fn220CChq()	 	

	 	nTotChq := 0
	 	For nI := 1 to len(aColsSEF)
			if !aColsSEF[nI,len(aColsSEF[nI])] 
				nTotChq += aColsSEF[nI,5]
			endif
	 	Next nI
	 	lRet := nTotChq == nMixChq
	 	
	 	if !lRet
	 		Aviso(STR0120,STR0194,{STR0048}) //"O total de cheques cadastrados ้ inferior ou superior ao total de cheques descritos no mix"
	 	endif
	EndDo
Endif
	
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณF220CondD บAutor  ณCesar A. Bianchi    บ Data ณ  22/05/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza o calculo de desonto do titulo.                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function F220CondD(cPrefixo,cNum,cParc,cTipo)
Local aArea := getArea()
Local nRet := 0
Local nMVFINQTDD := GetNewPar("MV_FINQTDD",0)   	//Quantidade de dias para desconto condicional - GE
Local nMVFINPRDS := GetNewPar("MV_FINPRDS",0)	 	//Percentual de desconto condicional - GE

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPonto de entrada para usuario customizar o desconto ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If ExistBlock("F220DesUsu")
	nRet := ExecBlock("F220DesUsu", .F., .F.,{cPrefixo,cNum,cParc,cTipo})
Else
    dbSelectArea('SE1')
    SE1->(dbSetOrder(1))
    If SE1->(dbSeek(xFilial('SE1')+cPrefixo+cNum+cParc+cTipo))
	    If nMVFINQTDD > 0 .and. nMVFINPRDS > 0 .and. GetNewPar('MV_RMCLASS',.F.)
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณRegra Padrao Integracao Protheus x Classis									 ณ
			//ณDesconto Pontualidade + Desconto do Titulo + Bolsa Pontualidade + Bolsa Comum ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู			
	    	If Date() <= DataValida(SE1->E1_VENCTO - nMVFINQTDD) 
	    		nRet := ((nMVFINPRDS * SE1->E1_VALOR) / 100) + SE1->E1_DESCONT 
	    		
	         	//Soma Bolsa Comum e Decrescimo
           		nRet += SE1->E1_DECRESC + SE1->E1_VLBOLSA
         	
	         	//Soma Bolsa Pontualidade
    	     	If DataValida(SE1->E1_VENCTO) <= Date()
        	 		nRet += SE1->E1_VLBOLP
         		EndIf
	    	Else
	    		nRet := SE1->E1_DESCONT + SE1->E1_DECRESC
	    	Endif
	    Else
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณRegra padrao da rotinaณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		   	If Date() <= DataValida(SE1->E1_VENCTO - nMVFINQTDD) 
	    		nRet := ((nMVFINPRDS * SE1->E1_VALOR) / 100) + SE1->E1_DESCONT + SE1->E1_DECRESC
	    	else
		    	nRet := SE1->E1_DESCONT + SE1->E1_DECRESC
		    endif
	    Endif	    
	EndIf
Endif

RestArea(aArea)
Return nRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณF220CondM บAutor  ณCesar A. Bianchi    บ Data ณ  24/06/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza o calculo de multas do titulo (nativos da SE1)      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function F220CondM(cPrefixo,cNum,cParc,cTipo)
Local aArea := getArea()
Local nRet := 0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPonto de entrada para usuario customizar a multa ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If ExistBlock("F220MulUsu")
	nRet := ExecBlock("F220MulUsu", .F., .F.,{cPrefixo,cNum,cParc,cTipo})
Else
    dbSelectArea('SE1')
    SE1->(dbSetOrder(1))
    If SE1->(dbSeek(xFilial('SE1')+cPrefixo+cNum+cParc+cTipo))
       	nRet := SE1->E1_MULTA
	EndIf
Endif

RestArea(aArea)
Return nRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220MxLinบAutor  ณCesar A. Bianchi    บ Data ณ  26/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna se o campo da getDados do Mix de pagamento pode ser บฑฑ
ฑฑบ          ณeditado de acordo com a forma de pagamento escolhida        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function Fn220MxLin()
Local lRet := oGetDaMix:aCols[oGetDaMix:nAt,1] $ '34'
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220MxValบAutor  ณCesar A. Bianchi    บ Data ณ  26/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida os campos digitados na linha da GetDados de MixPag.  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function Fn220MxVal()
Local lRet := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณValida se escolheu forma de pagamento e valor recebidoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if Empty(oGetDaMix:aCols[oGetDaMix:nAt,1]) .or. Empty(oGetDaMix:aCols[oGetDaMix:nAt,2])
	Aviso(STR0191,STR0193,{STR0048})    //"Os campos 'Tipo Pgto' ou 'Valor' sใo obrigatorios"
	lRet := .F.
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณValida se os campos "Condicao", "Adm Financeira" e "Trans" foram preenchidosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if lRet .and. ((Empty(oGetDaMix:aCols[oGetDaMix:nAt,3]) .and. '34' $ oGetDaMix:aCols[oGetDaMix:nAt,3]) .or. ;
				(Empty(oGetDaMix:aCols[oGetDaMix:nAt,4]) .and. '34' $ oGetDaMix:aCols[oGetDaMix:nAt,3]) .or. ; 
				(Empty(oGetDaMix:aCols[oGetDaMix:nAt,5]) .and. '34' $ oGetDaMix:aCols[oGetDaMix:nAt,3]))
	Aviso(STR0191,STR0192,{STR0048})    //"Os Campos 'Condi็ใo de Pgto', 'Operadora Cartao' ou 'Cod Transa็ใo' nใo foram preenchidos."
	lRet := .F.
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220VOk  บAutor  ณCesar A. Bianchi    บ Data ณ  26/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida os campos digitados na linha da GetDados de MixPag.  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function Fn220VOk()
Local lRet := .T.
Local nI := 1

if len(oGetDaMix:aCols) == 1 .and. Empty(oGetDaMix:aCols[1,1]) .and. Empty(oGetDaMix:aCols[1,2])
	oDlgMix:End()
	Return .T.
endif

For nI := 1 to len(oGetDaMix:aCols)
	if !oGetDaMix:aCols[nI,len(oGetDaMix:aCols[nI])]
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณValida se escolheu forma de pagamento e valor recebidoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		if Empty(oGetDaMix:aCols[nI,1]) .or. Empty(oGetDaMix:aCols[nI,2])
			Aviso(STR0191,STR0193,{STR0048})    //"Os campos 'Tipo Pgto' ou 'Valor' sใo obrigatorios"
			lRet := .F.
			exit
		EndIf
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณValida se os campos "Condicao", "Adm Financeira" e "Trans" foram preenchidosณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		if lRet .and. ((Empty(oGetDaMix:aCols[nI,3]) 	.and. oGetDaMix:aCols[nI,1] $ '34') .or. ;
						(Empty(oGetDaMix:aCols[nI,4]) 	.and. oGetDaMix:aCols[nI,1] $ '34') .or. ; 
						(Empty(oGetDaMix:aCols[nI,5])  .and. oGetDaMix:aCols[nI,1] $ '34'))
			Aviso(STR0191,STR0192,{STR0048})    //"Os Campos 'Condi็ใo de Pgto', 'Operadora Cartao' ou 'Cod Transa็ใo' nใo foram preenchidos."
			lRet := .F.
			exit
		EndIf
	EndIf
Next nI

if lRet
	oDlgMix:End()
endif

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFN220MxCrtบAutor  ณCesar A. Bianchi    บ Data ณ  26/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna um array com os titulos a gerar para a operadora de บฑฑ
ฑฑบ          ณcartao quando a forma for Mix de Pagamento                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220MxCrt(nVlr)
Local cCond 		:= ""
Local aParcelas 	:= {}
Local nI			:= 0
Local cAux			:= ""
Local cPrTpNat		:= getNewPar("MV_ADMPRE",'CAR|BOL|MENSALIDAD')
Local cPref			:= ""
Local cNumTit		:= "000000001"
Local cParcela		:= "01"
Local nPercAdm		:= Posicione("SAE",1,xFilial('SAE')+cCodAdm,'AE_TAXA')
Local cDiaVenc		:= iif(empty(alltrim(Posicione("SAE",1,xFilial('SAE')+cCodAdm,'AE_VENCTO'))),"05",alltrim(Posicione("SAE",1,xFilial('SAE')+cCodAdm,'AE_VENCTO')))
Local cDtVenc		:= dtos(ctod(cDiaVenc + "/" + substr(dtos(dDataBase),5,2) + "/" + substr(dtos(dDataBase),1,4)))
Local nVlrCbr       := 0
Local nAmbTop		:= 0
Local nAmbClassis	:= 0
Local aRet 			:= {}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณColeta o Prefixo dos titulos a gerarณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nI := 1 to len(cPrTpNat)
	if substr(cPrTpNat,nI,1) != "|"
		cAux += substr(cPrTpNat,nI,1)	
	else
		cPref := cAux
		exit
	endif
Next nI

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณColeta a condicao de pagamentoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cCondicao 	:= iif(Empty(SE4->E4_CODIGO),cCondicao,SE4->E4_CODIGO)
cCond 		:= alltrim(Posicione('SE4',1,xFilial('SE4')+cCondicao,'E4_COND'))

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSepara as parcelas no array aParcelasณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nI := 1 to len(cCond)
	if substr(cCond,nI,1) != "," .and. nI < len(cCond)
		cAux += substr(cCond,nI,1)
	else
		aAdd(aParcelas,{cAux,,})
		cAux := ""	
	endif
Next nI

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSubtrai o percentual da administradora de cartao das parcelas a receberณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nVlrCbr := nVlr/len(aParcelas) 
nVlrCbr := nVlrCbr - (nVlrCbr * nPercAdm / 100)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณElabora o numero do tituloณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If GetNewPar("MV_RMCLASS",.F.)
	if _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)	
		//Alterna o TOP para o ambiente do CLASSIS.NET (RM)
		TCSetConn( nAmbCLASSIS )
		//Busca o proximo IdLan
		cNumTit := alltrim(str(ClsNxtIdLa(nAmbTop,nAmbClassis)))
		//Ajuste Zeros a Esquerda
		cNumTit := Replicate("0",TamSx3("E1_NUM")[1] - len(cNumTit)) + cNumTit
		//Alterna o TOP para o ambiente do Protheus
		TCSetConn(nAmbTOP)
		//Finaliza a conexao com o ambiente Corpore
		TcUnLink(nAmbClassis)
	endif
else
	cNumTit := GetSxeNum("SE1","E1_NUM")
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPara cada parcela, gera uma linha na gridณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nI := 1 to len(aParcelas)
	//Calcula a Data de Vencimento
	cDtVenc	:= dtos(stod(cDtVenc)+30)
	cDtVenc := substr(cDtVenc,1,6) + cDiaVenc
    
	//Adiciona na grid
	aAdd(aRet,{cPref,cNumTit,cParcela,stod(cDtVenc),nVlrCbr,.F.})
	
	if GetNewPar("MV_RMCLASS",.F.)
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณBusca o codigo de titulo de dentro da GAUTOINCณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู		
		if _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)
			//Alterna o TOP para o ambiente do CLASSIS.NET (RM)
			TCSetConn( nAmbCLASSIS )
			//Busca o proximo IdLan
			cNumTit := alltrim(str(ClsNxtIdLa(nAmbTop,nAmbClassis)))
			//Ajuste Zeros a Esquerda
			cNumTit := Replicate("0",TamSx3("E1_NUM")[1] - len(cNumTit)) + cNumTit
			//Alterna o TOP para o ambiente do Protheus
			TCSetConn(nAmbTOP)
			//Finaliza a conexao com o ambiente Corpore
			TcUnLink(nAmbClassis)
		endif
	else
		cNumTit := Soma1(cNumTit)		
	endif	
Next nI

Return aRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220ChP  บAutor  ณCesar A. Bianchi    บ Data ณ  24/06/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida se a data do cheque esta dentro do periodo maximo de บฑฑ
ฑฑบ          ณcheque-Pre que o operador pode receber                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function Fn220ChP()
Local lRet  := .T.
Local nLim  := 0
Local dData := M->EF_VENCTO

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se possui a update de Caixa-Tesouraria aplicadoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If FunName() == "FINA220"

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณObtem qual o limite de dias de chque-pre do operadorณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea('FID')
	FID->(dbSetOrder(1))	
	If FID->(dbSeek(xFilial('FID')+__cUserID))	
		If FID->FID_CHEQP == '1'
		 	nLim := FID->FID_QTDCHQ
		EndIF
	EndIf
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica se a data digitada excede o limite do usuarioณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if dData > Date() + nLim
		lRet := .F.
		if Aviso(STR0198,STR0197 + STR0176,{STR0174,STR0175}) == 1 //"A Quantidade de dias deste cheque-pr้ excede o limite concedido ao operador. "
		 	if Fn220Super()
		 		lRet := .T.
		 	EndIf
		EndIF
	endif
Endif

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220EnbKyบAutor  ณCesar A. Bianchi    บ Data ณ  15/07/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณHabilita os atalhos do teclado quando uma rotina secundari  บฑฑ
ฑฑบ          ณa eh chamada. 						                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function Fn220EnbKy()
Local cMV_FINFPGT := GetNewPar("MV_FINFPGT","1|2|3|4|5|6|")	//Variavel com as formas de pagamento utilizados pela rotina

//Apaga o que veio de outras rotinas
Fn220DsbKy()

if GetNewPar("MV_RMCLASS",.F.)
	SetKey(VK_F5,{|| Fn220Ra() })
EndIf

if '6' $ cMV_FINFPGT
	SetKey(VK_F6,{|| F220MixDlg() })
endif

if '2' $ cMV_FINFPGT
	SetKey(VK_F7,{|| Fn220CChq() })
endif

SetKey(VK_F8,{|| Fn220Leg() })  

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220DsbKyบAutor  ณCesar A. Bianchi    บ Data ณ  15/07/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณDesabilita os atalhos do teclado quando uma rotina secundariบฑฑ
ฑฑบ          ณa eh chamada. 						                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function Fn220DsbKy()

SetKEY(VK_F5,{||})  //Desabilita item
AppSetKey(VK_F5,,)  //Limpa StatusBar 

SetKEY(VK_F6,{||})
AppSetKey(VK_F6,,) 

SetKEY(VK_F7,{||})
AppSetKey(VK_F7,,) 

SetKEY(VK_F8,{||})
AppSetKey(VK_F8,,) 

SetKEY(VK_F12,{||})
AppSetKey(VK_F12,,) 

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220ImpstบAutor  ณCesar A. Bianchi    บ Data ณ  22/07/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se um titulo passado como parametro pois titulos fiบฑฑ
ฑฑบ          ณlhos de importo (PIS, COFINS, CSLL, etc)                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Fn220Impst(cPrefixo,cNum,cParc,cTipo,cCliente,cLoja)
Local aArea		:= getArea()
Local cQuery 	:= ""
Local lRet		:= .F.

cQuery := " SELECT COUNT(*) TOTAL FROM " + retsqlname('SE1') + " SE1 "
cQuery += " WHERE SE1.E1_FILIAL = '" + xFilial('SE1') + "'"
cQuery += " 	AND SE1.E1_PREFIXO = '" + cPrefixo + "'"
cQuery += " 	AND SE1.E1_NUM = '" + cNum + "'"
cQuery += " 	AND SE1.E1_PARCELA = '" + cParc + "'"
cQuery += " 	AND SE1.E1_TIPO <> '" + cTipo + "'"
cQuery += " 	AND SE1.E1_CLIENTE = '" + cCliente + "'"
cQuery += " 	AND SE1.E1_LOJA = '" + cLoja + "'"
cQuery += " 	AND SE1.E1_TIPO IN ('PIS','COF','CSL','INS','IRF','ISS','FB-','FC-','IR-','IN-','IS-','PI-','CF-','CS-','FU-','FE-','IR-','IN-','CF-','CS-','PI-','PR-') "
cQuery += " 	AND SE1.D_E_L_E_T_ = ' ' "
iif(Select('TMP')>0,TMP->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TMP", .F., .T.)
lRet := TMP->TOTAL > 0 
TMP->(dbCloseArea())

RestArea(aArea)
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFn220Conv บAutor  ณCesar A. Bianchi    บ Data ณ  23/07/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณConverte um valor em uma moeda X na moeda corrente. (MOEDA1)บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811/912 - Integracao Protheus x Classis .NET             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function Fn220Conv(nVlrOri,nMoeda,nTxContra)
Local nVlrConv  := 0
Default nTxContra := 0

nVlrConv := xMoeda(nVlrOri,nMoeda,1,dDataBase,,nTxContra)

Return nVlrConv
