#include "fileio.ch"
#Include "protheus.ch"
#Include "folder.ch"
#Include "tbiconn.ch"
#Include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบMetodo    ณRHIMP06Verba    บAutor  ณRafael Luis da Silvaบ Data ณ 23/02/2010 บฑฑ
ฑฑฬออออออออออุออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณResponsavel em Processar a Importacao das verbas para a tabela   บฑฑ
ฑฑบ          ณSRV.    		                                                    บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณIntegracao do Modulo de RH dos Sistemas Logix X Protheus.        บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณfName  - Nome do Arquivo 						                   	 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ                                                                 บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑ27/12/2013     Daniel .A.Braga   dicionando AllTrim nos campo de Filial ฑฑ
ฑฑ                                Adicionando mensagem quando nใo encontra a emp/filial                                        ฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑ15/06/14 3ณ Luis Trombini	   ณ  		ณ Ajuste eSocial						ฑฑ
ฑฑ11/08/2015ณ Luํs Trombini    ณ TTBOQP ณ Nova carga dos fontes de integra็ใo  	ฑฑ
ฑฑ          ณ                  ณ        ณ Logix Protheus.						ฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
USER Function RHIMP06Verba(fName)
  	 Local cBuffer       := ""
    Local lEmpresaArq   := ""
    Local lFilialArq    := ""
    Local lEmpOrigem    := "00"
    Local lFilialOrigem := "00"
    Local lIncluiu 	   	:= .F.
    Local nPosIni       := 0
    Local nPosFim       := 0
    Local nPosFimFilial := 0
    Local nCount        := 0
    Local nlidos        := 0
    LOCAL cRV_cod   	  	:= ""
    LOCAL cDescErro		   := ""

	private aErro := {}

	nCount := U_RIM01Line(fName)

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Numero de registros a importar                                      ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 ProcRegua(nCount)


 FT_FUSE(fName)
 FT_FGOTOP()

	lEmpOrigem := '00'
 lFilialOrigem := '00'

 lExiste:= .T.
 While !FT_FEOF()

    cBuffer := FT_FREADLN()

	   nPosFimFilial := At("|", cBuffer)
	   lEmpresaArq      := Substr(cBuffer, 1, nPosFimFilial - 1)

    nPosIni := nPosFimFilial
    cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
    nPosFim := At("|", cBuffer)

	   lFilialArq := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
	   If Empty(lFilialArq)
	      lFilialArq := "  "
    EndIf

    IF lEmpresaArq <> lEmpOrigem .OR. lFilialArq <> lFilialOrigem
       lExiste:= .F.
    	  dbSelectArea("SM0")
       dbGoTop()

       RpcClearEnv()
       OpenSm0Excl()
       While ! Eof()
          lEmpresa:= SM0->M0_CODIGO
          lFilial := SM0->M0_CODFIL

          IF lEmpresa =  lEmpresaArq .AND. (Empty(lFilialArq) .OR. allTrim(lFilialArq) = allTrim(lFilial))
             lExiste = .T.
             SM0->(dbSkip())
             EXIT
          ENDIF
          SM0->(dbSkip())
       ENDDO
       IF lExiste == .T.
          RpcSetType(3)
          PREPARE ENVIRONMENT EMPRESA (lEmpresaArq) FILIAL (lFilialArq) MODULO "GPE" USER "ADMIN" FUNNAME "GPEA040"
          CHKFILE("SRV")
          CHKFILE("SR1")
          CHKFILE("SRQ")
          CHKFILE("SRC")
          CHKFILE("SRD")
          CHKFILE("SRT")
          CHKFILE("SRI")
          CHKFILE("SRK")
          CHKFILE("SP9")
          CHKFILE("SRR")
          CHKFILE("SRZ")
          CHKFILE("SPB")
          CHKFILE("SRC")
          CHKFILE("SCC")

         IF lEmpresaArq <> lEmpOrigem
            //EXCLUSAO DE TODOS OS REGISTROS PARA REALIZAR A IMPORTACAO
	           dbSelectArea("SRV")
	           dbSetOrder(1)
	           dbgotop()
	           WHILE !EOF()
	            	RecLock("SRV",.F.,.T.)
	            	dbDelete()
	 	           MsUnlOCK()
	 	           dbSkip()
	           ENDDO
	        ENDIF

       ELSE
          lIncluiu := .F.
          cDescErro := "Verbas cujo c๓digo da empresa igual a " + AllTrim(lEmpresaArq)+'/'+ AllTrim(lFilialArq)+" nใo foram importados."
		  aAdd(aErro,cDescErro)
       ENDIF

   ENDIF


    IF lExiste == .T.

       //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	    	 //ณ Incrementa a regua                                                  ณ
		     //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	    	 nlidos += 1
       lIncluiu := .T.



      	nPosIni := At("|", cBuffer)
      	cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
      	nPosFim := At("|", cBuffer)

      	cRV_cod    := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))

      	dbSelectArea("SRV")
	      dbSetOrder(1)
		     RecLock("SRV", .T.)


    		 IF 1 == nPosFimFilial
    	     	RV_FILIAL := ""
	      ELSE
  	        RV_FILIAL := lFilialArq
       EndIf

	    	 IF (nPosIni + 1) == nPosFim
	        RV_COD    := ""
	      Else
	         RV_COD    := cRV_cod
	      EndIf

	    	 nPosIni := At("|", cBuffer)
	    	 cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	    	 nPosFim := At("|", cBuffer)

	    	 If (nPosIni + 1) == nPosFim
	         	RV_DESC := ""
	    	 Else
	         	RV_DESC := Substr(cBuffer, nPosIni + 1, nPosFim  - (nPosIni + 1))
	    	 EndIf

	    	 nPosIni := At("|", cBuffer)
	    	 cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	    	 nPosFim := At("|", cBuffer)

	    	 If (nPosIni + 1) == nPosFim
	         	RV_TIPOCOD := ""
	    	 Else
            	RV_TIPOCOD := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
	    	 EndIf

	    	 nPosIni := At("|", cBuffer)
	    	 cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	    	 nPosFim := At("|", cBuffer)

	    	 If (nPosIni + 1) == nPosFim
	         	RV_TIPO := ""
	    	 Else
           RV_TIPO := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
	    	 EndIf

       nPosIni := At("|", cBuffer)
	    	 cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	    	 nPosFim := At("|", cBuffer)

	    	 If (nPosIni + 1) == nPosFim
          RV_PERC:= 0
       ELSE
           RV_PERC := val(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)))
       ENDIF

       nPosIni := At("|", cBuffer)
	    	 cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	    	 nPosFim := At("|", cBuffer)

	    	 If (nPosIni + 1) == nPosFim
          RV_LCTOP:= ""
       ELSE
           RV_LCTOP := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
       ENDIF

       nPosIni := At("|", cBuffer)
	    	 cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	    	 nPosFim := At("|", cBuffer)

	    	 If (nPosIni + 1) == nPosFim
           RV_MED13:= ""
       ELSE
           RV_MED13 := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
       ENDIF

       nPosIni := At("|", cBuffer)
	    	 cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	    	 nPosFim := At("|", cBuffer)

	    	 If (nPosIni + 1) == nPosFim
          RV_MEDFER:= ""
       ELSE
           RV_MEDFER := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
       ENDIF

       nPosIni := At("|", cBuffer)
	    	 cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	    	 nPosFim := At("|", cBuffer)

	    	 If (nPosIni + 1) == nPosFim
          RV_MEDAVI:= ""
       ELSE
          RV_MEDAVI := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
       ENDIF

       nPosIni := At("|", cBuffer)
	    	 cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	    	 nPosFim := At("|", cBuffer)

	    	 If (nPosIni + 1) == nPosFim
          RV_CODFOL:= ""
       ELSE
           RV_CODFOL := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
       ENDIF

       nPosIni := At("|", cBuffer)
	    	 cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	    	 nPosFim := At("|", cBuffer)

	    	 If (nPosIni + 1) == nPosFim
          RV_INSS:= ""
       ELSE
           RV_INSS := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
       ENDIF

       nPosIni := At("|", cBuffer)
	    	 cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	    	 nPosFim := At("|", cBuffer)

	    	 If (nPosIni + 1) == nPosFim
          RV_IR:= ""
       ELSE
           RV_IR := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
       ENDIF

       nPosIni := At("|", cBuffer)
	    	 cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	    	 nPosFim := At("|", cBuffer)

	    	 If (nPosIni + 1) == nPosFim
          RV_FGTS:= ""
       ELSE
           RV_FGTS := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
       ENDIF

       nPosIni := At("|", cBuffer)
	    	 cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	    	 nPosFim := At("|", cBuffer)

	    	 If (nPosIni + 1) == nPosFim
          RV_REF13:= ""
       ELSE
           RV_REF13 := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
       ENDIF

       nPosIni := At("|", cBuffer)
	    	 cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	    	 nPosFim := At("|", cBuffer)

	    	 If (nPosIni + 1) == nPosFim
          RV_REFFER:= ""
       ELSE
           RV_REFFER := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
       ENDIF

       nPosIni := At("|", cBuffer)
	    	 cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	    	 nPosFim := At("|", cBuffer)

	    	 If (nPosIni + 1) == nPosFim
          RV_ADIANTA:= ""
       ELSE
           RV_ADIANTA := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
       ENDIF

       nPosIni := At("|", cBuffer)
	      cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	      nPosFim := At("|", cBuffer)

	      IF (nPosIni + 1) == nPosFim
          RV_PERICUL:= ""
       ELSE
            RV_PERICUL := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
       ENDIF

       nPosIni := At("|", cBuffer)
	      cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	      nPosFim := At("|", cBuffer)

	      IF (nPosIni + 1) == nPosFim
          RV_INSALUBR:= ""
       ELSE
            RV_INSALUBR := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
       ENDIF

       nPosIni := At("|", cBuffer)
	      cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	      nPosFim := At("|", cBuffer)

	      IF (nPosIni + 1) == nPosFim
           RV_SINDICA:= ""
       ELSE
            RV_SINDICA := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
       ENDIF

       nPosIni := At("|", cBuffer)
	      cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	      nPosFim := At("|", cBuffer)

	      IF (nPosIni + 1) == nPosFim
          RV_SALFAMI:= ""
       ELSE
            RV_SALFAMI := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
       ENDIF

       nPosIni := At("|", cBuffer)
	      cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	   	  nPosFim := At("|", cBuffer)

	   	  If (nPosIni + 1) == nPosFim
          RV_DEDINSS:= ""
       ELSE
            RV_DEDINSS := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
       ENDIF

       nPosIni := At("|", cBuffer)
	    	 cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	    	 nPosFim := At("|", cBuffer)

	    	 If (nPosIni + 1) == nPosFim
          RV_RAIS:= ""
       ELSE
           RV_RAIS := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
       ENDIF

       nPosIni := At("|", cBuffer)
	    	 cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	    	 nPosFim := At("|", cBuffer)

	    	 If (nPosIni + 1) == nPosFim
          RV_DIRF:= ""
       ELSE
          RV_DIRF := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
       ENDIF

	   //-----------------------Codigo Natureza------------------//
       nPosIni := At("|", cBuffer)
	   cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	   nPosFim := At("|", cBuffer)

	   If (nPosIni + 1) == nPosFim
          RV_NATUREZ:= ""
       ELSE
          RV_NATUREZ := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
       ENDIF

	   //-----------------------DSR para Hora Extra------------------//
	   
       nPosIni := At("|", cBuffer)
	   cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	   nPosFim := At("|", cBuffer)

	   If (nPosIni + 1) == nPosFim
          RV_DSRHE:= ""
       ELSE
          RV_DSRHE := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
       ENDIF


	   //-----------------------Media 13ฐ Salario------------------//
	   
       nPosIni := At("|", cBuffer)
	   cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	   nPosFim := At("|", cBuffer)

	   If (nPosIni + 1) == nPosFim
          RV_MED13:= ""
       ELSE
          RV_MED13 := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
       ENDIF


	   //-----------------------Media Ferias------------------//
	   
       nPosIni := At("|", cBuffer)
	   cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	   nPosFim := At("|", cBuffer)

	   If (nPosIni + 1) == nPosFim
          RV_MEDFER:= ""
       ELSE
          RV_MEDFER := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
       ENDIF



	   //-----------------------Media Aviso Previo------------------//
	   
       nPosIni := At("|", cBuffer)
	   cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	   nPosFim := At("|", cBuffer)

	   If (nPosIni + 1) == nPosFim
          RV_MEDAVI:= ""
       ELSE
          RV_MEDAVI := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
       ENDIF


	   //-----------------------Incidencia INSS------------------//
	   
       nPosIni := At("|", cBuffer)
	   cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	   nPosFim := At("|", cBuffer)

	   If (nPosIni + 1) == nPosFim
          RV_INCCP:= ""
       ELSE
          RV_INCCP := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
       ENDIF



	   //-----------------------Incidencia IRRF------------------//
	   
       nPosIni := At("|", cBuffer)
	   cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	   nPosFim := At("|", cBuffer)

	   If (nPosIni + 1) == nPosFim
          RV_INCIRF:= ""
       ELSE
          RV_INCIRF := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
       ENDIF


	   //-----------------------Incidencia FGTS------------------//
	   
       nPosIni := At("|", cBuffer)
	   cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	   nPosFim := At("|", cBuffer)

	   If (nPosIni + 1) == nPosFim
          RV_INCFGTS:= ""
       ELSE
          RV_INCFGTS := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
       ENDIF

	   //-----------------------Incidencia Sindicato------------------//
	   
       nPosIni := At("|", cBuffer)
	   cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	   nPosFim := At("|", cBuffer)

	   If (nPosIni + 1) == nPosFim
          RV_INCSIND:= ""
       ELSE
          RV_INCSIND := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
       ENDIF

	   //-----------------------Tipo Processo contra Previdencia------------------//
	   
       nPosIni := At("|", cBuffer)
	   cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	   nPosFim := At("|", cBuffer)

	   If (nPosIni + 1) == nPosFim
          RV_TPPROCP:= ""
       ELSE
          RV_TPPROCP := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
       ENDIF

	   //-----------------------Tipo Processo contra Receita------------------//
	   
       nPosIni := At("|", cBuffer)
	   cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	   nPosFim := At("|", cBuffer)

	   If (nPosIni + 1) == nPosFim
          RV_TPPIRRF:= ""
       ELSE
          RV_TPPIRRF := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
       ENDIF

	   //-----------------------Tipo Processo contra CEF------------------//
	   
       nPosIni := At("|", cBuffer)
	   cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	   nPosFim := At("|", cBuffer)

	   If (nPosIni + 1) == nPosFim
          RV_TPPFGTS:= ""
       ELSE
          RV_TPPFGTS := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
       ENDIF

	   //-----------------------Tipo Processo contra Sindicato------------------//
	   
       nPosIni := At("|", cBuffer)
	   cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	   nPosFim := At("|", cBuffer)

	   If (nPosIni + 1) == nPosFim
          RV_TPPSIND:= ""
       ELSE
          RV_TPPSIND := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
       ENDIF

	   //-----------------------Numero  Processo contra INSS------------------//
	   
       nPosIni := At("|", cBuffer)
	   cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	   nPosFim := At("|", cBuffer)

	   If (nPosIni + 1) == nPosFim
          RV_NRPROCP:= ""
       ELSE
          RV_NRPROCP := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
       ENDIF


	   //-----------------------Numero  Processo contra IRRF------------------//
	   
       nPosIni := At("|", cBuffer)
	   cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	   nPosFim := At("|", cBuffer)

	   If (nPosIni + 1) == nPosFim
          RV_NRPIRRF:= ""
       ELSE
          RV_NRPIRRF := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
       ENDIF


	   //-----------------------Numero  Processo contra FGTS------------------//
	   
       nPosIni := At("|", cBuffer)
	   cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	   nPosFim := At("|", cBuffer)

	   If (nPosIni + 1) == nPosFim
          RV_NRPFGTS:= ""
       ELSE
          RV_NRPFGTS := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
       ENDIF


	   //-----------------------Numero  Processo contra Sindicato------------------//
	   
       nPosIni := At("|", cBuffer)
	   cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	   nPosFim := At("|", cBuffer)

	   If (nPosIni + 1) == nPosFim
          RV_NRPSIND:= ""
       ELSE
          RV_NRPSIND := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
       ENDIF


 //-----------------------Decisใo INSS------------------//
	   
       nPosIni := At("|", cBuffer)
	   cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	   nPosFim := At("|", cBuffer)

	   If (nPosIni + 1) == nPosFim
          RV_EXPROCP:= ""
       ELSE
          RV_EXPROCP := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
       ENDIF


	      MSUnLock()
	      IncProc()
		  EndIf

		  lEmpOrigem := lEmpresaArq
    lFilialOrigem := lFilialArq

  	 FT_FSKIP()
 ENDDO
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Libera o arquivo                                                    ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 U_RIM01ERA(aErro)
 FT_FUSE()
return