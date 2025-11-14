#include "SIGAWIN.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "RWMAKE.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "protheus.ch"
#include "topconn.ch"  
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ALUFAT28  ³AUTOR: ³Luiz Cesar		        ³DATA: ³ 08/03/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Estorno de Sucata									      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos - Crown Tampas                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luiz Cesar    |14/08/08| Geracao de movimentos no SD3 e SDB           ³±±
±±³ Luiz Cesar    |14/10/08| Correcao do tamanho da pergunta	          ³±±
±±³ Luiz Cesar    |14/10/08| Correcao do tamanho da Nota	 	          ³±±
±±³ Allan Bonfim  |04/10/10| Não duplicar PBF no estorno - Chamado 204977 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³31/05/12³Projeto Protheus 11 - Substituicao do SetOrder³±±
±±³               ³        ³por Nickname                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Cristiane      ³22/02/13³chamado 253711 - Pegar todos locais.          ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³10/11/14³ Chamado 308848 - Melhorias na validação de   ³±±
±±³               ³        ³ consistencias das informações.               ³±±
±±³Alex Borges    ³17/11/14³ Chamado 308848 - Problema no estorno de proc.³±±
±±³               ³        ³ que possui mais de uma etiqueta.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³03/07/17³ Chamado 362811 - Ajuste Layout Protheus 12   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  

User function ALUFAT29()

Local oDlg
Private _lTemRet   :=.f.
Private _lTemSuc   :=.f.
Private lInverte   := .F.
Private cArqTrb3   := CriaTrab(NIL,.F.)

Private cArq       := CriaTrab(NIL,.F.)
Private _nOpca	   := 0
Private _aButton   := {}
Private nUsado	   := 0
Private _cMarca    := Getmark()
Private _nItens    :=0
Private aSize  	   := MsAdvSize(,.F.,400)
Private aObjects   := { { 50, 25, .T., .F. } , { 250, 900, .T., .T. }}
Private aInfo      := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
Private aPosObj    := MsObjSize( aInfo, aObjects, .T. )
Private _aCores    := {{'PB6_TIPOMV = "SUC"', 'BR_VERDE' }}
Private cMarca	   := GetMark()
// LUIZ CESAR - 14/10/2008 - Correcao Pergunta do Relatorio
Private cPerg      := "ALUFAT29SC"

aadd(_aButton , {"BAR",{ || _fLegFech()}, "Legenda"} )

// LUIZ CESAR - 14/10/2008 - Correcao Tamanho da Nota Fiscal

Private _acampos	:= {	 {"PB6_OK"        ,"C",02,0 },;
{"PB6_FILIAL" ,"C",02,0 },;
{"PB6_TIPOMV" ,"C",03,0 },;
{"PB6_CODONS" ,"C",08,0 },;
{"PB6_NFRETS"  ,"C",09,0 },;
{"PB6_SERETS" ,"C",03,0 }}

Private _acampos2 := {	 {"PB6_OK",,"Ok",""},;
{"PB6_CODONS" ,,"On Site","@X",""},;
{"PB6_NFRETS"  ,,"Nf Ret.Suc.","@X",""},;
{"PB6_SERETS" ,,"Ser.Ret.Suc.","@X",""}}

/* Luiz Cesar - 05/08/2008 - Acrescimo de Pergunta para filtro
*/ 					
VldPerg()

if !pergunte(cPerg,.T.)
   Return
endif

_cNotai  := MV_PAR01
_cNotaf  := MV_PAR02
_cCodons := MV_PAR03

