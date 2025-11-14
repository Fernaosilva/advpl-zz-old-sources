#include "fileio.ch"
#Include "protheus.ch"
#Include "folder.ch"
#Include "tbiconn.ch"
#Include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบMetodo    RHIMP03CCusto        บAutor  ณRafael F. B.        บ Data ณ 27/08/2009 บฑฑ
ฑฑฬออออออออออุออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณResponsavel em Processar a Importacao do Centro de Custos da     บฑฑ
ฑฑบ          ณTabela CTT.                                                      บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณIntegracao do Modulo de RH dos Sistemas Logix X Protheus.        บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณfName  - Nome do Arquivo 						                   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ                                                                 บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑ27/12/2013   Daniel .A.Braga  Adicionando AllTrim nos campo de Filial         ฑฑ
ฑฑ                              Adicionando mensagem quando nใo encontra a 		ฑฑ
ฑฑ								emp/filial										ฑฑ
ฑฑศอออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑ15/06/14  ณ Luis Trombini	   ณ 		ณ Ajuste eSocial						ฑฑ
ฑฑ10/06/15  ณ Renan Borges	    ณTSMDTY	ณ Ajuste para mostrar log de ocorr๊n-   ฑฑ
ฑฑ			ณ					ณ		ณ cias corretamente, caso de algum erro ฑฑ
ฑฑ			ณ					ณ		ณ na rotina automแtica.                 ฑฑ
ฑฑ11/08/2015ณ Luํs Trombini    ณ TTBOQP ณ Nova carga dos fontes de integra็ใo  	ฑฑ
ฑฑ          ณ                  ณ        ณ Logix Protheus.						ฑฑ
ฑฑ14/10/2015ณ Christiane Vieiraณ TTHNVM ณ Corre็ใo da importa็ใo dos campos do  ฑฑ
ฑฑ          ณ                  ณ        ณ eSocial CTT_CODMUN e CTT_TIPO2		ฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
USER Function RHIMP03CCusto(fName)

Local cBuffer       := ""
Local lEmpresaArq   := ""
Local lFilialArq    := ""
Local lEmpOrigem    := ""
Local lFilialOrigem := ""
Local cCusto        := ""
Local cData         := ""
Local cTipoLot		:= ""
Local nPosIni       := 0
Local nPosFim       := 0
Local nPosFimFilial := 0
Local nCount        := 0
Local nlidos        := 0
LOCAL lIncluiu      := .F.
LOCAL lExiste       := .F.
LOCAL cITOBRG       := ""
LOCAL cCLOBRG       := ""
LOCAL cACITEM       := ""
LOCAL cACCLVL       := ""
LOCAL cBLOQ         := ""
LOCAL cDescErro		   := ""
Local aCampos       := {}
LOCAL lErroAuto 		  := .F.
PRIVATE aErro       := {}
PRIVATE lMsErroAuto   := .F.
PRIVATE lAutoErrNoFile	:= .F.
Private lPicFormat  := 	(Upper(GetSrvProfString("PictFormat", "DEFAULT")) == "DEFAULT")

nCount := U_RIM01Line(fName)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Numero de registros a importar                                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ProcRegua(nCount)

FT_FUSE(fName)
FT_FGOTOP()

lEmpOrigem := '00'
lFilialOrigem := '00'

