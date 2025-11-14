#Include 'Protheus.ch'
#Include "Average.ch"
#Include "TOPCONN.CH"

/*
Funcao      : EasyUpd12
Objetivos   : Validação para Update para 12
Autor       : Lucas Raminelli - LRS
Data/Hora   : 03/03/2015
*/
Function EasyUpd12(cRelease,cModulo)
Local cVersao := "P" + Alltrim(SubSTR(cRelease,1,2))
Local cLastRe := SubSTR(cRelease,Rat(".",cRelease)+1)
Local aRelease :={/*"001","002","003","004","005","006","007",*/"014","016","017"}

If aScan(aRelease,cLastRe) > 0
   &('RUP_'+cModulo+'("'+cVersao+'","1","'+cValToChar(aRelease[1])+'","'+cLastRe+'","BRA")')
EndIF

Return

//-------------------------------------------------------------------
/*{Protheus.doc} RUP_[XXX]
Função de compatibilização do release incremental.
Serão chamadas todas as funções compiladas referentes aos módulos cadastrados do Protheus
Será sempre considerado prefixo "RUP_" acrescido do nome padrão do módulo sem o prefixo SIGA.
Ex: para o módulo SIGAEIC criar a função RUP_EIC

@param  cVersion   - Versão do Protheus
@param  cMode      - Modo de execução. 1=Por grupo de empresas / 2=Por grupo de empresas + filial (filial completa)
@param  cRelStart  - Release de partida  Ex: 002
@param  cRelFinish - Release de chegada Ex: 005
@param  cLocaliz   - Localização (país). Ex: BRA

@Author Framework
@since 28/01/2015
@version P12

/* Módulo SIGAEIC */
Function RUP_EIC(cVersion, cMode, cRelStart, cRelFinish, cLocaliz)
Local cRelLoop
Local nRelease:= 0

   If FindFunction("AVUpdate01")

      /* Execução para os releases de partida ao de chegada, inclusive */
	  For nRelease := Val( cRelStart ) to Val( cRelFinish )
         cRelLoop := StrZero( nRelease, 3 )
         If cRelLoop == "003"
            oUpd := AVUpdate01():New()
            oUpd:aChamados := { {EIC,{|o|UPDEIC003(o)}} }//MMM=(EIC,EEC,EDC,EFF,ECO)/M=Modulo(I=EIC,E=EEC,D=EDC,F=EFF,C=ECO)
            oUpd:cTitulo := "Update para o modulo SIGAEIC, Release " + cRelLoop + "."
            oUpd:cDescricao := "Atualizações de dicionário sem impacto em modelo de dados, release " + cRelLoop + "."
            oUpd:Init(,.T.)
         ElseIf cRelLoop == "004"
            oUpd := AVUpdate01():New()         
            oUpd:aChamados  := { {EIC,{|o|UPDEIC004(o)}} }//MMM = (EIC,EEC,EDC,EFF,ECO) / XXX = RELEASE
            oUpd:cTitulo := "Update para o modulo SIGAEIC, Release " + cRelLoop + "."
            oUpd:cDescricao := "Atualizações de dicionário sem impacto em modelo de dados, release " + cRelLoop + "."
            oUpd:Init(,.T.)
		   ElseIF cRelLoop == "005"
            oUpd := AVUpdate01():New()         
            oUpd:aChamados  := { {EIC,{|o|UPDEIC005(o)}} }//MMM = (EIC,EEC,EDC,EFF,ECO) / XXX = RELEASE
            oUpd:cTitulo := "Update para o modulo SIGAEIC, Release " + cRelLoop + "."
            oUpd:cDescricao := "Atualizações de dicionário sem impacto em modelo de dados, release " + cRelLoop + "."
            oUpd:Init(,.T.)
         ElseIF cRelLoop == "006"
            oUpd := AVUpdate01():New()         
            oUpd:aChamados  := { {EIC,{|o|UPDEIC006(o)}} }//MMM = (EIC,EEC,EDC,EFF,ECO) / XXX = RELEASE
            oUpd:cTitulo := "Update para o modulo SIGAEIC, Release " + cRelLoop + "."
            oUpd:cDescricao := "Atualizações de dicionário sem impacto em modelo de dados, release " + cRelLoop + "."
            oUpd:Init(,.T.)
         ElseIF cRelLoop == "007"
            oUpd := AVUpdate01():New()         
            oUpd:aChamados  := { {EIC,{|o|UPDEIC007(o)}} }//MMM = (EIC,EEC,EDC,EFF,ECO) / XXX = RELEASE
            oUpd:cTitulo := "Update para o modulo SIGAEIC, Release " + cRelLoop + "."
            oUpd:cDescricao := "Atualizações de dicionário sem impacto em modelo de dados, release " + cRelLoop + "."
            oUpd:Init(,.T.)
		   ElseIF cRelLoop == "014"
            oUpd := AVUpdate01():New()         
            oUpd:aChamados  := { {EIC,{|o|UPDEIC014(o)}} }
            oUpd:cTitulo := "Update para o modulo SIGAEIC, Release " + cRelLoop + "."
            oUpd:cDescricao := "Atualizações de dicionário sem impacto em modelo de dados, release " + cRelLoop + "."
            oUpd:Init(,.T.)
		   ElseIF cRelLoop == "016"
            oUpd := AVUpdate01():New()         
            oUpd:aChamados  := { {EIC,{|o|UPDEIC016(o)}} }
            oUpd:cTitulo := "Update para o modulo SIGAEIC, Release " + cRelLoop + "."
            oUpd:cDescricao := "Atualizações de dicionário sem impacto em modelo de dados, release " + cRelLoop + "."
            oUpd:Init(,.T.)
		   EndIF
      Next nRelease

      //MCF - 25/05/2016
      If GetRemoteType() == 5
         oUpd := AVUpdate01():New()
         oUpd:aChamados := {{EIC,{|o| AjustaSmartHtml(o)}}}
         oUpd:Init(,.T.)
      EndIf

      //GFP - 18/05/2016 - Atualização da dicionário independente da versão, para cenários de integração Logix
      oUpd := AVUpdate01():New()
      oUpd:aChamados := { {EIC,{|o| ESetEAI(o)}} }
      oUpd:Init(,.T.)

   Else
      MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
   EndIf

Return

/* Módulo SIGAEEC */
Function RUP_EEC( cVersion, cMode, cRelStart, cRelFinish, cLocaliz)
Local cRelLoop
Local nRelease:= 0

   If FindFunction("AVUpdate01")

      /* Execução para os releases de partida ao de chegada, inclusive */
	  For nRelease := Val( cRelStart ) to Val( cRelFinish )
         cRelLoop := StrZero( nRelease, 3 )
         If cRelLoop == "003"
            oUpd := AVUpdate01():New()         
            oUpd:aChamados  := { {EEC,{|o|UPDEEC003(o)}} }//MMM = (EIC,EEC,EDC,EFF,ECO) / XXX = RELEASE
            oUpd:cTitulo := "Update para o modulo SIGAEEC, Release " + cRelLoop + "."
            oUpd:cDescricao := "Atualizações de dicionário sem impacto em modelo de dados, release " + cRelLoop + "."
            oUpd:Init(,.T.)
         ElseIf cRelLoop == "004"
            oUpd := AVUpdate01():New()         
            oUpd:aChamados  := { {EEC,{|o|UPDEEC004(o)}} }//MMM = (EIC,EEC,EDC,EFF,ECO) / XXX = RELEASE
            oUpd:cTitulo := "Update para o modulo SIGAEEC, Release " + cRelLoop + "."
            oUpd:cDescricao := "Atualizações de dicionário sem impacto em modelo de dados, release " + cRelLoop + "."
            oUpd:Init(,.T.)
         ElseIf cRelLoop == "005"
            oUpd := AVUpdate01():New()         
            oUpd:aChamados  := { {EEC,{|o|UPDEEC005(o)}} }//MMM = (EIC,EEC,EDC,EFF,ECO) / XXX = RELEASE
            oUpd:cTitulo := "Update para o modulo SIGAEEC, Release " + cRelLoop + "."
            oUpd:cDescricao := "Atualizações de dicionário sem impacto em modelo de dados, release " + cRelLoop + "."
            oUpd:Init(,.T.)
         ElseIf cRelLoop == "006"
            oUpd := AVUpdate01():New()         
            oUpd:aChamados  := { {EEC,{|o|UPDEEC006(o)}} }//MMM = (EIC,EEC,EDC,EFF,ECO) / XXX = RELEASE
            oUpd:cTitulo := "Update para o modulo SIGAEEC, Release " + cRelLoop + "."
            oUpd:cDescricao := "Atualizações de dicionário sem impacto em modelo de dados, release " + cRelLoop + "."
            oUpd:Init(,.T.)
		 ElseIF cRelLoop == "007"
            oUpd := AVUpdate01():New()       
		      oUpd:aChamados  := { {EEC,{|o|UPDEEC007(o)}} }//MMM = (EIC,EEC,EDC,EFF,ECO) / XXX = RELEASE
            oUpd:cTitulo := "Update para o modulo SIGAEEC, Release " + cRelLoop + "."
            oUpd:cDescricao := "Atualizações de dicionário sem impacto em modelo de dados, release " + cRelLoop + "."
            oUpd:Init(,.T.)
		 ElseIF cRelLoop == "014"
            oUpd := AVUpdate01():New()       
		      oUpd:aChamados  := { {EEC,{|o|UPDEEC014(o)}} }
            oUpd:cTitulo := "Update para o modulo SIGAEEC, Release " + cRelLoop + "."
            oUpd:cDescricao := "Atualizações de dicionário sem impacto em modelo de dados, release " + cRelLoop + "."
            oUpd:Init(,.T.)
		 ElseIF cRelLoop == "016"
            oUpd := AVUpdate01():New()       
		      oUpd:aChamados  := { {EEC,{|o|UPDEEC016(o)}} }
            oUpd:cTitulo := "Update para o modulo SIGAEEC, Release " + cRelLoop + "."
            oUpd:cDescricao := "Atualizações de dicionário sem impacto em modelo de dados, release " + cRelLoop + "."
            oUpd:Init(,.T.)
		 EndIf

      Next nRelease

      //MCF - 01/04/2016 - Atualização da carga padrão independente da versão
      oUpd := AVUpdate01():New()
      oUpd:aChamados := {{nModulo,{|o| EDadosEEA(o)}}}
      oUpd:cTitulo := "Update para o modulo carga padrão da tabela EEA."
      oUpd:Init(,.T.)

      //Ajuste da consulta padrão EYY
      oUpd := AVUpdate01():New()
      oUpd:aChamados := {{nModulo, {|o| AjustaEYYSXB(o)}}}
      oUpd:cTitulo := "Update para correção da consulta padrão EYY."
      oUpd:Init(,.T.)

   Else
      MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
   EndIf