While .t.
  CrwFFil3()
  define msDialog oDlg title 'Estorno' from 00,00 to 480,980 pixel


  _cChave  := "PB6_CODONS+PB6_NFRETS+PB6_SERETS"
  dbcreate(cArqTrb3,_aCampos)
  dbUseArea(.T.,,cArqTrb3,"TFAT",.F.,.F.)

  IndRegua("TFAT",CriaTrab(NIL,.F.),_cChave,,,"Indexando Bancos")

  PB6->(dbgotop())
  while PB6->(!eof())
    DbSelectArea("TFAT")
    
    IF !Empty(PB6->PB6_NFRETS) .and. !TFAT->(dbseek(PB6->PB6_CODONS+PB6->PB6_NFRETS+PB6->PB6_SERETS))

       IF TFAT->(RecLock("TFAT",.T.))
	      TFAT->PB6_TIPOMV := PB6->PB6_TIPOMV
	      TFAT->PB6_CODONS := PB6->PB6_CODONS
	      TFAT->PB6_NFRETS := PB6->PB6_NFRETS
	      TFAT->PB6_SERETS := PB6->PB6_SERETS

	      TFAT->(MsUnlock())
	   Endif
	
	ENDIF

    DbSelectArea("PB6")
	PB6->(dbskip())
	
  Enddo
  TFAT->(DbGotop())
  oMark:=MsSelect():New("TFAT","PB6_OK","",_aCampos2,lInverte,@cMarca,{035, 005, 200, 498},,,,,_aCores)
  oMark:bMark:= {|| FECHMark(_cMarca)}
  oMark:oBrowse:bAllMark := {||RdMarkAll("TFAT", oMark, cMarca,"PB6_OK")}
  oMark:oBrowse:lhasMark = .T.
  oMark:oBrowse:lCanAllmark := .F.

 _nOpca    := 0

 ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||iif(VldTela(),(_nOpca:=1,oDlg:End()),oDlg:refresh())},{||(_nOpca:=2, oDlg:End())},,_aButton)

 If _nOpca == 1 // Se confirmado o processamento
   If _nItens<>0  
   U_fAltdBase(.t.)
   Processa({|| _fCRWPROC3()},"Aguarde ...")
   U_fAltdBase(.f.)
   _nItens:=0
   Endif

 EndIf

 If SELECT("TFAT")<>0
	TFAT->(dbclosearea())
 EndIf
 If _nOpca == 2 // Saida
    Exit
 EndIf

End

dbSelectArea("PB6")
RetIndex("PB6")
dbSetOrder(1)
Ferase(cArqTrb3+OrdBagExt())

Return

