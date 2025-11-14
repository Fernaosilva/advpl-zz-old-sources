#include "fileio.ch"
#Include "protheus.ch"
#Include "folder.ch"
#Include "tbiconn.ch"
#Include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบMetodo    ณRHIMP22         บAutor  ณSidney de Oliveira  บ Data ณ 17/10/2013 บฑฑ
ฑฑฬออออออออออุออออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDesc.     ณResponsavel em Processar a Importacao d para a tabela            บฑฑ
ฑฑบ          ณTabela CTD.                                                      บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณIntegracao do Modulo de RH dos Sistemas Logix X Protheus.        บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณfName - Nome do Arquivo                                          บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ                                                                 บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑ27/12/2013 ณ Daniel .A.Braga ณ TIEAUH ณ Acerto nos valores  monetแrios        ฑฑ
ฑฑ			 ณ				   ณ		ณAdicionando AllTrim nos campo de Filialฑฑ											
ฑฑ			 ณ				   ณ		ณAdicionando msg quando nใo encontra	ฑฑ
ฑฑ			 ณ				   ณ		ณ a emp/filial							ฑฑ					
ฑฑ11/08/2015 ณ Luํs Trombini   ณ TTBOQP ณ Nova carga dos fontes de integra็ใo  	ฑฑ
ฑฑ           ณ                 ณ        ณ Logix Protheus.						ฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
user Function RHIMP22ItemContab(fName)

    Local cBuffer       := ""
    Local lEmpresaArq   := ""
    Local lFilialArq    := ""
    Local lEmpOrigem    := ""
    Local lFilialOrigem := ""
    Local cCusto        := ""
    Local cData         := ""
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
    LOCAL cDescErro	    := ""
    Local aCampos       := {}
    LOCAL lErroAuto 	:= .F.
    PRIVATE aErro       := {}
    PRIVATE lMsErroAuto := .F.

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
          If lExiste == .T.
             RpcSetType(3)
             PREPARE ENVIRONMENT EMPRESA (lEmpresa) FILIAL (lFilial) MODULO "ADM" USER "ADMIN" FUNNAME "CTBA040"
             CHKFILE("CTD")
          Else
             lIncluiu := .F.
             cDescErro := "Tabela cujo c๓digo da empresa igual a " + AllTrim(lEmpresaArq)+'/'+ AllTrim(lFilialArq)+" nใo foram importados."
             aAdd(aErro,cDescErro)
          Endif
       EndIf
	   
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

          cItem := Substr(cBuffer, nPosIni + 1, nPosFim - (nPosIni + 1))
          
          //--------------------Filial
	      
	      If 1 == nPosFimFilial
	           aAdd(aCampos,{'CTD_FILIAL','',NIL})
	      ELSE
	           aAdd(aCampos,{'CTD_FILIAL',lFilialArq,NIL})
	      ENDIF
          
          //--------------------ITEM
	      IF (nPosIni + 1) == nPosFim
	         aAdd(aCampos,{'CTD_ITEM','',NIL})
	      ELSE
	       	 aAdd(aCampos,{'CTD_ITEM',cItem,NIL})
	      ENDIF
          
          //-------------------Descri็ใo
	      nPosIni := At("|", cBuffer)
	      cBuffer := Stuff(cBuffer, nPosIni, 1, ";")
	      nPosFim := At("|", cBuffer)

	      If (nPosIni + 1) == nPosFim
	          aAdd(aCampos,{'CTD_DESC01','',NIL})
	      ELSE
	          aAdd(aCampos,{'CTD_DESC01',Substr(cBuffer, nPosIni + 1, nPosFim  - (nPosIni + 1)),NIL})
          ENDIF
	      
	      // VALORES FIXOS
	      aAdd(aCampos,{'CTD_CLASSE',"2",NIL})

	      aAdd(aCampos,{'CTD_NORMAL',"2",NIL})
	      
	      
          Begin Transaction
	        
	        lMsErroAuto := .F.
    	    DBSelectArea("CTD")
        	DBSetOrder(1)

         	If DbSeek(xFilial('CTD') + aCampos[2][2])
             	MSExecAuto({|x,y| CTBA040(x,y)},aCampos,4)
         	Else
              	MSExecAuto({|x,y| CTBA040(x,y)},aCampos,3)
         	EndIf

         	If lMsErroAuto
           		DisarmTransaction()
	    		aLog := GetAutoGrLog()
            	Aeval(aLog, { |x| aAdd(aErro, x)  } )
     	    EndIf
          End Transaction
		  IncProc()
      	EndIf
    

        If ((lEmpOrigem <> lEmpresaArq) .OR. (lFilialOrigem <> lFilialArq))  .AND. lIncluiu == .F.
            cDescErro := "Itens Contแbeis cujo c๓digo da empresa/filial igual a " + alltrim(lEmpresaArq)+'/'+alltrim(lFilialArq)+" nใo foram importados."
            //U_RIM01ERR(cDescErro)
            aAdd(aErro,cDescErro)
        EndIf

     	FT_FSKIP()

     	lEmpOrigem := lEmpresaArq
        lFilialOrigem  := lFilialArq
    EndDo
    
    U_RIM01ERA(aErro)
    //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
    //ณ Libera o arquivo                                                    ณ
    //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    FT_FUSE()
return