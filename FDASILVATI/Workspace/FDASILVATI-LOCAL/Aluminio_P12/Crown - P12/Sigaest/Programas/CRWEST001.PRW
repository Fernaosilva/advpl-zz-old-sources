#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³CRWEST001 ³AUTOR: ³Marcos Cesar           ³DATA: ³ 25/02/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Browser da rotina de Importa‡„o de dados do DRUMMER.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos - CROWN Embalagens                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcos Cesar   ³04/08/06³Prever filias, Aracaju.                       ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcos Cesar   ³19/10/06³Empresa CEA.       		                      ³±± 
±±³ Katia (JMJ)   ³13/06/08³ Alterada a variavel cusuario p/cusername,    Ù±±
±±                ³        ³ devido a conversao para o P10.               Ù±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 

USER FUNCTION CRWEST001()

//Declaracao da variaveis utilizadas no programa
SetPrvt("_cAlias,_nOrder,_nRecno,_nRecFil,aRotina,cCadastro,nOpc,_lGravouSC2,_cNumOP")

//Armazena configuracao atual
_cAlias  := Alias()
_nOrder  := IndexOrd()
_nRecno  := Recno()                                                 

_bImporta := { || MsAguarde({|| CRWEST002() },"Aguarde","Este processamento poderá levar alguns minutos...") }  
cCadastro := "INTERFACE MICROSIGA x DRUMMER"
// Monta arrays                                              
aRotina := {; 
           { "Pesquisar"  , "AxPesqui"         , 0 , 1 },;
           { "Visualizar" , "AxVisual"         , 0 , 2 },; 
           { "Importar"   , "EVAL(_bImporta) " , 0 , 3 }}   

DbSelectArea("ZZ3")
DbOrderNickName("SIGAXDRUM")
DBGOTOP()

MBROWSE(06,01,22,75,"ZZ3")

//Chama Funcao para gerar as Ops Intermediarias/Empenhos pois no Protheus 11 nao funciona mais o AUTEXPLODE
U_GeraEmpOP(.F.)

//Retorna configuracao anterior
DbSelectArea(_cAlias)
DbSetOrder(_nOrder)
DbGoTo(_nRecno)

Return                     


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³CRWEST002 ³AUTOR: ³Marcos Cesar           ³DATA: ³ 25/02/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Rotina de Importa‡„o de dados do DRUMMER, validar… ou n„o  ³±±
±±³          ³ a continua‡„o da importa‡„o das Ordens de Produ‡„o         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos - CROWN Embalagens                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 

STATIC FUNCTION CRWEST002()                                 
//Valida continuacao ou nao da importacao.
If MsgYesNo(CHR(13)+CHR(10)+"- Esta rotina tem como função importar OPs do DRUMMER, ou seja, irá importar OPs gerênciadas "+;
            "pelo DRUMMER para o MICROSIGA."+CHR(13)+CHR(10)+CHR(13)+CHR(10)+CHR(13)+CHR(10)+; 
			"ATENÇÃO!"+CHR(13)+CHR(10)+;
            "- As OP's Prevista geradas pelo Drummer e não firmadas pelo Microsiga serão apagadas. "+CHR(13)+CHR(10)+CHR(13)+CHR(10)+CHR(13)+CHR(10)+;
            "INICIAR IMPORTAÇÃO ? ","INTERFACE DRUMMER x MICROSIGA")
            *
  MsAguarde({|| FilEst001() },"Aguarde","Este processamento poderá levar alguns minutos...")            
Endif
*
Return .t.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³FILEST001 ³AUTOR: ³Marcos Cesar           ³DATA: ³ 26/02/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Fun‡„o para consistencias dos registros a importar.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ CRWEST001 - Interface DRUMMER x MICROSIGA                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

STATIC FUNCTION FilEst001()
*
DbSelectArea("ZZ3")
DbOrderNickName("SIGAXDRUM")
DbSeek(xFilial("ZZ3"))
If EOF()
  MsgStop("Não há registros a serem importados.")   
  Return .t.