Static Function _fCRWPROC3()

  TFAT->(DbGotop())
  While TFAT->(!Eof())
    If !Empty(TFAT->PB6_OK)

        Begin transaction          
             //eNEDepf(TFAT->PB6_NFRETS,TFAT->PB6_SERETS,Substr(TFAT->PB6_CODONS,1,6),SubStr(TFAT->PB6_CODONS,7,2)) //Alex Borges - 10/11/2014 - Chamado 308848
             If eNEDepf(TFAT->PB6_NFRETS,TFAT->PB6_SERETS,Substr(TFAT->PB6_CODONS,1,6),SubStr(TFAT->PB6_CODONS,7,2))
             
		       		/*PB6->(dbsetorder(6))
		            PB6->(dbseek(xFilial("PB6")+TFAT->PB6_CODONS+TFAT->PB6_NFRETS+TFAT->PB6_SERETS))
			        
			        While !PB6->(eof()) .AND. TFAT->PB6_CODONS=PB6->PB6_CODONS .AND. TFAT->PB6_NFRETS=PB6->PB6_NFRETS ;
		                                  .AND. TFAT->PB6_SERETS=PB6->PB6_SERETS 
		            
		            	if PB6->(Reclock("PB6",.F.))
		                    PB6->PB6_NFRETS := " "
		                    PB6->PB6_SERETS := " "
		                    PB6->(MsUnlock())
						Endif    
		            	
		            	*--------------------------------------------------------------* 
						*  Alterado por Allan Bonfim - 04/10/2010                              *
						*--------------------------------------------------------------* 
						dbSelectArea("PBF")
						If !PBF->(dbseek(xFilial("PBF")+PB6->PB6_CODONS+PB6->PB6_PRCSUC+"SUC"))
			                 if PBF->(Reclock("PBF",.T.))
			                    PBF->PBF_FILIAL := PB6->PB6_FILIAL
			                    PBF->PBF_CODONS := PB6->PB6_CODONS
			                    PBF->PBF_CODETI := PB6->PB6_CODETI
			                    PBF->PBF_CODPRO := PB6->PB6_CODPRO
			                    PBF->PBF_QUANT  := PB6->PB6_QUANT
			                    PBF->PBF_TIPOMV := "SUC"
			                    PBF->PBF_PROC   := PB6->PB6_PRCSUC
			                    PBF->(MsUnlock())
			                 endif                                        
						EndIf	   
						*--------------------------------------------------------------*
		             //PB6->(dbskip())
		            
		            INICIO - Alex Borges - 10/11/2014 - Chamado 308848
		            O Trecho acima não estava fazendo estornos para processos de sucata com mais de uma etiqueta.
			        Por isso que foi alterado para Query. */
			        
			        //Busca todas as etiquetas do processo
			        cQry := " SELECT R_E_C_N_O_ "
					cQry += "   FROM "+ RetSqlName("PB6")+" "
					cQry += "  WHERE PB6_FILIAL = '"+xFilial("PB6")+"' "
					cQry += "    AND PB6_CODONS = '"+TFAT->PB6_CODONS+"' "
					cQry += "    AND PB6_NFRETS = '"+TFAT->PB6_NFRETS+"' "
					cQry += "    AND PB6_SERETS = '"+TFAT->PB6_SERETS+"' "
					cQry += "    AND D_E_L_E_T_ <> '*' "
	    
		            cQry  := ChangeQuery(cQry)
					DbUseArea( .T., "TopConn", TCGenQry(,,cQry), "TRBPB6", .F., .F. )

					Do While TRBPB6->(!Eof()) 
		                dbSelectArea("PB6")
		                DbGoTo(TRBPB6->R_E_C_N_O_)
		                
		                //Limpa a numeração da Nota fiscal de Sucata   
						if PB6->(Reclock("PB6",.F.))
		                    PB6->PB6_NFRETS := " "
		                    PB6->PB6_SERETS := " "
		                    PB6->(MsUnlock())
						Endif                     
						
						//Gera novamente o processo de faturamento de sucata novamente
						if PBF->(Reclock("PBF",.T.))
		                    PBF->PBF_FILIAL := PB6->PB6_FILIAL
		                    PBF->PBF_CODONS := PB6->PB6_CODONS
		                    PBF->PBF_CODETI := PB6->PB6_CODETI
		                    PBF->PBF_CODPRO := PB6->PB6_CODPRO
		                    PBF->PBF_QUANT  := PB6->PB6_QUANT
		                    PBF->PBF_TIPOMV := "SUC"
		                    PBF->PBF_PROC   := PB6->PB6_PRCSUC
		                    PBF->(MsUnlock())
		                endif           
		                TRBPB6->(dbskip())  
		            endDo
		            TRBPB6->(dbCloseArea())
		            //FIM - Alex Borges - 10/11/2014 - Chamado 308848
             Else
             	DisarmTransaction()
             EndIf
        End Transaction

    Endif 
    TFAT->(DbSkip())
    
  End

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ RCrwEFil ³ Autor ³ Antonio Domingos      ³ Data ³ 01/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inverter a marca para todos regitros marcados/desmarcados. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ bAllMark:={|| RdMarkAll(cAlias, oMark, cMarca, cCpoMark)}  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias := Alias do arquivo utilizado no RDMarkBrow.        ³±±
±±³          ³ oMark  := Objeto RDMarkBrowse.                             ³±±
±±³          ³ cMarca := cMarca ( cMarca:=GetMark() ).                    ³±±
±±³          ³ cCpoMark := Campo de controle ex: E1_OK.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ oMark:oBrowse:bAllMark                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Crown                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CrwFFil3()
Local _cFilter1
DbSelectArea("PBA")
DbSetOrder(1)
dbSelectArea("PB6")
_cFilter1 := ' !Empty(PB6_NFRETS)  .and. PB6_FILIAL==xFilial("PB6") .and. '
_cFilter1 += 'PB6_NFRETS >="'+_cNotai+'" .and. PB6_NFRETS <="'+_cNotaf+'" .AND. '
_cFilter1 += 'PB6_CODONS="' + _ccodons+'" '


dbSelectarea("PB6")
Retindex("PB6")
_cArq	  := CriaTrab(NIL,.f.)
_cKey     := IndexKey()
_nIndex   :=  RetIndex("PB6")
IndRegua("PB6",_cArq,_cKey,,_cFilter1,"Selecionando Registros...")
_nIndex  := RetIndex("PB6")
DbSetOrder(_nIndex+1)
DbGotop()

DlgRefresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FECHMark  ºAutor  ³Antonio Domingos    º Data ³  01/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Marca ou desmarca as FECHuetas de selecao                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FECHMark(cMarca)
    
// Desmarca o registro ja marcado

If !Empty(TFAT->PB6_OK)
   _lMarcart:=.f.
   _nItens++
    IsMark("PB6_OK",cMarca,lInverte)   
Else
   _lMarcart:=.t.
   _nItens--
Endif
Return( .F. )


Static Function _fLegFech()

BrwLegenda("Estorno","legenda",{{"BR_VERDE","SUCATA"}})
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VldTela   ºAutor  ³Antonio Domingos    º Data ³  01/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida a tela toda na Transferencia de FECHueta            º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
static function VldTela()
local _lRet := .T.


If  _nItens<=0
	MsgStop("Não há itens marcados!!","ATENÇÃO!!!")
	_lRet:=.f.
EndIf
If _lRet
		If MsgYesNo("CONFIRMA ?","AVISO")
		ELSE
        _lRet:=.F.
		ENDIF

Endif
return(_lRet)


Static Function eNEDepf(_cNota,_cSerie,_cFornec,_cLoja)

// Nota de entrada
Local aCab  :={}
Local aItens:={}
lMsErroAuto := .f.
lMsHelpAuto := .t.
lRet        := .T. //Alex Borges - 10/11/2014 - Chamado 308848

DbSelectArea("SF1")
DbSetOrder(1)
If DbSeek(xFilial("SF1")+_cNota+_cSerie+_cFornec+_cLoja)

/* Luiz Cesar - 14/08/2008 - Geracao de movimentos no SD3 e SDB
*/

	//Estor_Internos() //Alex Borges - 10/11/2014 - Chamado 308848
 	If Estor_Internos() 
	    IncProc("Estornando Nota Fiscal de Entrada...")
		aCab := {	{"F1_TIPO"		,SF1->F1_TIPO			,NIL},;
		 			{"F1_FORMUL"	,SF1->F1_FORMUL		 	,NIL},;
					{"F1_DOC"		,SF1->F1_DOC 			,NIL},;
					{"F1_SERIE"		,SF1->F1_SERIE			,NIL},;
					{"F1_FORNECE"	,SF1->F1_FORNECE   		,NIL},;
					{"F1_LOJA"	    ,SF1->F1_LOJA     		,NIL}}
	 	DbSelectArea("SD1")
	   	DbSetOrder(1)
	   	If DbSeek(xFilial("SD1")+_cNota+_cSerie+_cFornec+_cLoja)
	    	While !Eof() .and. SD1->D1_FILIAL = xFilial("SD1") .and. ;
	      	SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA=SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA
			  	aItens :={{	{"D1_COD"	,SD1->D1_COD		,NIL},;
				 			{"D1_PEDIDO",SD1->D1_PEDIDO	    ,NIL},;
							{"D1_ITEMPC",SD1->D1_ITEMPC	    ,NIL},;
							{"D1_LOCAL"	,SD1->D1_LOCAL		,NIL},;
							{"D1_UM"	,SD1->D1_UM     	,NIL},;
							{"D1_QUANT"	,SD1->D1_QUANT 	    ,NIL},;
							{"D1_VUNIT"	,SD1->D1_VUNIT 	    ,NIL},;
							{"D1_TOTAL"	,SD1->D1_TOTAL		,NIL}}}
							//DbSkip()// Alex Borges 10/11/2014 - Chamado 308848
							SD1->(DbSkip())
			EndDo			
		Endif
	   
		lMsErroAuto := .f.
	   	MSExecAuto({|x,y,z| MATA103(x,y,z)},aCab,aItens,5,,) 
	   
	   	If lMsErroAuto
	   		MostraErro()
			DisarmTransaction()
			//BREAK // Alex Borges 10/11/2014 - Chamado 308848
			Return .F. 
	   	Else
	    	// Alex Borges 10/11/2014 - Chamado 308848 - Verifica se o cabecalho da Nota fiscal foi excluida 
		 	dbSelectArea("SF1")
		 	SF1->(dbSetOrder(1))
			IF SF1->(dbSeek(xFilial("SF1")+_cNota+_cSerie+_cFornec+_cLoja))
			    Alert("Erro no estorno da NF de entrada: "+_cNota+" da Serie "+_cSerie+" verifique.","Aviso",.T.,4000)
				DisarmTransaction()
				Return .F.
			Endif
			//Verifica se os itens da Nota Fiscal foi excluída 
			dbSelectArea("SD1")
			SD1->(dbSetOrder(1))
			IF SD1->(dbSeek(xFilial("SD1")+_cNota+_cSerie+_cFornec+_cLoja))
			   	Alert("Erro no estorno dos itens da NF de entrada: "+_cNota+" da Serie "+_cSerie+" verifique.","Aviso",.T.,4000)     
				DisarmTransaction()
				Return .F.
			Endif
	   	Endif
	EndIf