Return

/* Módulo SIGAEFF */
Function RUP_EFF( cVersion, cMode, cRelStart, cRelFinish, cLocaliz)
Local cRelLoop
Local nRelease:= 0

   If FindFunction("AVUpdate01")

      /* Execução para os releases de partida ao de chegada, inclusive */
	  For nRelease := Val( cRelStart ) to Val( cRelFinish )
         cRelLoop := StrZero( nRelease, 3 )
         If cRelLoop == "005"
             oUpd := AVUpdate01():New()          
             oUpd:aChamados := { {EFF,{|o|UPDEFF005(o)}} }//MMM = (EIC,EEC,EDC,EFF,ECO) / XXX = RELEASE
             oUpd:cTitulo := "Update para o modulo sIGAEFF, Release " + cRelLoop + "."
             oUpd:cDescricao := "Atualizações de dicionário sem impacto em modelo de dados, release " + cRelLoop + "."
             oUpd:Init(,.T.)
         ElseIf cRelLoop == "006"
             oUpd := AVUpdate01():New()
             oUpd:aChamados := { {EFF,{|o|UPDEFF006(o)}} }//MMM = (EIC,EEC,EDC,EFF,ECO) / XXX = RELEASE
             oUpd:cTitulo := "Update para o modulo sIGAEFF, Release " + cRelLoop + "."
             oUpd:cDescricao := "Atualizações de dicionário sem impacto em modelo de dados, release " + cRelLoop + "."
             oUpd:Init(,.T.)
         ElseIf cRelLoop == "007"
             oUpd := AVUpdate01():New()
             oUpd:aChamados := { {EFF,{|o|UPDEFF007(o)}} }//MMM = (EIC,EEC,EDC,EFF,ECO) / XXX = RELEASE
             oUpd:cTitulo := "Update para o modulo sIGAEFF, Release " + cRelLoop + "."
             oUpd:cDescricao := "Atualizações de dicionário sem impacto em modelo de dados, release " + cRelLoop + "."
             oUpd:Init(,.T.)
	      ElseIf cRelLoop == "014"
             oUpd := AVUpdate01():New()
             oUpd:aChamados := { {EFF,{|o|UPDEFF014(o)}} }//MMM = (EIC,EEC,EDC,EFF,ECO) / XXX = RELEASE
             oUpd:cTitulo := "Update para o modulo sIGAEFF, Release " + cRelLoop + "."
             oUpd:cDescricao := "Atualizações de dicionário sem impacto em modelo de dados, release " + cRelLoop + "."
             oUpd:Init(,.T.)
		   ElseIF cRelLoop == "016"
             oUpd := AVUpdate01():New()
             oUpd:aChamados  := { {EEC,{|o|UPDEFF016(o)}} }
             oUpd:cTitulo := "Update para o modulo sIGAEFF, Release " + cRelLoop + "."
             oUpd:cDescricao := "Atualizações de dicionário sem impacto em modelo de dados, release " + cRelLoop + "."
             oUpd:Init(,.T.)
		   EndIf
      Next nRelease
   Else
      MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
   EndIf
Return

/* Módulo SIGAEDC */
Function RUP_EDC( cVersion, cMode, cRelStart, cRelFinish, cLocaliz)
Local cRelLoop
Local nRelease:= 0

   If FindFunction("AVUpdate01")

      /* Execução para os releases de partida ao de chegada, inclusive */
	  For nRelease := Val( cRelStart ) to Val( cRelFinish )
         cRelLoop := StrZero( nRelease, 3 )
         If cRelLoop == "003"
            //oUpd := AVUpdate01():New()
            //oUpd:aChamados := { {EDC,{|o|UPDEDC003(o)}} }//MMM = (EIC,EEC,EDC,EFF,ECO) / XXX = RELEASE
            //oUpd:cTitulo := "Update para o modulo sIGAEDC, Release " + cRelLoop + "."
            //oUpd:cDescricao := "Atualizações de dicionário sem impacto em modelo de dados, release " + cRelLoop + "."
            //oUpd:Init(,.T.)
         ElseIf cRelLoop == "004"
            //oUpd := AVUpdate01():New()
            //oUpd:aChamados := { {EDC,{|o|UPDEDC004(o)}} }//MMM = (EIC,EEC,EDC,EFF,ECO) / XXX = RELEASE
            //oUpd:cTitulo := "Update para o modulo sIGAEDC, Release " + cRelLoop + "."
            //oUpd:cDescricao := "Atualizações de dicionário sem impacto em modelo de dados, release " + cRelLoop + "."
            //oUpd:Init(,.T.)
	     ElseIf cRelLoop == "005"
            //oUpd := AVUpdate01():New()
		      //oUpd:aChamados := { {EDC,{|o|UPDEDC005(o)}} }//MMM = (EIC,EEC,EDC,EFF,ECO) / XXX = RELEASE
            //oUpd:cTitulo := "Titulo do boletim técnico do Update".
            //oUpd:cDescricao := "Atualizações de dicionário sem impacto em modelo de dados, release " + cRelLoop + "."
            //oUpd:Init(,.T.)
        ElseIf cRelLoop == "007"
            oUpd := AVUpdate01():New()
		      oUpd:aChamados := { {EDC,{|o|UPDEDC007(o)}} }//MMM = (EIC,EEC,EDC,EFF,ECO) / XXX = RELEASE
            oUpd:cTitulo := "Update para o modulo SIGAEDC, Release " + cRelLoop + "."
            oUpd:cDescricao := "Atualizações de dicionário sem impacto em modelo de dados, release " + cRelLoop + "."
            oUpd:Init(,.T.)
		 EndIf
      Next nRelease
   Else
      MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
   EndIf
Return

/* Módulo SIGAESS */
Function RUP_ESS( cVersion, cMode, cRelStart, cRelFinish, cLocaliz)
Local cRelLoop
Local nRelease:= 0

   If FindFunction("AVUpdate01")

      /* Execução para os releases de partida ao de chegada, inclusive */
	  For nRelease := Val( cRelStart ) to Val( cRelFinish )
         cRelLoop := StrZero( nRelease, 3 )
         If cRelLoop == "003"
            oUpd := AVUpdate01():New()
            oUpd:aChamados := { {ESS,{|o|UPDESS003(o)}} } //MMM = (EIC,EEC,EDC,EFF,ECO) / XXX = RELEASE
            oUpd:cTitulo := "Update para o modulo SIGAESS, Release " + cRelLoop + "."
            oUpd:cDescricao := "Atualizações de dicionário sem impacto em modelo de dados, release " + cRelLoop + "."
            oUpd:Init(,.T.)
         ElseIf cRelLoop == "006"
            oUpd := AVUpdate01():New()
		      oUpd:aChamados := { {ESS,{|o|UPDESS006(o)}} } //MMM = (EIC,EEC,EDC,EFF,ECO) / XXX = RELEASE
            oUpd:cTitulo := "Update para o modulo SIGAESS, Release " + cRelLoop + "."
            oUpd:cDescricao := "Atualizações de dicionário sem impacto em modelo de dados, release " + cRelLoop + "."
            oUpd:Init(,.T.)
         ElseIf cRelLoop == "007"  // GFP - 19/10/2015
            oUpd := AVUpdate01():New()
		      oUpd:aChamados := { {ESS,{|o|UPDESS007(o)}} }//MMM = (EIC,EEC,EDC,EFF,ECO) / XXX = RELEASE
            oUpd:cTitulo := "Update para o modulo SIGAESS, Release " + cRelLoop + "."
            oUpd:cDescricao := "Atualizações de dicionário sem impacto em modelo de dados, release " + cRelLoop + "."
            oUpd:Init(,.T.)
		  ElseIf cRelLoop == "014"  // LRS- 26/10/2016
            oUpd := AVUpdate01():New()
		      oUpd:aChamados := { {ESS,{|o|UPDESS014(o)}} }
            oUpd:cTitulo := "Update para o modulo SIGAESS, Release " + cRelLoop + "."
            oUpd:cDescricao := "Atualizações de dicionário sem impacto em modelo de dados, release " + cRelLoop + "."            
            oUpd:Init(,.T.)
		  ElseIf cRelLoop == "016"
            oUpd := AVUpdate01():New()
		      oUpd:aChamados := { {ESS,{|o|UPDESS016(o)}} }
            oUpd:cTitulo := "Update para o modulo SIGAESS, Release " + cRelLoop + "."
            oUpd:cDescricao := "Atualizações de dicionário sem impacto em modelo de dados, release " + cRelLoop + "."
            oUpd:Init(,.T.)
		  EndIf

      Next nRelease
   Else
      MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
   EndIf
Return

/*********************
*******************************************************/
Static Function EDadosEEA(o) //MCF - 01/04/2016
Local lAlteraEEA := .F.

If EEA->(DbSeek(xFilial("EEA")+AvKey("66","EEA_COD"))) //MCF - 01/04/2015 - Correção na carga padrão no relatório 66
   If Alltrim(EEA->EEA_TITULO) == "INTERNATIONAL RECYABLE ACCOUNT STATEMENT"
      lAlteraEEA := .T.
   EndIf
EndIf