Endif 
*
MsgRun("Apagando Ordens de Produção Previstas...",,{|| CRWPREVDRU() })
*       
DbSelectArea("ZZ3")
DbOrderNickName("SIGAXDRUM")
DbSeek(xFilial("ZZ3"))
While !EOF() .AND. ZZ3->ZZ3_FILIAL = xFilial("ZZ3")
  *
  DbSelectArea("SC2")
  DbSetOrder(6)
  If !DbSeek(xFilial("SC2")+ ZZ3->ZZ3_NUM + ZZ3->ZZ3_ITEM + ZZ3->ZZ3_SEQUEN + ZZ3->ZZ3_PRODUT)  // Se OP ainda nao foi importada.
    DbSelectArea("SB1")                                                                           
    DbSetOrder(1)
    If DbSeek(xFilial("SB1") + ZZ3->ZZ3_PRODUT)   //Verifica a existencia do Produto.
      If SB1->B1_MSBLQL = "1"                     //Verifica se produto esta bloqueado. 1=SIM. 
        MsgBox("OP Número: "+ALLTRIM(ZZ3->ZZ3_NUM)+" está com o Produto com status de Bloqueado. Produto: "+ALLTRIM(ZZ3->ZZ3_PRODUT),"ATENÇÃO")      
      ElseIf SB1->B1_CRWOBSO = "S"                //Verifica se produto esta Obsoleto.
        MsgBox("OP Número: "+ALLTRIM(ZZ3->ZZ3_NUM)+" está com o Produto com status de Obsoleto. Produto: "+ALLTRIM(ZZ3->ZZ3_PRODUT),"ATENÇÃO")              
      Else
        _lGravouSC2 := .F.
        _cNumOP     := GetSX8Num("SC2","C2_NUM")
        *
        MsgRun("Gerando Ordem de Produção Prevista...",,{|| CRWGERASC2() })  // Incluir
        *
        If _lGravouSC2    // Se Gravou SC2.
          DbSelectArea("ZZ3")
          DbOrderNickName("SIGAXDRUM")
          RecLock("ZZ3",.F.)
          ZZ3->ZZ3_NUM := _cNumOP
          DbDelete() 
          MsUnLock()        
        Endif          
      Endif  
    Else
      MsgBox("OP Número: "+ALLTRIM(ZZ3->ZZ3_NUM)+" não consta o cadastro deste Produto: "+ALLTRIM(ZZ3->ZZ3_PRODUT),"ATENÇÃO")   
    Endif
  Else  // Se OP ja foi importada, verifica se foi reprogramada.
    If ZZ3->ZZ3_DATPRI <> SC2->C2_DATPRI .OR. ZZ3->ZZ3_DATPRF <> SC2->C2_DATPRF
      RecLock("SC2",.F.)
      SC2->C2_DATPRI := ZZ3->ZZ3_DATPRI
      SC2->C2_DATPRF := ZZ3->ZZ3_DATPRF
      MsUnLock()            
      *
      DbSelectArea("ZZ3")
      DbOrderNickName("SIGAXDRUM")
      RecLock("ZZ3",.F.)
      ZZ3->ZZ3_TPOP := "L"     // Grava "L" no arquivo de Inteface Drummer x Microsiga, para validacao do Drummer.
      MsUnLock()        
      *
    Endif  
    *
    DbSelectArea("ZZ3")
    DbOrderNickName("SIGAXDRUM")
    RecLock("ZZ3",.F.)
    DbDelete() 
    MsUnLock()     
    *
  Endif  
  *
  DbSelectArea("ZZ3")
  DbOrderNickName("SIGAXDRUM")
  DBSKIP()
  *
End
*
Return .t.    


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³CRWPREVDRU³AUTOR: ³Marcos Cesar           ³DATA: ³ 13/03/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Fun‡„o para apagar OP's previstas gerads pelo Drummer      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ CRWEST001 - Interface DRUMMER x MICROSIGA                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

STATIC FUNCTION CRWPREVDRU()
*
DbSelectArea("SC2")
DbOrderNickName("DRUMMER")
If DbSeek(xFilial("SC2") + "P" + "S")  //Se existe OP prevista. "P" OP prevista - "S" se foi gerado no Drummer
  While !EOF() .AND. SC2->C2_FILIAL = xFilial("SC2") .AND. SC2->C2_TPOP = "P" .AND. SC2->C2_DRUMMER = "S"
    *
    MsgRun("Apagando Ordem de Produção prevista No. "+ SC2->C2_NUM +" ...",,{|| CRWDELSC2() })  
    *
    DbSelectArea("SC2")
    DbOrderNickName("DRUMMER")
    DBSKIP()
  End