Else
	Alert("Nota inexistente!!"+_cNota+_cSerie)
	DisarmTransaction()
	Return .F.
Endif		

Return lRet     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³VldPerg    ³ Autor ³Luiz Cesar             ³ Data ³ 12/01/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Inclui Perguntas no SX1                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function VldPerg()

_sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)
//cPerg := PADR(cPerg,6)
aRegs := {}
//
AADD(aRegs,{cPerg,"01","Nota de"             ,"","","mv_ch1","C",06,0,0,"G","","mv_par01",""   ,"" ,"","","",""   ,"","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Nota ate"            ,"","","mv_ch2","C",06,0,0,"G","","mv_par02",""   ,"" ,"","","",""   ,"","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03","Codigo Onsite"       ,"","","mv_ch3","C",08,0,0,"G","","mv_par03",""   ,"" ,"","","",""   ,"","","","","","","","","","","","","","","","","","","",""})

For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next
dbSelectArea(_sAlias)

Return 

Static function Estor_Internos()

Local _aMata := {}
Local _cOrigem := ""

 //* Incluido por Cristiane 22/02/13 *
     
Local _nTam :=0
Local _nTam1:=0
Local _nDif :=0
Local _cLocDFec := ""

IncProc("Estornando Movimento interno...")

SA1->(DbSetOrder(1))
SA1->(DbSeek(xFilial("SA1")+TFAT->PB6_CODONS))
_cLocDFec :=  SA1->A1_DEPFECH

SD1->(dbsetorder(3))
SD1->(dbseek(xfilial("SD1")+dtos(SF1->F1_EMISSAO)+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))

While !SD1->(eof())  .and. SD1->D1_DOC=SF1->F1_DOC .and. SD1->D1_SERIE=SF1->F1_SERIE ;
                      .and. SD1->D1_FORNECE=SF1->F1_FORNECE .and. SD1->D1_LOJA=SF1->F1_LOJA ;
                      .and. SD1->D1_EMISSAO=SF1->F1_EMISSAO

      SB1->(dbsetorder(1))
      SB1->(DbSeek(xFilial("SB1")+SD1->D1_COD))
                  
      IF SB1->B1_LOCALIZ == "S"
         _nTam    := Len(SD3->D3_ORIGEM)       
         _cOrigem := XFILIAL("SD3")+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_ITEM  
                                     
         _nTam1 := len(Alltrim(_cOrigem))
         _nDif  := _nTam - _nTam1
                  
		 SD3->(dbOrderNickName("D3ORIGEM"))         
         SD3->(dbseek(xfilial("SD3")+_cOrigem+space(_nDif)+SD1->D1_COD+_cLocDFec+DTOS(SD1->D1_EMISSAO) )) 
     
         _aMata  :={{"D3_FILIAL"  ,xFilial("SD3"),NIL},;
                    {"D3_DOC"     ,SD3->D3_DOC , NIL},;
                    {"D3_COD"     ,SD3->D3_COD , NIL},;
                    {"INDEX",2,NIL}}

         lMsErroAuto := .F.
         lMSHelpAuto := .T.
	
         MSExecAuto({|x,y|MATA240(x,y)},_aMata, 5)

         If lMsErroAuto
   	        MostraErro()
	        DisarmTransaction()
	        Return .F.
         EndIf

         If lMSErroAuto
	        Return (.F.)
         EndIf
      EndIf      
      SD1->(dbskip())
         
End
                 
Return (.T.)