Begin Sequence

   o:TableStruct("EEA",{"EEA_FILIAL"   , "EEA_COD" , "EEA_FASE" , "EEA_TIPDOC" , "EEA_TITULO"           , "EEA_CLADOC" , "EEA_IDIOMA"    , "EEA_ARQUIV" , "EEA_FILTRO" , "EEA_RDMAKE"                    , "EEA_CNTLIM" , "EEA_CODMEM" , "EEA_ATIVO" , "EEA_DOCAUT" , "EEA_DOCBAS" , "EEA_TITDB" , "EEA_PE" , "EEA_TABCAP" , "EEA_TABDET" , "EEA_INDICE" , "EEA_CHAVE" , "EEA_IMPINV" , "EEA_MARCA"},1)
   o:TableData('EEA'  ,{xFilial('EEA') , "01"      , "2"        , "1-Carta"    , "ORDER ACKNOWLEDGMENT" , "6-Outros"   , "INGLES-INGLES" , "AVGLTT.RPT" , ""           , "EXECBLOCK('EECPPE01',.F.,.F.)" , ""           , ""           , ""          , ""           , ""           , ""          , ""       , ""           , ""           , ""           , ""          , ""           , ""           },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "02" , "2" , "1-Carta" , "ORDER CONFIRMATION" , "6-Outros" , "INGLES-INGLES" , "PEDRECi.RPT" , "" , "EXECBLOCK('EECPPE02',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "03" , "2" , "1-Carta" , "COMMERCIAL PROFORM" , "1-Proforma" , "INGLES-INGLES" , "PROFING.RPT" , "" , "EXECBLOCK('EECPPE05',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "04" , "3" , "2-Documento" , "SAQUE / CAMBIAL" , "6-Outros" , "INGLES-INGLES" , "SAC00001.RPT" , "" , "EXECBLOCK('EECPEM01',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "05" , "3" , "1-Carta" , "BOOKING" , "6-Outros" , "INGLES-INGLES" , "AVGLTT.RPT" , "" , "EXECBLOCK('EECPEM02',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "06" , "3" , "1-Carta" , "FINAL SHIPPING DETAILS" , "6-Outros" , "INGLES-INGLES" , "AVGLTT.RPT" , "" , "EXECBLOCK('EECPEM03',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "07" , "3" , "1-Carta" , "SOLICITACAO DE INSPECAO" , "6-Outros" , "INGLES-INGLES" , "AVGLTT.RPT" , "" , "EXECBLOCK('EECPEM04',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "08" , "3" , "1-Carta" , "CONFIRMACAO DE INSPECAO" , "6-Outros" , "INGLES-INGLES" , "AVGLTT.RPT" , "" , "EXECBLOCK('EECPEM05',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "09" , "3" , "1-Carta" , "COURIER DETAILS" , "6-Outros" , "INGLES-INGLES" , "AVGLTT.RPT" , "" , "EXECBLOCK('EECPEM06',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "10" , "3" , "1-Carta" , "SOLICITACAO DE PALETIZACAO" , "6-Outros" , "INGLES-INGLES" , "AVGLTT.RPT" , "" , "EXECBLOCK('EECPEM07',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "11" , "3" , "1-Carta" , "DETAILS FOR INSURANCE PURPOSE" , "6-Outros" , "INGLES-INGLES" , "AVGLTT.RPT" , "" , "EXECBLOCK('EECPEM08',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "12" , "3" , "1-Carta" , "CARTA REMESSA DE DOCTOS" , "6-Outros" , "INGLES-INGLES" , "REM00001.RPT" , "" , "EXECBLOCK('EECPEM09',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "13" , "3" , "2-Documento" , "PACKING LIST" , "3-Packing List" , "INGLES-INGLES" , "PAC00002.RPT" , "" , "EXECBLOCK('EECPEM10',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "15" , "3" , "2-Documento" , "FORM A - CERTIFICADO" , "6-Outros" , "INGLES-INGLES" , "AVGFORMA.RPT" , "" , "EXECBLOCK('EECPEM12',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "16" , "3" , "2-Documento" , "C.O. ALADI (FIESP)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM13',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "17" , "3" , "1-Carta" , "SOLICITACAO DE LAUDO DE ANALISE" , "6-Outros" , "INGLES-INGLES" , "AVGLTT.RPT" , "" , "EXECBLOCK('EECPEM14',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "18" , "3" , "1-Carta" , "FORM B" , "6-Outros" , "INGLES-INGLES" , "AVGLTT.RPT" , "" , "EXECBLOCK('EECPEM15',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "19" , "3" , "1-Carta" , "SOLICITACAO DE 'R.E.'" , "6-Outros" , "INGLES-INGLES" , "AVGLTT.RPT" , "" , "EXECBLOCK('EECPEM16',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "20" , "3" , "1-Carta" , "RESERVA DE PRACA" , "6-Outros" , "INGLES-INGLES" , "AVGLTT.RPT" , "" , "EXECBLOCK('EECPEM17',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "21" , "3" , "1-Carta" , "REQUISICAO DE MEMORANDO" , "6-Outros" , "INGLES-INGLES" , "AVGLTT.RPT" , "" , "EXECBLOCK('EECPEM18',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "22" , "3" , "1-Carta" , "RETORNO DE MEMORANDO" , "6-Outros" , "INGLES-INGLES" , "AVGLTT.RPT" , "" , "EXECBLOCK('EECPEM19',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "23" , "3" , "2-Documento" , "C.O. NORMAL (FIESP)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM20',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "24" , "3" , "1-Carta" , "BOOKING CHANGE" , "6-Outros" , "INGLES-INGLES" , "AVGLTT.RPT" , "" , "EXECBLOCK('EECPEM21',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "25" , "3" , "2-Documento" , "C.O. MERCOSUL (FIESP)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM24',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "26" , "3" , "2-Documento" , "MEMORANDO DE EXPORTACAO" , "6-Outros" , "PORT. -PORTUGUES" , "MEMEXP.RPT" , "" , "EXECBLOCK('EECPEM26',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "27" , "3" , "1-Carta" , "ENVIO DO SAQUE AO CLIENTE/REPRESENTANTE" , "6-Outros" , "INGLES-INGLES" , "AVGLTT.RPT" , "" , "EXECBLOCK('EECPEM27',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "28" , "3" , "2-Documento" , "INSTRUCAO DE EMBARQUE" , "6-Outros" , "INGLES-INGLES" , "INS00002.RPT" , "" , "EXECBLOCK('EECPEM28',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.) // GFP - 02/10/2012
   o:TableData('EEA'  ,{xFilial('EEA') , "29" , "3" , "2-Documento" , "CERTIFICATE OF CARGO INSURANCE" , "6-Outros" , "INGLES-INGLES" , "AVGFORMA.RPT" , "" , "EXECBLOCK('EECPEM22',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "30" , "3" , "1-Carta" , "COBERTURA DE SEGURO DE EXPORTACAO" , "6-Outros" , "INGLES-INGLES" , "AVGLTT.RPT" , "" , "EXECBLOCK('EECPEM25',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "31" , "3" , "1-Carta" , "CARTA DE REMESSA DOCUMENTOS CLIENTE" , "6-Outros" , "INGLES-INGLES" , "AVGLTT.RPT" , "" , "EXECBLOCK('EECPEM30',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "32" , "3" , "1-Carta" , "CARTA DE REMESSA AO IMPORTADOR" , "6-Outros" , "INGLES-INGLES" , "AVGLTT.RPT" , "" , "EXECBLOCK('EECPEM31',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "33" , "3" , "2-Documento" , "SOLICITACAO PARA EMISSAO DE NOTA FISCAL PARA EXPORTACAO" , "6-Outros" , "INGLES-INGLES" , "EMNFEXP.RPT" , "" , "EXECBLOCK('EECPEM32',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "34" , "3" , "2-Documento" , "COLLECT LETTER" , "6-Outros" , "INGLES-INGLES" , "AVGLTT.RPT" , "" , "EXECBLOCK('EECPEM29',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "35" , "2" , "1-Carta" , "PEDIDO CLIENTE" , "6-Outros" , "ESP.  -ESPANHOL" , "PEDREC.RPT" , "" , "EXECBLOCK('EECPPE02',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "36" , "2" , "1-Carta" , "FACTURA PROFORMA" , "1-Proforma" , "ESP.  -ESPANHOL" , "PROFESP.RPT" , "" , "EXECBLOCK('EECPPE05',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "37" , "3" , "2-Documento" , "COMMERCIAL INVOICE" , "2-Fatura" , "INGLES-INGLES" , "FATING.RPT" , "" , "EXECBLOCK('EECPEM11',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "38" , "3" , "2-Documento" , "FACTURA COMERCIAL" , "2-Fatura" , "ESP.  -ESPANHOL" , "FATESP.RPT" , "" , "EXECBLOCK('EECPEM11',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "39" , "3" , "2-Documento" , "C.O. BOLIVIA (FIESP)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM33',.F.,.F.,'B')" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "40" , "3" , "2-Documento" , "C.O. CHILE (FIESP)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM33',.F.,.F.,'C')" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "41" , "3" , "2-Documento" , "AMOSTRA - INGLES" , "6-Outros" , "INGLES-INGLES" , "FATAMI.RPT" , "" , "EXECBLOCK('EECPEM11',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "42" , "3" , "2-Documento" , "AMOSTRA - ESPANHOL" , "6-Outros" , "ESP.  -ESPANHOL" , "FATAME.RPT" , "" , "EXECBLOCK('EECPEM11',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "50" , "3" , "3-Relatorio" , "MEMORANDO DE EXPORTACAO" , "6-Outros" , "PORT. -PORTUGUES" , "MEMEXP.RPT" , "" , "EXECBLOCK('EECPEM26',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "51" , "3" , "3-Relatorio" , "STATUS DO PROCESSO" , "6-Outros" , "PORT. -PORTUGUES" , "REL01.RPT" , "" , "EXECBLOCK('EECPRL01',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "52" , "2" , "3-Relatorio" , "OPEN ORDERS" , "6-Outros" , "INGLES-INGLES" , "REL02.RPT" , "" , "EXECBLOCK('EECPRL02',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "53" , "3" , "3-Relatorio" , "PROGRAMACAO DE EMBARQUES" , "6-Outros" , "PORT. -PORTUGUES" , "REL03.RPT" , "" , "EXECBLOCK('EECPRL03',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "54" , "3" , "3-Relatorio" , "PROCESSOS POR VIA DE TRANSPORTE" , "6-Outros" , "PORT. -PORTUGUES" , "REL04.RPT" , "" , "EXECBLOCK('EECPRL04',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "55" , "3" , "3-Relatorio" , "R.E.'S EMITIDOS" , "6-Outros" , "PORT. -PORTUGUES" , "REL05.RPT" , "" , "EXECBLOCK('EECPRL05',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "56" , "3" , "3-Relatorio" , "PROCESSO POR DATA DE ATRACACAO" , "6-Outros" , "PORT. -PORTUGUES" , "REL06.RPT" , "" , "EXECBLOCK('EECPRL06',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "57" , "3" , "3-Relatorio" , "COMISSOES PENDENTES" , "6-Outros" , "PORT. -PORTUGUES" , "REL07.RPT" , "" , "EXECBLOCK('EECPRL07',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "58" , "3" , "3-Relatorio" , "SHIPPED ORDERS" , "6-Outros" , "INGLES-INGLES" , "REL08.RPT" , "" , "EXECBLOCK('EECPRL08',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "59" , "3" , "3-Relatorio" , "EXPORT REPORT" , "6-Outros" , "INGLES-INGLES" , "REL09.RPT" , "" , "EXECBLOCK('EECPRL09',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "61" , "3" , "3-Relatorio" , "DEMONSTRATIVOS DE MERCADORIAS FATURADAS POREM NAO EMBARCADAS" , "6-Outros" , "PORT. -PORTUGUES" , "REL12.RPT" , "" , "EXECBLOCK('EECPRL12',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "62" , "2" , "3-Relatorio" , "CARTEIRA DE PEDIDOS" , "6-Outros" , "PORT. -PORTUGUES" , "REL13.RPT" , "" , "EXECBLOCK('EECPRL13',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "63" , "3" , "3-Relatorio" , "RELATORIO DE EMBARQUES" , "6-Outros" , "PORT. -PORTUGUES" , "REL14.RPT" , "" , "EXECBLOCK('EECPRL14',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "65" , "3" , "3-Relatorio" , "VARIACAO CAMBIAL" , "6-Outros" , "PORT. -PORTUGUES" , "REL16.RPT" , "" , "EXECBLOCK('EECPRL16',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   If lAlteraEEA //MCF - 01/04/2016
      o:DelTableData('EEA'  ,{xFilial('EEA') , "66" , "3" , "3-Relatorio" , "INTERNATIONAL RECEIVABLE ACCOUNT STATEMENT" , "6-Outros" , "PORT. -PORTUGUES" , "REL17.RPT" , "" , "EXECBLOCK('EECPRL17',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   EndIf
   o:TableData('EEA'  ,{xFilial('EEA') , "66" , "3" , "3-Relatorio" , "INTERNATIONAL RECEIVABLE ACCOUNT STATEMENT" , "6-Outros" , "PORT. -PORTUGUES" , "REL17.RPT" , "" , "EXECBLOCK('EECPRL17',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "67" , "3" , "2-Documento" , "C.O. NORMAL (CEARA)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM20',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "68" , "3" , "2-Documento" , "C.O. NORMAL (RIO GRANDE DO SUL)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM20',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "69" , "3" , "2-Documento" , "C.O. NORMAL (ASSOCIACAO COMERCIAL DE SANTOS)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM20',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "70" , "3" , "2-Documento" , "C.O. ALADI (CEARA)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM13',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "71" , "3" , "2-Documento" , "C.O. ALADI (RIO GRANDE DO SUL)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM13',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "72" , "3" , "2-Documento" , "C.O. ALADI (ASSOCIACAO COMERCIAL DE SANTOS)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM13',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "73" , "3" , "2-Documento" , "C.O. MERCOSUL (CEARA)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM24',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "74" , "3" , "2-Documento" , "C.O. MERCOSUL (RIO GRANDE DO SUL)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM24',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "75" , "3" , "2-Documento" , "C.O. MERCOSUL (ASSOCIACAO COMERCIAL DE SANTOS)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM24',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "76" , "3" , "2-Documento" , "C.O. BOLIVIA (CEARA)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM33',.F.,.F.,'B')" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "77" , "3" , "2-Documento" , "C.O. BOLIVIA (RIO GRANDE DO SUL)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM33',.F.,.F.,'B')" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "78" , "3" , "2-Documento" , "C.O. BOLIVIA (ASSOCIACAO COMERCIAL DE SANTOS)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM33',.F.,.F.,'B')" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "79" , "3" , "2-Documento" , "C.O. CHILE (CEARA)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM33',.F.,.F.,'C')" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "80" , "3" , "2-Documento" , "C.O. CHILE (RIO GRANDE DO SUL)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM33',.F.,.F.,'C')" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "81" , "3" , "2-Documento" , "C.O. CHILE (ASSOCIACAO COMERCIAL DE SANTOS)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM33',.F.,.F.,'C')" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "82" , "3" , "3-Relatorio" , "CUSTO REALIZADO" , "6-Outros" , "PORT. -PORTUGUES" , "REL18.RPT" , "" , "EXECBLOCK('EECAF155',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "83" , "3" , "1-Carta" , "CARTA REMESSA DOCUMENTOS  (MODELO 2)" , "6-Outros" , "PORT. -PORTUGUES" , "PEM56.RPT" , "" , "EXECBLOCK('EECPEM56',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "84" , "3" , "2-Documento" , "COMMERCIAL INVOICE (MODELO 4)" , "2-Fatura" , "INGLES-INGLES" , "PEM52I.RPT" , "" , "EXECBLOCK('EECPEM52',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "85" , "3" , "2-Documento" , "FACTURA COMERCIAL (MODELO 4)" , "2-Fatura" , "ESP.  -ESPANHOL" , "PEM52E.RPT" , "" , "EXECBLOCK('EECPEM52',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "86" , "3" , "2-Documento" , "COMMERCIAL INVOICE (MODELO 4)" , "2-Fatura" , "FRANCE-FRANCES" , "PEM52F.RPT" , "" , "EXECBLOCK('EECPEM52',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "87" , "3" , "2-Documento" , "PACKING LIST (MODELO 3)" , "3-Packing List" , "INGLES-INGLES" , "PEM54.RPT" , "" , "EXECBLOCK('EECPEM55',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "88" , "3" , "2-Documento" , "LISTA DE EMPAQUE (MODELO 4)" , "3-Packing List" , "ESP.  -ESPANHOL" , "PEM55E.RPT" , "" , "EXECBLOCK('EECPEM55',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "89" , "3" , "2-Documento" , "PACKING LIST (MODELO 3)" , "3-Packing List" , "FRANCE-FRANCES" , "PEM54.RPT" , "" , "EXECBLOCK('EECPEM55',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)  // GFP - 24/09/2012
   o:TableData('EEA'  ,{xFilial('EEA') , "90" , "3" , "2-Documento" , "SAQUE (MODELO 2)" , "6-Outros" , "INGLES-INGLES" , "PEM57.RPT" , "" , "EXECBLOCK('EECPEM57',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "91" , "3" , "2-Documento" , "COMMERCIAL INVOICE (MODELO 3)" , "2-Fatura" , "INGLES-INGLES" , "PEM51.RPT" , "" , "EXECBLOCK('EECPEM51',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "92" , "3" , "2-Documento" , "PACKING LIST (MODELO 2)" , "3-Packing List" , "INGLES-INGLES" , "PEM54.RPT" , "" , "EXECBLOCK('EECPEM54',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "93" , "3" , "2-Documento" , "CERTIFICADO ORIGEM OIC" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM58',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "94" , "3" , "2-Documento" , "COMMERCIAL INVOICE (MODELO 2)" , "2-Fatura" , "INGLES-INGLES" , "PEM50.RPT" , "" , "EXECBLOCK('EECPEM50',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "95" , "2" , "2-Documento" , "PROFORMA INVOICE (MODELO 2)" , "1-Proforma" , "INGLES-INGLES" , "PEM49.RPT" , "" , "EXECBLOCK('EECPEM49',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "96" , "3" , "2-Documento" , "C.O. ARABIA" , "4-Certificado de Origem" , "INGLES-INGLES" , "COARABIA.RPT" , "" , "EXECBLOCK('EECPEM45',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "97" , "3" , "2-Documento" , "C.O. NORMAL (FIRJAN)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM20',.F.,.F.,'RJ')" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "98" , "3" , "2-Documento" , "C.O. ALADI (FIRJAN)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM13',.F.,.F.,'RJ')" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "99" , "3" , "2-Documento" , "C.O. MERCOSUL (FIRJAN)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM24',.F.,.F.,'RJ')" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-100" , "3" , "2-Documento" , "C.O. BOLIVIA (FIRJAN)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM33',.F.,.F.,'RJ-B')" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-101" , "3" , "2-Documento" , "C.O. CHILE (FIRJAN)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM33',.F.,.F.,'RJ-C')" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-102" , "3" , "2-Documento" , "C.O. CHILE (FIEB) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM33.RPT" , "" , "EXECBLOCK('EECPEM33',.F.,.F.,{'C','FIEB'})" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-103" , "3" , "2-Documento" , "C.O. BOLIVIA (FIEB) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM33.RPT" , "" , "EXECBLOCK('EECPEM33',.F.,.F.,{'B','FIEB'})" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-104" , "3" , "2-Documento" , "C.O. CHILE (FIESP) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM33.RPT" , "" , "EXECBLOCK('EECPEM33',.F.,.F.,{'C','FIESP'})" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-105" , "3" , "2-Documento" , "C.O. BOLIVIA (FIESP) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM33.RPT" , "" , "EXECBLOCK('EECPEM33',.F.,.F.,{'B','FIESP'})" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-106" , "3" , "2-Documento" , "C.O. CHILE (FEDERASUL) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM33.RPT" , "" , "EXECBLOCK('EECPEM33',.F.,.F.,{'C','FEDERASUL'})" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-107" , "3" , "2-Documento" , "C.O. BOLIVIA (FEDERASUL) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM61.RPT" , "" , "EXECBLOCK('EECPEM33',.F.,.F.,{'B','FEDERASUL'})" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-108" , "3" , "2-Documento" , "C.O. MERCOSUL - APENDICE I AO ANEXO IV (FIESP)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM33.RPT" , "" , "EXECBLOCK('EECPEM61',.F.,.F.,{'FIESP'})" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-109" , "3" , "2-Documento" , "C.O. MERCOSUL - APENDICE I AO ANEXO IV (ASSOC. COM. DE SANTOS)" , "4-Certificado de Origem" , "INGLES-INGLES" , "AVGFORM.RPT" , "" , "EXECBLOCK('EECPEM61',.F.,.F.,{'SANTOS'})" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-110" , "3" , "2-Documento" , "C.O. CHILE (FIEP) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM33.RPT" , "" , "EXECBLOCK('EECPEM33',.F.,.F.,{'C','FIEP'})" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-111" , "3" , "2-Documento" , "C.O. BOLIVIA (FIEP) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM33.RPT" , "" , "EXECBLOCK('EECPEM33',.F.,.F.,{'B','FIEP'})" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-112" , "3" , "2-Documento" , "C.O. ALADI (FIEP) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM59.RPT" , "" , "EXECBLOCK('EECPEM59',.F.,.F.,{'FIEP'})" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-113" , "3" , "2-Documento" , "C.O. ALADI (FIESP) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM59.RPT" , "" , "EXECBLOCK('EECPEM59',.F.,.F.,{'FIESP'})" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-114" , "3" , "2-Documento" , "C.O. ALADI (FIEB) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM59.RPT" , "" , "EXECBLOCK('EECPEM59',.F.,.F.,{'FIEB'})" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-115" , "3" , "2-Documento" , "C.O. MERCOSUL (FIESP) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM60.RPT" , "" , "EXECBLOCK('EECPEM60',.F.,.F.,{'FIESP'})" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-116" , "3" , "2-Documento" , "C.O. MERCOSUL (FIEP) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM60.RPT" , "" , "EXECBLOCK('EECPEM60',.F.,.F.,{'FIEP'})" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-117" , "3" , "2-Documento" , "C.O. MERCOSUL (FEDERASUL) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM60.RPT" , "" , "EXECBLOCK('EECPEM60',.F.,.F.,{'FEDERASUL'})" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-118" , "3" , "2-Documento" , "C.O. MERCOSUL (FIEB) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM60.RPT" , "" , "EXECBLOCK('EECPEM60',.F.,.F.,{'FIEB'})" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-119" , "3" , "2-Documento" , "C.O. NORMAL (FIESP) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM20.RPT" , "" , "EXECBLOCK('EECPEM20',.F.,.F.,{'LAYOUT'})" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "60" , "3" , "2-Documento" , "CONTROLE DE EMBARQUE" , "6-Outros" , "PORT. -PORTUGUES" , "REL11.RPT" , "" , "EXECBLOCK('EECPRL10',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-120" , "3" , "3-Relatorio" , "CONTROLE DE CAMBIAIS" , "6-Outros" , "PORT. -PORTUGUES" , "REL20.RPT" , "" , "EXECBLOCK('EECPRL20',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-121" , "1" , "3-Relatorio" , "CONTRATOS DE C?MBIO NO PER?ODO" , "6-Outros" , "PORT. -PORTUGUES" , "REL21.RPT" , "" , "EXECBLOCK('EECPRL21',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "3-RELATORIO" , "1" , "3-Relatorio" , "TABELA DE PREÃOS" , "6-Outros" , "PORT. -PORTUGUES" , "REL24.RPT" , "" , "EXECBLOCK('EECPRL24',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "14" , "3" , "2-Documento" , "PACKING LIST" , "3-Packing List" , "ESP.  -ESPANHOL" , "PAC00003.RPT" , "" , "EXECBLOCK('EECPEM10', .F., .F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-130" , "3" , "2-Documento" , "C.O. MERCOSUL (FIEP) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM70.RPT" , "" , "EXECBLOCK('EECPEM70',.F.,.F.,{'FIEP'})" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-131" , "3" , "2-Documento" , "C.O. MERCOSUL - CHILE (FIEP) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM71.RPT" , "" , "EXECBLOCK('EECPEM71',.F.,.F.,{'C','FIEP'})" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-132" , "3" , "2-Documento" , "C.O. MERCOSUL - BOLIVIA (FIEP) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM71.RPT" , "" , "EXECBLOCK('EECPEM71',.F.,.F.,{'B','FIEP'})" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-133" , "3" , "2-Documento" , "C.O. ALADI (FIEP) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM72.RPT" , "" , "EXECBLOCK('EECPEM72',.F.,.F.,{'FIEP'})" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-134" , "3" , "2-Documento" , "C.O. ACORDO MERCOSUL- COLOMBIA, EQUADOR E VENEZUELA (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM73.RPT" , "" , "EXECBLOCK('EECPEM73',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-135" , "3" , "2-Documento" , "C.O. COMUM - FIEP (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM74.RPT" , "" , "EXECBLOCK('EECPEM74',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-136" , "3" , "2-Documento" , "C.O. GSTP (FIEP) (COM LAYOUT)" , "4-Certificado de Origem" , "INGLES-INGLES" , "PEM75.RPT" , "" , "EXECBLOCK('EECPEM75',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-137" , "3" , "3-Relatorio" , "RELATËRIO DE PR?-CALCULO" , "6-Outros" , "PORT. -PORTUGUES" , "REL22.RPT" , "" , "U_EECPRL22()" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-139" , "1" , "3-Relatorio" , "RELACAO DE DESPESAS NACIONAIS" , "6-Outros" , "PORT. -PORTUGUES" , "REL25.RPT" , "" , "EXECBLOCK('EECPRL25',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-140" , "3" , "2-Documento" , "PACKING LIST (MODELO 4)" , "3-Packing List" , "INGLES-INGLES" , "PEM76.RPT" , "" , "EXECBLOCK('EECPEM76',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "100" , "1" , "3-Relatorio" , "RELATORIO DE ADIANTAMENTO" , "6-Outros" , "INGLES-INGLES" , "REL23.RPT" , "" , "EXECBLOCK('EECPRL23',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-138" , "2" , "2-Documento" , "DOCUMENTO PRE CUSTO" , "6-Outros" , "PORT. -PORTUGUES" , "PC150.RPT" , "" , "EECPC150()" , "2" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "R-001" , "1" , "3-Relatorio" , "Embalagens Especiais" , "6-Outros" , "PORT. -PORTUGUES" , "" , "" , "EXECBLOCK('EASYADM100',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-146" , "3" , "2-Documento" , "LISTA DE EMPAQUE (MODELO 2)" , "3-Packing List" , "ESP.  -ESPANHOL" , "PEM55E.RPT" , "" , "EXECBLOCK('EECPEM55',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "0" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-147" , "3" , "2-Documento" , "FACTURA COMERCIAL (MODELO 2)" , "2-Fatura" , "ESP.  -ESPANHOL" , "PEM52E.RPT" , "" , "EXECBLOCK('EECPEM52',.F.,.F.)" , "2" , "" , "" , "" , "" , "" , "" , "" , "0" , "" , "" , "" , "" },,.F.)
   o:TableData('EEA'  ,{xFilial('EEA') , "A-141" , "3" , "2-Documento" , "INSTRUCAO DE EMBARQUE" , "6-Outros" , "PORT. -PORTUGUES" , "INS00002.RPT" , "" , "EXECBLOCK('EECPEM83',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.) // GFP - 03/10/2012
   o:TableData('EEA'  ,{xFilial('EEA') , "A-142" , "3" , "2-Documento" , "INSTRUCAO DE EMBARQUE" , "6-Outros" , "ESP.  -ESPANHOL" , "INS00002.RPT" , "" , "EXECBLOCK('EECPEM84',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.) // GFP - 03/10/2012
   o:TableData('EEA'  ,{xFilial('EEA') , "A-143" , "3" , "2-Documento" , "PACKING LIST (MODELO 4)" , "3-Packing List" , "ESP.  -ESPANHOL" , "PEM85.RPT" , "" , "EXECBLOCK('EECPEM85',.F.,.F.)" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" , "" },,.F.)

   o:TableStruct("EEA",{"EEA_FILIAL"   , "EEA_COD" , "EEA_TIPDOC" , "EEA_IDIOMA" },1)
   o:DelTableData('EEA'  ,{xFilial('EEA') , "14" , "2-Documento" , "ESP."})
   o:DelTableData('EEA'  ,{xFilial('EEA') , "60" , "2-Documento" , "PORT."})
   o:DelTableData('EEA'  ,{xFilial('EEA') , "A-130" , "2-Documento" , "INGLES"})
   o:DelTableData('EEA'  ,{xFilial('EEA') , "A-131" , "2-Documento" , "INGLES"})
   o:DelTableData('EEA'  ,{xFilial('EEA') , "A-132" , "2-Documento" , "INGLES"})
   o:DelTableData('EEA'  ,{xFilial('EEA') , "A-133" , "2-Documento" , "INGLES"})
   o:DelTableData('EEA'  ,{xFilial('EEA') , "A-134" , "2-Documento" , "INGLES"})
   o:DelTableData('EEA'  ,{xFilial('EEA') , "A-135" , "2-Documento" , "INGLES"})
   o:DelTableData('EEA'  ,{xFilial('EEA') , "A-136" , "2-Documento" , "INGLES"})
   o:DelTableData('EEA'  ,{xFilial('EEA') , "A-137" , "3-Relatorio" , "PORT."})

   o:DelTableData('EEA'  ,{xFilial('EEA') , "100" , "3" , "INGLES"})
   o:DelTableData('EEA'  ,{xFilial('EEA') , "A-138" , "2" , "PORT."})
   o:DelTableData('EEA'  ,{xFilial('EEA') , "A-139" , "3" , "PORT."})
   o:DelTableData('EEA'  ,{xFilial('EEA') , "A-140" , "2" , "INGLES"})

End Sequence

Return Nil

Static Function AjustaSmartHtml(o)

   o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_TITULO"   ,"X3_TITSPA"   ,"X3_TITENG"   ,"X3_DESCRIC"          ,"X3_DESCSPA"          ,"X3_DESCENG"       },2)
   o:TableData  ("SX3",{"W2_FRETEIN" ,"Intl Freigh" ,"Intl Freigh" ,"Intl Freigh" ,"Intl Freigh"         ,"Intl Freigh"         ,"Intl Freigh"      })
   o:TableData  ("SX3",{"W2_CONTA20" ,"Contain. 20" ,"Contain. 20" ,"Contain. 20" ,"Containers de 20"    ,"Containers de 20"    ,"Containers of 20" })
   o:TableData  ("SX3",{"W2_CONTA40" ,"Contain. 40" ,"Contain. 40" ,"Contain. 40" ,"Containers de 40"    ,"Containers de 40"    ,"Containers of 40" })
   o:TableData  ("SX3",{"W2_CON40HC" ,"Cont. 40 hc" ,"Cont. 40 hc" ,"40 hc Cont." ,"Containers de 40 hc" ,"Containers de 40 hc" ,"40 hc Containers" })

Return Nil

Static Function ESetEAI(o)
Local nOldOrd, nOldRec
Local cPath, cModo, cModoUN, cModoEmp
Local cHelpCtr := "Ao informar este campo, o sistema trará para seleção todas as ordens de compra sob contratos que possuam fornecedor e condições de venda semelhantes ao contrato selecionado."
Local aHelp := {}
Begin Sequence
   If !AvFlags("EIC_EAI")
      Break
   EndIf

   nOldOrd := SX2->(IndexOrd())
   nOldRec := SX2->(Recno())
   SX2->(DBSETORDER(1))
   SX2->(DBSEEK("SW1"))
   cPath   := SX2->X2_PATH
   cModo   := SX2->X2_MODO
   cModoUN := SX2->X2_MODOUN
   cModoEmp:= SX2->X2_MODOEMP
   SX2->(DBSETORDER(nOldOrd))
   SX2->(DbGoto(nOldRec))

   o:TableStruct("SX2",{"X2_CHAVE","X2_PATH","X2_ARQUIVO"             ,"X2_NOME"                            ,"X2_NOMESPA" ,"X2_NOMEENG","X2_ROTINA","X2_MODO","X2_MODOUN","X2_MODOEMP","X2_DELET","X2_TTS","X2_UNICO","X2_PYME","X2_MODULO"})
   o:TableData("SX2"  ,{"ELD"     ,cPath    ,"ELD"+SM0->M0_CODIGO+"0" ,"Programacao de Entregas"            ,""           ,""          ,""         ,cModo    ,cModoUN    ,cModoEmp    ,0         ,""      ,""        ,"S"      ,17         })
   o:TableData("SX2"  ,{"EW7"     ,cPath    ,"EW7"+SM0->M0_CODIGO+"0" ,"Titulos das Despesas de Importacao.",""           ,""          ,""         ,cModo    ,cModoUN    ,cModoEmp    ,0         ,""      ,""        ,"S"      ,17         })

   o:TableStruct("SX3"  ,{"X3_CAMPO" ,"X3_BROWSE","X3_VALID","X3_FOLDER","X3_USADO"   ,"X3_WHEN"                },2)
   o:TableData  ("SX3"  ,{"W1_CC"    ,"S"        ,          ,           ,             ,                         })
   o:TableData  ("SX3"  ,{"W1_SI_NUM","S"        ,          ,           ,             ,                         })
   o:TableData  ("SX3"  ,{"Y6_CODERP","S"        ,""        ,           ,             ,                         })
   o:TableData  ("SX3"  ,{"W2_CONTR" ,           ,          ,"1"        ,TODOS_MODULOS,                         })
   o:TableData  ("SX3"  ,{"W2_MOEDA" ,           ,          ,           ,             ,"PO400WHEN('W2_MOEDA')"  })
   o:TableData  ("SX3"  ,{"W2_COND_PA",          ,          ,           ,             ,"PO400WHEN('W2_COND_PA')"})
   o:TableData  ("SX3"  ,{"W2_DIAS_PA",          ,          ,           ,             ,"PO400WHEN('W2_DIAS_PA')"})
   o:TableData  ("SX3"  ,{"WB_SEQBX"  ,          ,          ,           ,TODOS_MODULOS,                         })

   o:TableStruct("SX3"  ,{"X3_CAMPO"     ,"X3_TITULO","X3_TAMANHO","X3_BROWSE","X3_RESERV"},2)
   o:TableData  ("SX3"  ,{"W1_C3_NUM"    ,           ,6           ,"S"        ,           })
   o:TableData  ("SX3"  ,{"W0_REFER1"    ,"Agrupador",            ,           ,TAM        })
   o:TableData  ("SX3"  ,{"W1_REFER1"    ,"Agrupador",            ,           ,TAM        })

   o:TableStruct("SX3"  ,{"X3_CAMPO"     ,"X3_VISUAL"},2)
   o:TableData  ("SX3"  ,{"WD_VL_COMP"   ,"A"        })

   o:TableStruct("SX3"  ,{"X3_CAMPO"     ,"X3_GRPSXG","X3_RESERV", "X3_VALID"                                          ,"X3_CBOX"                                       },2)
   o:TableData  ("SX3"  ,{"YU_DESP"      ,"001"      ,           ,                                                     ,                                                })
   o:TableData  ("SX3"  ,{"W2_DESP"      ,"001"      ,           ,                                                     ,                                                })
   o:TableData  ("SX3"  ,{"W6_DESP"      ,"001"      ,           ,                                                     ,                                                })
   o:TableData  ("SX3"  ,{"YU_EASY"      ,"001"      ,           ,                                                     ,                                                })
   o:TableData  ("SX3"  ,{"YU_GIP_1"     ,           ,TAM+DEC    ,                                                     ,                                                })
   o:TableData  ("SX3"  ,{"YU_TIP_CAD"   ,           ,           , 'Pertence("1235") .AND. EICTE110Tipo(M->YU_TIP_CAD)','1=Importador;2=Fab/For;3=Agentes;5=Despachante'})
   o:TableData  ("SX3"  ,{"EWZ_CODDES"   ,           ,TAM+DEC    ,                                                     ,                                                })

   o:TableStruct("SX3"  ,{"X3_CAMPO"     ,"X3_GRPSXG"},2)
   o:TableData  ("SX3"  ,{"WW_FORNECE"   ,"001"      })

   o:TableStruct("EC6",{"EC6_FILIAL"   ,"EC6_TPMODU" ,"EC6_ID_CAM" ,"EC6_IDENTC"          })
   o:TableData('EC6'  ,{xFilial('EC6') ,"IMPORT"     ,"150"        ,"DESPESAS PROVISORIAS"})
   o:TableData('EC6'  ,{xFilial('EC6') ,"IMPORT"     ,"151"        ,"ADIANTAMENTO DE DESPESAS"})

   o:TableStruct("SY1",{"Y1_FILIAL"    ,"Y1_COD" ,"Y1_NOME"         })
   o:TableData('SY1'  ,{xFilial('SY1') ,"999"    ,"Comprador Padrão"})

   o:TableStruct("SY2",{"Y2_FILIAL"    ,"Y2_SIGLA" ,"Y2_DESC"                 ,"Y2_END"                             })
   o:TableData('SY2'  ,{xFilial('SY2') ,"99"       ,"Local de Entrega Padrão" ,"Endereço do local de entrega Padrão"})

   o:TableStruct("SY3",{"Y3_FILIAL"    ,"Y3_COD" ,"Y3_DESC"                     ,"Y3_LE" })
   o:TableData('SY3'  ,{xFilial('SY3') ,"99999"  ,"Unidade requisitante padrão" ,"99"})

   o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"           ,"XB_DESCSPA"          ,"XB_DESCENG"          ,"XB_CONTEM"       ,"XB_WCONTEM"})
   o:TableData("SXB"  ,{"SY41"    , "1"     ,"01"    ,"DB"       ,"Agentes"             ,"Agentes"             ,"Agentes"             ,"SY4"             ,            })
   o:TableData("SXB"  ,{"SY41"    , "2"     ,"01"    ,"01"       ,"Codigo"              ,"Codigo"              ,"Codigo"              ,""                ,            })
   o:TableData("SXB"  ,{"SY41"    , "2"     ,"02"    ,"01"       ,"Nome"                ,"Nome"                ,"Nome"                ,""                ,            })
   o:TableData("SXB"  ,{"SY41"    , "3"     ,"01"    ,"01"       ,"Cadastra Novo"       ,"Cadastra Novo"       ,"Cadastra Novo"       ,"01"              ,            })
   o:TableData("SXB"  ,{"SY41"    , "4"     ,"01"    ,"01"       ,"Codigo"              ,"Codigo"              ,"Codigo"              ,"Y4_COD"          ,            })
   o:TableData("SXB"  ,{"SY41"    , "4"     ,"01"    ,"02"       ,"Nome"                ,"Nome"                ,"Nome"                ,"Y4_NOME"         ,            })
   o:TableData("SXB"  ,{"SY41"    , "5"     ,"01"    ,""         ,""                    ,""                    ,""                    ,"SY4->Y4_COD"     ,            })

   o:TableData("SXB"   ,{"SW10"    , "1"     ,"01"    ,"RE"       ,"Itens SI"            ,"Itens SI"            ,"Itens SI"            ,"SW1"             ,            })
   o:TableData("SXB"   ,{"SW10"    , "2"     ,"01"    ,"01"       ,"No. Contrato"        ,"No. Contrato"        ,"No. Contrato"        ,"SI410F3()"       ,            })
   o:DelTableData("SXB",{"SW10"    , "2"     ,"01"    ,"02"       ,"Fornecedor"          ,"Fornecedor"          ,"Fornecedor"          ,""                ,            })
   o:DelTableData("SXB",{"SW10"    , "4"     ,"01"    ,"01"       ,"No. Contrato"        ,"No. Contrato"        ,"No. Contrato"        ,"W1_C3_NUM"       ,            })
   o:DelTableData("SXB",{"SW10"    , "4"     ,"01"    ,"02"       ,"Fornecedor"          ,"Fornecedor"          ,"Fornecedor"          ,"W1_FORN"         ,            })
   o:TableData("SXB"   ,{"SW10"    , "5"     ,"01"    ,""         ,""                    ,""                    ,""                    ,"SW1->W1_C3_NUM"  ,            })
   o:DelTableData("SXB",{"SW10"    , "6"     ,"01"    ,""         ,""                    ,""                    ,""                    ,"SW1->W1_STATUS == 'G' .AND. SW1->W1_C3_NUM <> ''",        })

   o:TableData("SXB"  ,{"SWT"    , "1"     ,"01"    ,"DB"       ,"Cotações"            ,"Cotações"            ,"Cotações"            ,"SWT"             ,            })
   o:TableData("SXB"  ,{"SWT"    , "2"     ,"01"    ,"01"       ,"No. Cotação"         ,"No. Cotação"         ,"No. Cotação"         ,""                ,            })
   o:TableData("SXB"  ,{"SWT"    , "2"     ,"02"    ,"01"       ,"Item"                ,"Item"                ,"Item"                ,""                ,            })
   o:TableData("SXB"  ,{"SWT"    , "2"     ,"03"    ,"01"       ,"Fornecedor"          ,"Fornecedor"          ,"Fornecedor"          ,""                ,            })
   o:TableData("SXB"  ,{"SWT"    , "2"     ,"04"    ,"01"       ,"Loja"                ,"Loja"                ,"Loja"                ,""                ,            })
   o:TableData("SXB"  ,{"SWT"    , "2"     ,"05"    ,"01"       ,"Moeda"               ,"Moeda"               ,"Moeda"               ,""                ,            })
   o:TableData("SXB"  ,{"SWT"    , "2"     ,"06"    ,"01"       ,"Valor Total"         ,"Valor Total"         ,"Valor Total"         ,""                ,            })

   o:TableData("SXB"  ,{"SWT"    , "4"     ,"01"    ,"01"       ,"No. Cotação"         ,"No. Cotação"         ,"No. Cotação"         ,"WT_NUMERP"       ,            })
   o:TableData("SXB"  ,{"SWT"    , "4"     ,"01"    ,"02"       ,"Item"                ,"Item"                ,"Item"                ,"WT_COD_I"        ,            })
   o:TableData("SXB"  ,{"SWT"    , "4"     ,"01"    ,"03"       ,"Fornecedor"          ,"Fornecedor"          ,"Fornecedor"          ,"WT_FORN"         ,            })
   o:TableData("SXB"  ,{"SWT"    , "4"     ,"01"    ,"04"       ,"Loja"                ,"Loja"                ,"Loja"                ,"WT_FORLOJ"       ,            })
   o:TableData("SXB"  ,{"SWT"    , "4"     ,"01"    ,"05"       ,"Moeda"               ,"Moeda"               ,"Moeda"               ,"WT_MOEDA"        ,            })
   o:TableData("SXB"  ,{"SWT"    , "4"     ,"01"    ,"06"       ,"Valor Total"         ,"Valor Total"         ,"Valor Total"         ,"WT_TOTRS"        ,            })
   o:TableData("SXB"  ,{"SWT"    , "5"     ,"01"    ,""         ,""                    ,""                    ,""                    ,"SWT->WT_NUMERP"  ,            })
   o:TableData("SXB"  ,{"SWT"    , "6"     ,"01"    ,""         ,""                    ,""                    ,""                    ,"SWT->WT_NUMERP <> '' .AND. SWT->WT_STATUS == '3'",})

   o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"           ,"XB_DESCSPA"          ,"XB_DESCENG"          ,"XB_CONTEM"                                       ,"XB_WCONTEM"})
   o:TableData("SXB"  ,{"AVI002"  , "3"     ,"01"    ,"01"       ,                      ,                      ,                      ,"01#CadFabSxb()#AxVisual('SA5',SA5->(Recno()),2)" ,            })

   o:TableStruct ('SX1',{'X1_GRUPO'  ,'X1_ORDEM','X1_PERGUNT'              ,' X1_PERSPA'        ,'X1_PERENG'         ,'X1_VARIAVL','X1_TIPO'/*,'X1_TAMANHO'*/                                                    ,'X1_DECIMAL','X1_PRESEL','X1_GSC ','X1_VALID'                                         ,'X1_VAR01','X1_DEF01'           ,'X1_DEFSPA1','X1_DEFENG1','X1_CNT01'  ,'X1_VAR02','X1_DEF02'    ,'X1_DEFSPA2','X1_DEFENG2','X1_CNT02','X1_VAR03','X1_DEF03','X1_DEFSPA3','X1_DEFENG3','X1_CNT03','X1_VAR04','X1_DEF04','X1_DEFSPA4','X1_DEFENG4','X1_CNT04','X1_VAR05','X1_DEF05','X1_DEFSPA5','X1_DEFENG5','X1_CNT05','X1_F3','X1_PYME','X1_GRPSXG','X1_HELP','X1_PICTURE','X1_IDFIL'},1)
   o:TableData   ('SX1',{'EICEAI0001','01'      ,'Cotação Referencia ?'    ,                    ,                    ,'mv_ch2'    ,'C'      /*,6           */                                                    ,0           ,2          ,'G'      ,'SI410VALID("COTACAO")'                            ,'mv_par01',''                   ,            ,            ,            ,          ,''            ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,'SWT'  ,'S'      ,           ,         ,            ,          })
   o:TableData   ('SX1',{'EICEAI0001','02'      ,'Contrato Referencia ?'   ,                    ,                    ,'mv_ch3'    ,'C'      /*,60          */                                                    ,0           ,2          ,'G'      ,'SI410VALID("CONTRATO")'                           ,'mv_par02',''                   ,            ,            ,            ,          ,''            ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,'SW10' ,'S'      ,'001'      ,cHelpCtr ,            ,          })

   o:TableStruct ('SX1',{'X1_GRUPO'  ,'X1_ORDEM','X1_PERGUNT'              ,' X1_PERSPA'        ,'X1_PERENG'         ,'X1_VARIAVL','X1_TIPO','X1_TAMANHO'                                 ,'X1_DECIMAL','X1_PRESEL','X1_GSC ','X1_VALID'                                         ,'X1_VAR01','X1_DEF01'           ,'X1_DEFSPA1','X1_DEFENG1','X1_CNT01'  ,'X1_VAR02','X1_DEF02'    ,'X1_DEFSPA2','X1_DEFENG2','X1_CNT02','X1_VAR03','X1_DEF03','X1_DEFSPA3','X1_DEFENG3','X1_CNT03','X1_VAR04','X1_DEF04','X1_DEFSPA4','X1_DEFENG4','X1_CNT04','X1_VAR05','X1_DEF05','X1_DEFSPA5','X1_DEFENG5','X1_CNT05','X1_F3','X1_PYME','X1_GRPSXG','X1_HELP','X1_PICTURE','X1_IDFIL'},1)
   o:TableData   ('SX1',{'EICEAI0001','03'      ,'Fornecedor ?'            ,                    ,                    ,'mv_ch4'    ,'C'      ,TamSX3("A2_COD")[1]+TamSX3("A2_NREDUZ")[1]+3 ,0           ,           ,'G'      ,'SI410VALID("FORNECEDOR")'                         ,'mv_par03',                     ,            ,            ,            ,          ,              ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,'SA2A' ,'S'      ,'002'      ,         ,            ,          })

   o:TableStruct ('SX1',{'X1_GRUPO'  ,'X1_ORDEM','X1_PERGUNT'              ,' X1_PERSPA'        ,'X1_PERENG'         ,'X1_VARIAVL','X1_TIPO','X1_TAMANHO'                                                   ,'X1_DECIMAL','X1_PRESEL','X1_GSC ','X1_VALID'                                         ,'X1_VAR01','X1_DEF01'           ,'X1_DEFSPA1','X1_DEFENG1','X1_CNT01'  ,'X1_VAR02','X1_DEF02'    ,'X1_DEFSPA2','X1_DEFENG2','X1_CNT02','X1_VAR03','X1_DEF03','X1_DEFSPA3','X1_DEFENG3','X1_CNT03','X1_VAR04','X1_DEF04','X1_DEFSPA4','X1_DEFENG4','X1_CNT04','X1_VAR05','X1_DEF05','X1_DEFSPA5','X1_DEFENG5','X1_CNT05','X1_F3','X1_PYME','X1_GRPSXG','X1_HELP','X1_PICTURE','X1_IDFIL'},1)
   o:TableData   ('SX1',{'EICEAI0001','04'      ,'Loja ?'                  ,                    ,                    ,'mv_ch5'    ,'C'      ,                                                               ,0           ,           ,'G'      ,'ExistCPO("SA2",mv_par03+mv_par04)'                ,'mv_par04',                     ,            ,            ,            ,          ,              ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,''     ,'S'      ,           ,         ,            ,          })
   o:TableData   ('SX1',{'EICEAI0001','05'      ,'Moeda ?'                 ,                    ,                    ,'mv_ch6'    ,'C'      ,                                                               ,0           ,           ,'G'      ,'ExistCPO("SYF",mv_par05)'                         ,'mv_par05',                     ,            ,            ,            ,          ,              ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,'SYF'  ,'S'      ,           ,         ,            ,          })
   o:TableData   ('SX1',{'EICEAI0001','06'      ,'Importador ?'            ,                    ,                    ,'mv_ch7'    ,'C'      ,                                                               ,0           ,           ,'G'      ,'ExistCPO("SYT",mv_par06)'                         ,'mv_par06',                     ,            ,            ,            ,          ,              ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,'SYT'  ,'S'      ,           ,         ,            ,          })
   o:TableData   ('SX1',{'EICEAI0001','07'      ,'Comprador ?'             ,                    ,                    ,'mv_ch8'    ,'C'      ,                                                               ,0           ,           ,'G'      ,'ExistCPO("SY1",mv_par07)'                         ,'mv_par07',                     ,            ,            ,            ,          ,              ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,'SY1'  ,'S'      ,           ,         ,            ,          })
   o:TableData   ('SX1',{'EICEAI0001','08'      ,'Agente ?'                ,                    ,                    ,'mv_ch9'    ,'C'      ,                                                               ,0           ,           ,'G'      ,'ExistCPO("SY4",mv_par08)'                         ,'mv_par08',                     ,            ,            ,            ,          ,              ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,'SY41' ,'S'      ,           ,         ,            ,          })
   o:TableData   ('SX1',{'EICEAI0001','09'      ,'Via de Transporte ?'     ,                    ,                    ,'mv_chA'    ,'C'      ,                                                               ,0           ,           ,'G'      ,'ExistCpo("SYQ",mv_par09)'                         ,'mv_par09',                     ,            ,            ,            ,          ,              ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,'SYQ'  ,'S'      ,           ,         ,            ,          })
   o:TableData   ('SX1',{'EICEAI0001','10'      ,'Origem ?'                ,                    ,                    ,'mv_chB'    ,'C'      ,                                                               ,0           ,           ,'G'      ,'ExistCpo("SYR",mv_par09+mv_par10)'                ,'mv_par10',                     ,            ,            ,            ,          ,              ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,'EOD'  ,'S'      ,           ,         ,            ,          })
   o:TableData   ('SX1',{'EICEAI0001','11'      ,'Destino ?'               ,                    ,                    ,'mv_chC'    ,'C'      ,                                                               ,0           ,           ,'G'      ,'ExistCpo("SYR",mv_par09+mv_par10+mv_par11)'       ,'mv_par11',                     ,            ,            ,            ,          ,              ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,'EDE'  ,'S'      ,           ,         ,            ,          })
   o:TableData   ('SX1',{'EICEAI0001','12'      ,'Incoterm ?'              ,                    ,                    ,'mv_chD'    ,'C'      ,                                                               ,0           ,           ,'G'      ,'ExistCPO("SYJ",mv_par12)'                         ,'mv_par12',                     ,            ,            ,            ,          ,              ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,'SYJ'  ,'S'      ,           ,         ,            ,          })
   o:TableData   ('SX1',{'EICEAI0001','13'      ,'Cond. Pagamento ?'       ,                    ,                    ,'mv_chE'    ,'C'      ,TamSX3("Y6_COD")[1]                                            ,0           ,           ,'G'      ,'ExistCPO("SY6",mv_par13)'                         ,'mv_par13',                     ,            ,            ,            ,          ,              ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,'SY6'  ,'S'      ,           ,         ,            ,          })
   o:TableData   ('SX1',{'EICEAI0001','14'      ,'No. Purchase Order ?'    ,                    ,                    ,'mv_chF'    ,'C'      ,                                                               ,0           ,           ,'G'      ,'SI410VALID("PO")'                                 ,'mv_par14',                     ,            ,            ,            ,          ,              ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,''     ,'S'      ,           ,         ,            ,          })

   o:TableStruct("SX1",{"X1_GRUPO" ,"X1_ORDEM","X1_PERGUNT"                     ,"X1_VARIAVL","X1_TIPO"  ,"X1_TAMANHO" ,"X1_DECIMAL" ,"X1_PRESEL" ,"X1_GSC","X1_VALID","X1_VAR01","X1_DEF01","X1_VAR02"  ,"X1_DEF02","X1_F3","X3_HELP"     ,"X1_PICTURE" })
   o:TableData("SX1"  ,{"EICLC500" ,"07"      ,'Utilizar Dt.Cont. p/ Eventos ?' ,"MV_CH0"    ,"C"        ,1            ,0            ,2           ,"C"     ,""        ,"MV_PAR07","Sim"     ,""          ,"Nao"     ,""     ,".EICLC50007.",             })
   AaDD(aHelp,"Informe se a data utilizada na contabilizaçao dos eventos marcados será a data base da contabilização (SIM) ou a data de efetiva ocorrência do evento (NÃO-Default) ") //Adicionar Help no SX1
   PutHelp("P."+"EICLC500"+"07"+".",aHelp,aHelp,aHelp,.T.)

   o:TableStruct("SIX",{"INDICE","ORDEM" ,"CHAVE"                                         ,"DESCRICAO"                                   })
   o:TableData("SIX"  ,{"SWT"   ,"6"     ,"WT_FILIAL+WT_NUMERP+WT_FORN+WT_FORLOJ+WT_COD_I","Numero ERP + Fornecedor + Loja + Cod. Item " })

   o:TableStruct('SX1',{'X1_GRUPO','X1_ORDEM','X1_CNT01','X1_VAR02'    },1) //NCF - 13/09/2016 - Reajuste
   o:TableData(  'SX1',{'PO400FIL','04'       ,''        ,'W2_INCOTER'  })
   o:TableData(  'SX1',{'PO400FIL','05'       ,''        ,'W2_FORN'     })
   o:TableData(  'SX1',{'PO400FIL','06'       ,''        ,'W2_FORLOJ'   })
   o:TableData(  'SX1',{'PO400FIL','07'       ,''        ,'W2_COND_PA'  })
   o:TableData(  'SX1',{'PO400FIL','08'       ,''        ,'W2_DIAS_PA'  })
   o:TableData(  'SX1',{'PO400FIL','09'       ,''        ,'W2_MOEDA'    })

   o:TableStruct ('SX1',{'X1_GRUPO'  ,'X1_ORDEM','X1_PERGUNT'              ,' X1_PERSPA'        ,'X1_PERENG'         ,'X1_VARIAVL','X1_TIPO','X1_TAMANHO','X1_DECIMAL','X1_PRESEL','X1_GSC ','X1_VALID'                     ,'X1_VAR01','X1_DEF01'           ,'X1_DEFSPA1','X1_DEFENG1','X1_CNT01'  ,'X1_VAR02','X1_DEF02'    ,'X1_DEFSPA2','X1_DEFENG2','X1_CNT02','X1_VAR03','X1_DEF03','X1_DEFSPA3','X1_DEFENG3','X1_CNT03','X1_VAR04','X1_DEF04','X1_DEFSPA4','X1_DEFENG4','X1_CNT04','X1_VAR05','X1_DEF05','X1_DEFSPA5','X1_DEFENG5','X1_CNT05','X1_F3','X1_PYME','X1_GRPSXG','X1_HELP','X1_PICTURE','X1_IDFIL'},1)
   o:TableData   ('SX1',{'PO400FIL'  ,'10'      ,'Agrupador'               ,                    ,                    ,'MV_CHA'    ,'C'      ,35          ,0           ,2          , 'G'     ,'SI410VALID("PO400FILSIAGRP")' ,'MV_PAR10',''                   ,            ,            ,            ,          ,''            ,            ,            ,          ,          ,''        ,            ,            ,          ,          ,          ,            ,            ,          ,          ,          ,            ,            ,          ,       ,         ,           ,         ,            ,          })

End Sequence

Return NIL


/*
Funcao                     : AjustaEYYSXB
Parametros                 : Objeto de update PAI
Retorno                    : Nenhum
Objetivos                  : Atualização da consulta padrão EYY
Autor       			      : wfs
Data/Hora   			      : 
Revisao                    :
Obs.                       : Migrado do UPDEEC, para possibilitar a excução intependente do release, até que o pacote
                             oficial com a melhoria seja publicado
*/
Static Function AjustaEYYSXB(o)
//MCF - Correção para versão 12.1.14 - Deletando digitação nota fiscal de remessa - Projeto Durli
If !NFRemNewStruct() //NCF - 17/03/2017 - Deve verificar se a utilização da nova rotina está ativada antes de atualizar a consulta(solução temporária até a homologação da nova consulta)
   //Limpa nova consulta
   o:TableStruct("SXB" ,{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"           ,"XB_DESCSPA"          ,"XB_DESCENG"          ,"XB_CONTEM"                 })
   o:DelTableData("SXB",{"EYY"     ,"1"      ,"01"    ,"DB"       ,""                    ,""                    ,""                    ,""                          })
   o:DelTableData("SXB",{"EYY"     ,"1"      ,"01"    ,"RE"       ,""                    ,""                    ,""                    ,""                          })
   o:DelTableData("SXB",{"EYY"     ,"2"      ,"01"    ,"01"       ,""                    ,""                    ,""                    ,""                          })
   o:DelTableData("SXB",{"EYY"     ,"4"      ,"01"    ,"01"       ,""                    ,""                    ,""                    ,""                          })
   o:DelTableData("SXB",{"EYY"     ,"4"      ,"01"    ,"02"       ,""                    ,""                    ,""                    ,""                          })
   o:DelTableData("SXB",{"EYY"     ,"4"      ,"01"    ,"03"       ,""                    ,""                    ,""                    ,""                          })
   o:DelTableData("SXB",{"EYY"     ,"4"      ,"01"    ,"04"       ,""                    ,""                    ,""                    ,""                          })
   o:DelTableData("SXB",{"EYY"     ,"5"      ,"01"    ,""         ,""                    ,""                    ,""                    ,""                          })
   o:DelTableData("SXB",{"EYY"     ,"5"      ,"02"    ,""         ,""                    ,""                    ,""                    ,""                          })
   o:DelTableData("SXB",{"EYY"     ,"5"      ,"03"    ,""         ,""                    ,""                    ,""                    ,""                          })
   o:DelTableData("SXB",{"EYY"     ,"5"      ,"04"    ,""         ,""                    ,""                    ,""                    ,""                          })
   //Restaura a antiga consulta
   o:TableStruct("SXB" ,{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"              ,"XB_DESCSPA"            ,"XB_DESCENG"            ,"XB_CONTEM"                })
   o:TableData("SXB"   ,{"EYY"     ,"1"      ,"01"    ,"DB"       ,"N.F.s de Entrada"       ,"Fact. de Entrada"      ,"Receipt Invoices"      ,"SF1"                      })
   o:TableData("SXB"   ,{"EYY"     ,"2"      ,"01"    ,"01"       ,"Numero + Serie + For"   ,"Numero + Serie + Pro"  ,"Number+Series+Sup."    ,""                         })
   o:TableData("SXB"   ,{"EYY"     ,"4"      ,"01"    ,"01"       ,"Número"                 ,"Numero"                ,"Number"                ,"F1_DOC"                   })
   o:TableData("SXB"   ,{"EYY"     ,"4"      ,"01"    ,"02"       ,"Serie"                  ,"Serie"                 ,"Series"                ,"F1_SERIE"                 })
   o:TableData("SXB"   ,{"EYY"     ,"4"      ,"01"    ,"03"       ,"Fornecedor"             ,"Proveedor"             ,"Supplier"              ,"F1_FORNECE"               })
   o:TableData("SXB"   ,{"EYY"     ,"4"      ,"01"    ,"04"       ,"Loja"                   ,"Tienda"                ,"Unit"                  ,"F1_LOJA"                  })
   o:TableData("SXB"   ,{"EYY"     ,"5"      ,"01"    ,""         ,""                       ,""                      ,""                      ,"SF1->F1_DOC"              })
   o:TableData("SXB"   ,{"EYY"     ,"5"      ,"02"    ,""         ,""                       ,""                      ,""                      ,"SF1->F1_SERIE"            })
   o:TableData("SXB"   ,{"EYY"     ,"5"      ,"03"    ,""         ,""                       ,""                      ,""                      ,"SF1->F1_FORNECE"          })
   o:TableData("SXB"   ,{"EYY"     ,"5"      ,"04"    ,""         ,""                       ,""                      ,""                      ,"SF1->F1_LOJA"             })

Else
   //Limpa a antiga consulta
   o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA"}, 1)
   o:DelTableData("SXB" ,{"EYY"     ,"1"      ,"01"    ,"DB"       })
   o:DelTableData("SXB" ,{"EYY"     ,"2"      ,"01"    ,"01"       })
   o:DelTableData("SXB" ,{"EYY"     ,"4"      ,"01"    ,"01"       })
   o:DelTableData("SXB" ,{"EYY"     ,"4"      ,"01"    ,"02"       })
   o:DelTableData("SXB" ,{"EYY"     ,"4"      ,"01"    ,"03"       })
   o:DelTableData("SXB" ,{"EYY"     ,"4"      ,"01"    ,"04"       })
   o:DelTableData("SXB" ,{"EYY"     ,"5"      ,"01"    ,""         })
   o:DelTableData("SXB" ,{"EYY"     ,"5"      ,"02"    ,""         })
   o:DelTableData("SXB" ,{"EYY"     ,"5"      ,"03"    ,""         })
   o:DelTableData("SXB" ,{"EYY"     ,"5"      ,"04"    ,""         })
   //Implementa a nova consulta
   o:TableStruct("SXB",{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI"    ,"XB_DESCSPA"    ,"XB_DESCENG" ,"XB_CONTEM"              ,"XB_WCONTEM"})
   o:TableData(  "SXB",{"EYY"     ,"1"      ,"01"    ,"RE"       ,"N.F.s de Entrada","Fact de entrada" ,"Inbound Invoices","SD1"            ,            })
   o:TableData(  "SXB",{"EYY"     ,"2"      ,"01"    ,"01"       ,""                ,""                ,""                ,"AE110SD1F3()"   ,            })
   o:TableData(  "SXB",{"EYY"     ,"5"      ,"01"    ,""         ,""                ,""                ,""                ,"SD1->D1_DOC"    ,            })
   o:TableData(  "SXB",{"EYY"     ,"5"      ,"02"    ,""         ,""                ,""                ,""                ,"SD1->D1_SERIE"  ,            })
   o:TableData(  "SXB",{"EYY"     ,"5"      ,"03"    ,""         ,""                ,""                ,""                ,"SD1->D1_FORNECE",            })
   o:TableData(  "SXB",{"EYY"     ,"5"      ,"04"    ,""         ,""                ,""                ,""                ,"SD1->D1_LOJA"   ,            })

   o:TableStruct("SX3",{"X3_CAMPO"   ,"X3_USADO"    },2)
   o:TableData  ("SX3",{"EYY_SEQEMB" ,TODOS_MODULOS })
   o:TableData  ("SX3",{"EYY_D1ITEM" ,TODOS_MODULOS })
   o:TableData  ("SX3",{"EYY_D1PROD" ,TODOS_MODULOS })
   o:TableData  ("SX3",{"EYY_QUANT"  ,TODOS_MODULOS })
EndIf

Return