Endif  
*
Return .t.
                        
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³CRWGERASC2³AUTOR: ³Marcos Cesar           ³DATA: ³ 27/02/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Fun‡„o para incluir as OPs no SC2 via rotina automatica.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ CRWEST001 - Interface DRUMMER x MICROSIGA                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Katia Bugov(JMJ)10/11/06³Utilizada a funcao para considerar fuso hora  ³±±
±±³               ³        ³rio em Manaus.                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION CRWGERASC2()
*
Local _aOrdProd := {}                                    
Local _dDtOP    := ctod('  /  /  ')
*
Begin Transaction 

  lMsErroAuto := .F.      
  
  *--------------------------------------------------------------* 
  *  Alterado por Katia Bugov - 10/11/2006                              *
  *--------------------------------------------------------------*
  _dDtOP    := u_Retdata()
  
  _aOrdProd := {;
  			   {"C2_FILIAL"   , xFilial("SC2")           	, NIL },;	
               {"C2_NUM"      , _cNumOP         			, NIL },;               
               {"C2_ITEM"     , ZZ3->ZZ3_ITEM    		 	, NIL },;
	           {"C2_SEQUEN"   , ZZ3->ZZ3_SEQUEN  			, NIL },;
	           {"C2_PRODUTO"  , ZZ3->ZZ3_PRODUT  			, NIL },;
	           {"C2_LOCAL"    , SB1->B1_LOCPAD   			, NIL },;
	           {"C2_CLINHA"   , ZZ3->ZZ3_CLINHA  			, NIL },;
	           {"C2_CTURNO"   , "A"              			, NIL },;
	           {"C2_QUANT"    , ZZ3->ZZ3_QUANT   			, NIL },;
	           {"C2_UM"       , SB1->B1_UM       			, NIL },;
	           {"C2_DATPRI"   , ZZ3->ZZ3_DATPRI  			, NIL },;
	           {"C2_DATPRF"   , ZZ3->ZZ3_DATPRF  			, NIL },;
	           {"C2_EMISSAO"  , _dDtOP          			, NIL },;
	           {"C2_TPOP"     , ZZ3->ZZ3_TPOP    			, NIL },;	           
	           {"C2_REVISAO"  , "001"            			, NIL },;
	           {"C2_CRWTM"    , "001"            			, NIL },;
	           {"C2_DRUMMER"  , "S"              			, NIL }}//,;
	           //{"AUTEXPLODE"  , "S"              			, NIL } }
  MsgRun("Gerando Ordem de Produção Prevista No. "+ _cNumOp +"...",,{|| MSExecAuto({|x,y| Mata650(x,y)},_aOrdProd,3) })
  
  *--------------------------------------------------------------*

  *	
  If lMsErroAuto
    cFileLog := ""
    cPath    := ""
    *			
    AutoGrLog("INICIANDO O LOG")
    AutoGrLog("---------------")
    AutoGrLog("DATABASE...........: "+Dtoc(dDataBase))
    AutoGrLog("DATA...............: "+Dtoc(MsDate()))
    AutoGrLog("HORA...............: "+Time())
    AutoGrLog("ENVIRONMENT........: "+GetEnvServer())
    AutoGrLog("PATCH..............: "+GetSrvProfString("Startpath",""))
    AutoGrLog("ROOT...............: "+GetSrvProfString("SourcePath",""))
    AutoGrLog("VERSÃO.............: "+GetVersao())
    AutoGrLog("MÓDULO.............: "+"SIGA"+cModulo)
    AutoGrLog("EMPRESA / FILIAL...: "+SM0->M0_CODIGO+"/"+SM0->M0_CODFIL)
    AutoGrLog("NOME EMPRESA.......: "+Capital(Trim(SM0->M0_NOME)))
    AutoGrLog("NOME FILIAL........: "+Capital(Trim(SM0->M0_FILIAL)))
    AutoGrLog("USUÁRIO............: "+Alltrim(cUserName))
    *		
    cFileLog := NomeAutoLog()
    If cFileLog <> ""  
  	  MostraErro(cPath,cFileLog)
    Endif
    *
    DisarmTransaction()
    break
    *
  ELSE                
   _lGravouSC2 := .T.  //Se gravou SC2      
  EndIf
End Transaction                               
*
Return .t.  



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³CRWDELSC2 ³AUTOR: ³Marcos Cesar           ³DATA: ³ 13/03/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Fun‡„o para apagar as OPs Previstas no SC2.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ CRWEST001 - Interface DRUMMER x MICROSIGA                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION CRWDELSC2()
*
DbSelectArea("SB2")
DbSetOrder(1)
If !DbSeek(xFilial("SB2") + SC2->C2_PRODUTO + SC2->C2_LOCAL)
  CriaSB2(SC2->C2_PRODUTO,SC2->C2_LOCAL)
  MsUnlock()
EndIf
*
GravaB2Pre("-",SC2->C2_QUANT,SC2->C2_TPOP,SC2->C2_QTSEGUM)
*
DbSelectArea("SC2")       
DbOrderNickName("DRUMMER")
*
RecLock("SC2",.F.)
dbDelete()
MsUnLock()
* 
Return .t.  