WHILE !FT_FEOF()
	   cBuffer := FT_FREADLN()

       nPosFimFilial := At("|", cBuffer)
       lEmpresaArq      := Substr(cBuffer, 1, nPosFimFilial - 1)

   	   nPosIni := nPosFimFilial
       cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
   	   nPosFim := At("|", cBuffer)

       lFilialArq := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
       IF Empty(lFilialArq)
          lFilialArq := "  "
       ENDIF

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
                lExiste := .T.
                SM0->(dbSkip())
                EXIT
             ENDIF
             SM0->(dbSkip())
          ENDDO

          IF lExiste == .T.
             RpcSetType(3)
             PREPARE ENVIRONMENT EMPRESA (lEmpresaArq) FILIAL (lFilialArq) MODULO "CTB" USER "ADMIN" FUNNAME "CTBA030"
             CHKFILE("CTT")
             CHKFILE("ST3")
             CHKFILE("CT3")
             CHKFILE("QAD")
             CHKFILE("SB1")
             CHKFILE("SRA")
             CHKFILE("SRD")
             CHKFILE("SRC")
             CHKFILE("SHB")
             CHKFILE("SH1")
             CHKFILE("SQB")
             CHKFILE("CW8")
             CHKFILE("SYP")
          ELSE
             lIncluiu := .F.
             cDescErro := "Centro de Custos cujo c๓digo da empresa igual a " + AllTrim(lEmpresaArq)+'/'+ AllTrim(lFilialArq)+" nใo foram importados."
	         aAdd(aErro,cDescErro)
          ENDIF

       ENDIF

       IF lExiste == .T.
	         //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
          //ณ Incrementa a regua                                                  ณ
	         //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
          nlidos += 1
          lIncluiu := .T.
          aCampos := {}
          nPosIni := At("|", cBuffer)
          cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
          nPosFim := At("|", cBuffer)

          cCusto := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
             //--------------------Filial
          If 1 == nPosFimFilial
             aAdd(aCampos,{'CTT_FILIAL','',NIL})
          ELSE
             aAdd(aCampos,{'CTT_FILIAL',lFilialArq,NIL})
          ENDIF
             //--------------------Centro de Custo
          IF (nPosIni + 1) == nPosFim
             aAdd(aCampos,{'CTT_CUSTO','',NIL})
          ELSE
             aAdd(aCampos,{'CTT_CUSTO',cCusto,NIL})
          ENDIF
             //-------------------Descri็ใo
	      nPosIni := At("|", cBuffer)
	      cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	      nPosFim := At("|", cBuffer)

	      If (nPosIni + 1) == nPosFim
	        	aAdd(aCampos,{'CTT_DESC01','',NIL})
	      ELSE
	           aTam := TAMSX3("CTT_DESC01")
	           IF aTam[1] < length(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)))
	              cDescErro := "Centro de Custo: "+AllTrim(lEmpresaArq)+'/'+AllTrim(lFilialArq)+'/'+AllTrim(cCusto)+" - Nใo foi importado para a tabela. Alterar o tamanho do campo no Configurador."
		             //U_RIM01ERR(cDescErro)
		             aAdd(aErro,cDescErro)
		             lIncluiu := .F.
		       ELSE
        	        aAdd(aCampos,{'CTT_DESC01',Substr(cBuffer, nPosIni + 1, nPosFim  - (nPosIni + 1)),NIL})
         	   ENDIF
	      EndIf

	      nPosIni := At("|", cBuffer)
	      cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	      nPosFim := At("|", cBuffer)
          //-------------Bloqueio
	      If (nPosIni + 1) == nPosFim
	       	cBLOQ := CriaVar("CTT_BLOQ")
	       	aAdd(aCampos,{'CTT_BLOQ',cBLOQ,NIL})
	      Else
	        aAdd(aCampos,{'CTT_BLOQ',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
	      ENDIF
          //--------------Nome
	      nPosIni := At("|", cBuffer)
	      cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	      nPosFim := At("|", cBuffer)

	      If (nPosIni + 1) == nPosFim
	       	aAdd(aCampos,{'CTT_NOME','',NIL})
	      ELSE
	        aTam := TAMSX3("CTT_NOME")
	        IF aTam[1] < length(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)))
	           cDescErro := "Centro de Custo: "+AllTrim(lEmpresaArq)+'/'+AllTrim(lFilialArq)+'/'+AllTrim(cCusto)+" - Nใo foi importado para a tabela. Alterar o tamanho do campo Nome do Tomador (CTT_NOME). Tam. Protheus:" + ALLTRIM(AllToChar(aTam[1]))+ " Tam. Sist. Ext:"+ ALLTRIM(AllToChar(length(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))))) + "."
			   aAdd(aErro,cDescErro)
			   lIncluiu := .F.
			ELSE
	           aAdd(aCampos,{'CTT_NOME',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
            ENDIF
	      ENDIF
         
          //---------------Endere็o
          nPosIni := At("|", cBuffer)
	      cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	      nPosFim := At("|", cBuffer)
          cEnd    := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
	      If (nPosIni + 1) == nPosFim
	       	aAdd(aCampos,{'CTT_ENDER','',NIL})
	      ELSE
	        aTam := TAMSX3("CTT_ENDER")
	        IF aTam[1] < length(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)))
	           cDescErro := "Centro de Custo: "+AllTrim(lEmpresaArq)+'/'+AllTrim(lFilialArq)+'/'+AllTrim(cCusto)+" - Nใo foi importado para a tabela. Alterar o tamanho do campo Endere็o do Tomador (CTT_ENDER). Tam. Protheus:" + ALLTRIM(AllToChar(aTam[1]))+ " Tam. Sist. Ext:"+ ALLTRIM(AllToChar(length(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))))) + "."
		       aAdd(aErro,cDescErro)
		       lIncluiu := .F.
		    ELSE
               aAdd(aCampos,{'CTT_ENDER',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
            ENDIF
	      ENDIF
	
		  If len(cend) < 1
	       	aAdd(aCampos,{'CTT_LOGRDS','',NIL})
	      Else
	        aAdd(aCampos,{'CTT_LOGRDS',cEnd,NIL})
	      ENDIF
	
	      nPosIni := At("|", cBuffer)
	      cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	      nPosFim := At("|", cBuffer)

	      If (nPosIni + 1) == nPosFim
	       	 aAdd(aCampos,{'CTT_BAIRRO','',NIL})
	      Else
	         aAdd(aCampos,{'CTT_BAIRRO',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
	      ENDIF

	      nPosIni := At("|", cBuffer)
	      cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	      nPosFim := At("|", cBuffer)

	      If (nPosIni + 1) == nPosFim
	       	aAdd(aCampos,{'CTT_CEP','',NIL})
	      Else
	        aAdd(aCampos,{'CTT_CEP',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
	      ENDIF

	      nPosIni := At("|", cBuffer)
	      cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	      nPosFim := At("|", cBuffer)

	      If (nPosIni + 1) == nPosFim
	       	aAdd(aCampos,{'CTT_MUNIC','',NIL})
	      Else
	        aAdd(aCampos,{'CTT_MUNIC',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
	      ENDIF

	      nPosIni := At("|", cBuffer)
	      cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	      nPosFim := At("|", cBuffer)

	      If (nPosIni + 1) == nPosFim
	       	aAdd(aCampos,{'CTT_ESTADO','',NIL})
	      Else
	        aAdd(aCampos,{'CTT_ESTADO',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
	      ENDIF
          CESTADO:= Alltrim(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)))

	      nPosIni := At("|", cBuffer)
	      cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	      nPosFim := At("|", cBuffer)

	      If (nPosIni + 1) == nPosFim
	       	aAdd(aCampos,{'CTT_TIPO','',NIL})
	      Else
	        aAdd(aCampos,{'CTT_TIPO',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
	      ENDIF

	      nPosIni := At("|", cBuffer)
	      cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	      nPosFim := At("|", cBuffer)
	   	  cCei2   := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
	      If (nPosIni + 1) == nPosFim
	       	aAdd(aCampos,{'CTT_CEI','',NIL})
	      Else
	        aAdd(aCampos,{'CTT_CEI',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
	      ENDIF

	      If len(cCei2) < 1
	       	aAdd(aCampos,{'CTT_CEI2','',NIL})
	      Else
	        aAdd(aCampos,{'CTT_CEI2',cCei2,NIL})
	      ENDIF

        //--------------------codigo logradouro---------------------//
        
            
 		  nPosIni := At("|", cBuffer)
	      cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	      nPosFim := At("|", cBuffer)

	      If (nPosIni + 1) == nPosFim
	       	aAdd(aCampos,{'CTT_LOGRTP','',NIL})
	      Else
	        aAdd(aCampos,{'CTT_LOGRTP',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
	      ENDIF */
	          
	      //--------------------Tipo Lota็ใo---------------------//
           
		  nPosIni := At("|", cBuffer)
	      cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	      nPosFim := At("|", cBuffer)
	      cTipoLot:= Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))

	      If (nPosIni + 1) == nPosFim
	       	aAdd(aCampos,{'CTT_TPLOT','',NIL})
	      Else
	        aAdd(aCampos,{'CTT_TPLOT',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
	      ENDIF
 */				
		 //--------------------Tipo de Inscri็ใo---------------------//
            
 		  nPosIni := At("|", cBuffer)
	      cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	      nPosFim := At("|", cBuffer)

	      If (nPosIni + 1) == nPosFim
	       	aAdd(aCampos,{'CTT_TPINPR','',NIL})
	      Else
	        aAdd(aCampos,{'CTT_TPINPR',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
	      ENDIF	
*/	          
 		  //--------------------Numero de Inscri็ใo---------------------//
            
 		  nPosIni := At("|", cBuffer)
	      cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	      nPosFim := At("|", cBuffer)

	      If (nPosIni + 1) == nPosFim
	       	aAdd(aCampos,{'CTT_NRINPR','',NIL})
	      Else
	        aAdd(aCampos,{'CTT_NRINPR',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
	      ENDIF	
*/	          
		  //--------------------Codigo Municipio---------------------//
            
 		  nPosIni := At("|", cBuffer)
	      cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	      nPosFim := At("|", cBuffer)
	      cMunic := Substr(cBuffer, nPosIni + 3, nPosFim - (nPosIni + 3))
	          
	      If (nPosIni + 1) == nPosFim
	         	aAdd(aCampos,{'CTT_CODMUN','',NIL})
	      Else
	           aAdd(aCampos,{'CTT_CODMUN',cMunic,NIL})
	      ENDIF	
*/	          
	          
	      //--------------------Tipo Tomador---------------------//
            
 		  nPosIni := At("|", cBuffer)
	      cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	      nPosFim := At("|", cBuffer)
          ctipo2 := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
		  if ctipo2="T"
             If cTipoLot $ "03|07"	
             	cTipo2 := "2"
             Else
             	cTipo2 := "1"
             Endif
          Elseif ctipo2="O"   
             cTipo2 := "4"
          Endif   
          If (nPosIni + 1) == nPosFim
	         	aAdd(aCampos,{'CTT_TIPO2','',NIL})
	      Else
	          aAdd(aCampos,{'CTT_TIPO2',ctipo2,NIL})
	      ENDIF	
	          
*/	          
	          
	      //--------------------Numero logradouro---------------------//
            
 		  nPosIni := At("|", cBuffer)
	      cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	      nPosFim := At("|", cBuffer)

	      If (nPosIni + 1) == nPosFim
	       	aAdd(aCampos,{'CTT_LOGRNR','',NIL})
	      Else
	        aAdd(aCampos,{'CTT_LOGRNR',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
	      ENDIF	
*/	          
	          
         //--------------------Codigo FPAS---------------------//
            
		  nPosIni := At("|", cBuffer)
	      cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	      nPosFim := At("|", cBuffer)

	      If (nPosIni + 1) == nPosFim
	       	aAdd(aCampos,{'CTT_FPAS','',NIL})
	      Else
	        aAdd(aCampos,{'CTT_FPAS',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
	      ENDIF	
	          
*/		          
          //--------------------Codigo Terceiros---------------------//
            
		  nPosIni := At("|", cBuffer)
	      cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	      nPosFim := At("|", cBuffer)

	      If (nPosIni + 1) == nPosFim
	       	aAdd(aCampos,{'CTT_CODTER','',NIL})
	      Else
	        aAdd(aCampos,{'CTT_CODTER',Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)),NIL})
	      ENDIF	
*/	          
          //--------------------Aliquota FAP---------------------//
            
		  nPosIni := At("|", cBuffer)
	      cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	      nPosFim := At("|", cBuffer)
	      nvalfap :=Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
 	      If (nPosIni + 1) == nPosFim
	       	aAdd(aCampos,{'CTT_FAP',0.00,NIL})
	      Else
			aAdd(aCampos,{'CTT_FAP',If(lPicFormat,Val(STRTRAN(nvalfap,',','.')),Val(STRTRAN(nvalfap,'.',','))),NIL})
	        //aAdd(aCampos,{'CTT_FAP',VAL(aLLTRIM(Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1)))),NIL})
	      ENDIF	
  	          
		          
       	  //--------------------Percentual RAT---------------------//
          
		  nPosIni := At("|", cBuffer)
	      cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	      nPosFim := At("|", cBuffer)
		  nvalrat :=Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
	      If (nPosIni + 1) == nPosFim
	       	aAdd(aCampos,{'CTT_PERRAT',0.00,NIL})
	      Else
	        aAdd(aCampos,{'CTT_PERRAT',If(lPicFormat,Val(STRTRAN(nvalrat,',','.')),Val(STRTRAN(nvalrat,'.',','))),NIL})
	      ENDIF	*/
		          
	      cCLASSE  := CriaVar("CTT_CLASSE")
          aAdd(aCampos,{'CTT_CLASSE',cCLASSE,NIL})

	      cITOBRG := CriaVar("CTT_ITOBRG")
	      aAdd(aCampos,{'CTT_ITOBRG',cITOBRG,NIL})

	      cCLOBRG := CriaVar("CTT_CLOBRG")
	      aAdd(aCampos,{'CTT_CLOBRG',cCLOBRG,NIL})

	      cACITEM := CriaVar("CTT_ACITEM")
	      aAdd(aCampos,{'CTT_ACITEM',cACITEM,NIL})

	      cACCLVL := CriaVar("CTT_ACCLVL")
	      aAdd(aCampos,{'CTT_ACCLVL',cACCLVL,NIL})

	      MSUnLock()
	      IncProc()
	   ENDIF

	   IF  lIncluiu == .T.
	       Begin Transaction
		   lMsErroAuto := .F.
		   lAutoErrNoFile := .T.		// Variavel utilizada na fun็ใo AutoGrLog(), para gera็ใo do Log de Erro
	       DBSelectArea("CTT")
           DBSetOrder(1)
           If !DbSeek(xFilial('CTT') + aCampos[2,2])
               MSExecAuto({|x,y| CTBA030(x,y)},aCampos,3)
           ELSE
               MSExecAuto({|x,y| CTBA030(x,y)},aCampos,4)
           EndIf

           IF lMsErroAuto
               DisarmTransaction()
               lMsErroAuto := .F.
               lAutoErrNoFile := .F.
               aLog := GetAutoGrLog()
   		       Aeval(aLog, { |x| aAdd(aErro, x)  } )
           ENDIF
      	   END Transaction
       ENDIF
 
       lEmpOrigem := lEmpresaArq
       lFilialOrigem := lFilialArq
  	   FT_FSKIP()
ENDDO
    
U_RIM01ERA(aErro)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Libera o arquivo                                                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
FT_FUSE()
RETURN
