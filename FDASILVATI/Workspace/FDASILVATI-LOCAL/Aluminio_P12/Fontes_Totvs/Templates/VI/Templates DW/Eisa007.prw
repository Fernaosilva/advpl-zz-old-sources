//#include "rwmake.ch"
#include "topconn.ch"
#include "fivewin.ch"
#include "tbiconn.ch"

Template Function EISA007(ParWF)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ EISA007  ³ Autor ³ Joao Marcelo Selleiro        ³ 07/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Criacao de um cubo que armazena a folha de pagamento por   ³±±
±±³           ³ por Periodo                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ EIS                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

//----------------------- MONTA PARAMETROS SX6


//----------------------- TELA DE ENTRADA VIA MENU    

If Select("SX6") <> 0 
    cPerg     := 'EISA07'
//	ValidPerg()
	IF !Pergunte(cPerg,.T.)
		RETURN
	ENDIF

    If !MsgYesNo("Deseja Gerar o Arquivo?","Analise de Folha de Pagamento")
      Return .f.
    Endif
	
    _cPerIni    := MV_PAR01
    _cPerFim    := MV_PAR02
ELSE

  Prepare Environment Empresa ParWF[1] Filial ParWf[2]
  aParam     := ParWF
  IF Len(aParam) < 3  // Se nao houver parametros no sistema utilizar
    _cPerIni    := STRZERO(YEAR(dDATABASE),4) + '01'
    _cPerFim    := STRZERO(YEAR(dDATABASE),4) + '12'
  ELSE                                     	
    _cPerIni    := aParam[3]
    _cPerFim    := aParam[4]
  ENDIF
ENDIF

//ChkTemplate("VIFOLHA")

aPARAM   := {"MV_EISDIR","C","Especifico EIS","Contem o diretório a ser gerado Dbf's ","para os cubos de EIS","\EIS\"}
IF !ExisteSX6(aParam[1])
    SaveMv(aPARAM,"")
ENDIF                         

//----------------------- GERA ARQUIVO TEMPORARIO


_cDirEIS     := ALLTRIM(GETMV("MV_EISDIR"))
//_cArqEIS     := _cDirEIS + "EISA007"
_cArqEIS     := "EISA007"

_aCampos := {}
aAdd(_aCampos,{"FILIAL"  ,"C",02,0})       	
aAdd(_aCampos,{"PERIODO"  ,"D", 8,0})
//aAdd(_aCampos,{"NOMFUNC"  ,"C",50,0})
aAdd(_aCampos,{"MAT"      ,"C",6,0})
//aAdd(_aCampos,{"CARGO"    ,"C",30,0})
aAdd(_aCampos,{"CARGO"    ,"C",5,0})
//aAdd(_aCampos,{"TURNO"    ,"C",50,0})
aAdd(_aCampos,{"TURNO"    ,"C",3,0})
//aAdd(_aCampos,{"VERBA"    ,"C",30,0})
aAdd(_aCampos,{"VERBA"    ,"C",3,0})
aAdd(_aCampos,{"CATEG"    ,"C",15,0})
aAdd(_aCampos,{"N_ATV"    ,"N", 4,0})
aAdd(_aCampos,{"N_ADM"    ,"N", 4,0})
aAdd(_aCampos,{"N_DEM"    ,"N", 4,0})
aAdd(_aCampos,{"N_FALTAS" ,"N", 4,0})
aAdd(_aCampos,{"VLVERBA"  ,"N",12,2})
aAdd(_aCampos,{"VLVERBAP" ,"N",12,2})
aAdd(_aCampos,{"VLVERBAD" ,"N",12,2})
aAdd(_aCampos,{"VLVERBAB" ,"N",12,2})
//aAdd(_aCampos,{"VLVERBAV" ,"N",12,2})  // VALES
  

#IFDEF TOP
  IF TCCanOpen(_cArqEIS)
     TCDelFile(_cArqEIS)
  ENDIF
  DBCreate(_cArqEIS,_aCampos, "TOPCONN")
  DbUseArea(.T.,"TOPCONN",_cArqEIS,"EIS")
#ELSE
  IF FILE(_cArqEIS+".DBF")
   	 fERASE(_cArqEIS+".DBF")
  ENDIF
  DBCreate(_cArqEIS,_aCampos,"DBFCDXADS")
  DbUseArea(.T.,"DBFCDXADS",_cArqEIS,"EIS")
#ENDIF

DBSelectArea("EIS")

//-----------------------  ROTINA DE PROCESSO

dDataIni    := dDataBase
cHoraIni    := Time()
bMsg 			:= {|msg| MsProcTxt(msg)}

EIS_Proc()

dbSelectArea("EIS")
DBCloseArea()


//----------------------- GERAÇÃO ARQUIVO DE LOG
_cFile := _cArqEIS + ".LOG"
IF FILE(_cFile)
	fErase(_cFile)
ENDIF

_CR    := CHR(13) + CHR(10)
_hDL   := fCreate(_cFile, 0)
_cLin := "SIGAEIS - LOG de Registro" + _CR + _CR                     ; fWrite(_hdl,_cLin)
_cLin := "Arquivo      : "+ _cArqEIS + ".DBF" + _CR + _CR            ; fWrite(_hdl,_cLin)
_cLin := "Periodo De   : "+ _cPerIni + _CR                           ; fWrite(_hdl,_cLin)
_cLin := "Periodo Ate  : "+ _cPerFim + _CR + _CR                     ; fWrite(_hdl,_cLin)
_cLin := "Hora Inicio  : "+ DTOC(dDataIni) + " as " + cHoraIni + _CR ; fWrite(_hdl,_cLin)
_cLin := "Hora Termino : "+ DTOC(DATE()) + " as " + TIME()           ; fWrite(_hdl,_cLin)
fClose(_hdl)

ConOut("Template Folha de Pagamento finalizado")  
RETURN 

//============================================================================
//----------------------- Processamento
//============================================================================
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±³ Funcao   ³ EIS_Proc 				 													³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static FUNCTION EIS_Proc()

//----------- Tratamento de Filiais

	cEmpFilial  := SM0->M0_CODIGO+SM0->M0_CODFIL
  cFilDeAte   := ""
  cFilDeAte2  := ""
  aFil        := {}

  ConOut("Rastreando SM0")	
  DBSelectArea( "SM0" )
  if DbSeek(Left(cEmpFilial,2))
  	  Do While SM0->M0_CODIGO == Left(cEmpFilial,2)
	   ConOut(SM0->M0_CODIGO+''+SM0->M0_CODFIL)
	   If Val(SM0->M0_CODFIL) > 0 .and. Val(SM0->M0_CODFIL) <= 99
        	cFilDeAte  := cFilDeAte + "'" + SM0->M0_CODFIL + "',"
        	cFilDeAte2 := cFilDeAte2 + SM0->M0_CODFIL + "|"

        	nFil := aScan(aFil,{|x| x[1] == SM0->M0_CODFIL })
        	If nFil == 0
            		aADD(aFil,{SM0->M0_CODFIL,SM0->M0_FILIAL})
        	EndIf
		EndIf
	    DbSkip()
	   EndDo
	endif   
  DbSeek(cEmpFilial)
  ConOut(cFilDeAte)
  cFilDeAte  := SUBSTR(cFilDeAte,1,LEN(cFilDeAte)-1)
  cFilDeAte2 := SUBSTR(cFilDeAte2,1,LEN(cFilDeAte2)-1)


//------------- LE ARQUIVO 

   DBSelectArea("SR6")
   DBSetOrder(1)
   	
   DBSelectArea("SRV")
   DBSetOrder(1)
   	
   DBSelectArea("SRJ")
   DBSetOrder(1)     

   DBSelectArea("SRA")
   DBSetOrder(1)     

//   DBSelectArea("SZY")
//   DBSetOrder(1)     

   _LADM     := _LDEM    := _LATV  := .F.
	
  #IFDEF TOP
      cQuery := ""
	
      cQuery += " SELECT DISTINCT"
      cQuery += " RA_FILIAL       FILIAL,"
      cQuery += " RA_NOME       	NOMFUNC,"
      cQuery += " RD_DATARQ     	PERIODO,"
      cQuery += " RD_PD         	VERBA,"
      cQuery += " RA_TNOTRAB    	TURNO,"
      cQuery += " RD_TIPO1      	TIPO1,"
      cQuery += " RA_CODFUNC    	FUNCAO,"
      cQuery += " RA_CATFUNC    	CATEG,"
      cQuery += " RA_TIPOPGT    	TIPOPGT,"
      cQuery += " RA_SITFOLH    	SITUACAO,"
      cQuery += " RA_ADMISSA    	ADMISSAO,"
      cQuery += " RA_DEMISSA    	DEMISSAO,"
      cQuery += " RA_SALARIO    	SALARIO,"
      cQuery += " RA_HRSEMAN    	HRSEMAN,"
      cQuery += " RA_HRSMES     	HRSMES,"
      cQuery += " RD_HORAS    	HORAS,"
      cQuery += " RA_MAT       	MAT,"
      cQuery += " RA_TIPOADM    	TIPOADM,"
      cQuery += " RA_AFASFGT    	AFASFGT,"
      cQuery += " CASE"
      
      IF "5.07"$cVersao
	      cQuery += " WHEN RD_PD BETWEEN '400' AND '699'"     // VERBAS
	      cQuery += "   THEN 0"
	      cQuery += "   ELSE RD_VALOR"
	      cQuery += " END VLVERBA,"
	      cQuery += " CASE"
	      cQuery += " WHEN RD_PD BETWEEN '100' AND '399'"     // PROVENTOS
	      cQuery += "   THEN RD_VALOR"
	      cQuery += "   ELSE 0"
	      cQuery += " END VLVERBAP,"
	      cQuery += " CASE"
	      cQuery += " WHEN RD_PD BETWEEN '400' AND '699'"     // DESCONTOS
	      cQuery += "   THEN RD_VALOR"
	      cQuery += "   ELSE 0"
	      cQuery += " END VLVERBAD,"
	      cQuery += " CASE"
	      cQuery += " WHEN RD_PD BETWEEN '700' AND '999'"     // BASE
	      cQuery += "   THEN RD_VALOR"
	      cQuery += "   ELSE 0"
      ELSE
        cQuery += " WHEN RV_TIPOCOD <> '2'"                  // DESCONSIDERA DESCONTOS 
	      cQuery += "   THEN 0"
	      cQuery += "   ELSE RD_VALOR"
	      cQuery += " END VLVERBA,"
	      cQuery += " CASE"
	      cQuery += " WHEN RV_TIPOCOD = '1'" 					    // PROVENTOS
	      cQuery += "   THEN RD_VALOR"
	      cQuery += "   ELSE 0"
	      cQuery += " END VLVERBAP,"
	      cQuery += " CASE"
	      cQuery += " WHEN RV_TIPOCOD = '2'"     			 	// DESCONTOS
	      cQuery += "   THEN RD_VALOR"
	      cQuery += "   ELSE 0"
	      cQuery += " END VLVERBAD,"
	      cQuery += " CASE"
	      cQuery += " WHEN RV_TIPOCOD = '3'"					     // BASE
	      cQuery += "   THEN RD_VALOR"
	      cQuery += "   ELSE 0"
	   ENDIF   
	   cQuery += " END VLVERBAB"
       cQuery += " FROM "+ RetSQLName("SRA")+" SRA, "+  RetSQLName("SRV") + " SRV,"+ RetSQLName("SRD")+" SRD"

    IF TcSrvType() != "AS/400"
      cQuery += " WHERE SRA.D_E_L_E_T_ <> '*'"
      cQuery += " AND   SRV.D_E_L_E_T_ <> '*'"
      cQuery += " AND   SRD.D_E_L_E_T_ <> '*'"
    ELSE
      cQuery += " WHERE SRA.@DELETED@ <> '*'"
      cQuery += " AND   SRV.@DELETED@ <> '*'"
      cQuery += " AND   SRD.@DELETED@ <> '*'"
    ENDIF
      cQuery += " AND RA_MAT  = RD_MAT"
      cQuery += " AND RA_FILIAL = RD_FILIAL"
      cQuery += " AND RV_COD  = RD_PD"
      cQuery += " AND RD_FILIAL IN ("+cFiLDeAte+")"
      cQuery += " AND RD_DATARQ BETWEEN '" + _cPerIni + "' AND '" + _cPerFim + "'"
      cQuery += " ORDER BY RA_FILIAL, RA_NOME, RD_DATARQ, RD_PD"
                       
      TCQUERY cQuery NEW ALIAS "TRB"

      DBSelectArea("TRB")
      DBGotop()

      While !TRB->(Eof())

			_cADMISSAO := LEFT(TRB->ADMISSAO,4)+SUBS(TRB->ADMISSAO,5,2)
			_cDEMISSAO := LEFT(TRB->DEMISSAO,4)+SUBS(TRB->DEMISSAO,5,2)        
			
			IF RIGHT(TRB->AFASFGT,1) $ "C"		// Admitido por Transferencia
				DBSelectArea("SRE")
				DBSetOrder(2)
        IF DBSeek(cEmpAnt + TRB->FILIAL + TRB->MAT)
					_cADMISSAO := MesAno(SRE->RE_DATA)
					DBSelectArea("TRB") 
				ELSE										// Caso nao encontre o funcionario nao ha como buscar a data de admissao
					DBSelectArea("TRB") 
					DBSkip()
					Loop
				ENDIF
			ENDIF

    		//---- SR6 - TURNO DE TRABALHO
	   	cTURNO := TRB->TURNO
//	   	DBSelectArea("SR6")
//	   	IF DBSeek(xFilial("SR6")+TRB->TURNO) 
//	   		cTURNO := SR6->R6_DESC
//	   	ENDIF
			
			//---- SRV - VERBAS
	   	cVERBA := ""
	   	DBSelectArea("SRV")
	   	IF DBSeek(xFilial("SRV")+TRB->VERBA)
//	      	cVERBA := SRV->RV_COD + ' - ' + SRV->RV_DESC
		   cVERBA := SRV->RV_COD
	   	ENDIF
		
			//---- SRJ - FUNCAO
	   	cFUNCAO := TRB->FUNCAO
//	   	DBSelectArea("SRJ")
//      IF DBSeek(xFilial("SRJ")+TRB->FUNCAO)
//	      	cFUNCAO := SRJ->RJ_DESC
//	   	ENDIF
	
			//---- CÁLCULO DE FALTAS
			_nFaltas := 0
	 	 	IF SRV->RV_CODFOL $ '054,055,203,242,243,244,245'	// Faltas/Atrasos/Falta Mes Anterior/Reembolso
					If TRB->TIPO1 = "D"
						_nFaltas := TRB->HORAS
					ElseIf TRB->TIPO1 = "H"
						nDia := (TRB->HORAS/(TRB->HRSMES/30)) - Int(TRB->HORAS/(TRB->HRSMES/30))
						If nDia < 0.5
							_nFaltas := Int(TRB->HORAS/(TRB->HRSMES/30))
						Else
							_nFaltas := Int(TRB->HORAS/(TRB->HRSMES/30)) + 0.5
						Endif
					Endif
					
					IF SRV->RV_CODFOL $ '244,245'  // Reembolso de faltas
					   _nFaltas := _nFaltas * -1
					ENDIF
 	 		ENDIF
			
			//---- FUNCIONARIOS ADMITIDOS
			_nADM := 0                  
			
			IF TRB->PERIODO == _cADMISSAO .AND. !_LADM
				_nADM := 1
				_LADM := .T.
	   	ENDIF
	
			//---- FUNCIONARIOS DEMITIDOS
			_nDEM := 0                  
			
			IF TRB->PERIODO == _cDEMISSAO .AND. !_LDEM
				_nDEM := 1
				_LDEM := .T.	
	      ENDIF   
	
			//---- FUNCIONARIOS ATIVOS
			_nATV := 0                  
			
			IF (_nADM + _nDEM) == 0 .AND. !_LATV // Nao foi admitido no periodo e nem demitido
				IF TRB->PERIODO > _cADMISSAO // Ativo antes do periodo
					IF EMPTY(_cDEMISSAO) .OR. TRB->PERIODO < _cDEMISSAO
						_nATV := 1
						_LATV := .T.
					ENDIF
				ENDIF
	      ENDIF
	      	
			//---- VALES AVULSOS      
/*			nVLVERBAV := 0 
			DBSelectArea("SZY")
      IF DBSeek(TRB->FILIAL+TRB->MAT+TRB->PERIODO+TRB->VERBA)
			   nVLVERBAV := SZY->ZY_VALOR
			ENDIF
*/
      cFILIAL   := TRB->FILIAL
  
	    	//---- GRAVA EIS
	     	_cFUNC		:= TRB->NOMFUNC
	      _cFUNCPER	:= TRB->NOMFUNC + TRB->PERIODO
	      	
	      //---- VALIDA O TIPO DA VERBA
	   	_lGrava		:= .T.
	   	
      	IF "5.07"$cVersao
		    	IF SRV->RV_PD >= '700' .AND. SRV->RV_PD <= '999' 
		   	 	_lGrava	:= .F.
		   	ENDIF
		   ELSE 
		    	IF SRV->RV_TIPOCOD == '3' 
		   	 	_lGrava	:= .F.
		   	ENDIF
		   ENDIF
	
			IF _lGrava      	
				DBSelectArea("EIS")
			   RecLock("EIS", .T.)
			   EIS->PERIODO   := STOD(TRB->PERIODO+'01')
         EIS->FILIAL   := cFILIAL
//			   EIS->NOMFUNC   := TRB->NOMFUNC
               EIS->MAT       := TRB->MAT
			   EIS->CARGO     := cFUNCAO
			   EIS->TURNO     := cTURNO
			   EIS->VERBA     := cVERBA
			   EIS->CATEG     := TABELA("28",TRB->CATEG,.F.)
			   EIS->N_ATV     := _nATV
			   EIS->N_ADM     := _nADM
			   EIS->N_DEM     := _nDEM
			   EIS->N_FALTAS  := _nFaltas
			   EIS->VLVERBA   := TRB->VLVERBA
			   EIS->VLVERBAP  := TRB->VLVERBAP
			   EIS->VLVERBAD  := TRB->VLVERBAD
		   	EIS->VLVERBAB  := TRB->VLVERBAB
//		   	EIS->VLVERBAV  := nVLVERBAV
		   	MsUnLock("EIS")
	    	ENDIF
	    
//          Eval(bMsg, 'Mat : ' + TRB->FILIAL + ' ' + TRB->NOMFUNC + ' ' + TRB->PERIODO)

     	 	TRB->(DBSKIP())             
	   	
		 	IF _CFUNC <> TRB->NOMFUNC .AND. _LADM // Admitidos
	    		_LADM := .F.
	    	ENDIF
	    
		 	IF _CFUNC <> TRB->NOMFUNC .AND. _LDEM // Demitidos
	    		_LDEM := .F.
	    	ENDIF
	    
		 	IF _CFUNCPER <> (TRB->NOMFUNC + TRB->PERIODO) .AND. _LATV // Ativos
	    		_LATV := .F.
       	ENDIF
      ENDDO
      
	  dbSelectArea("TRB")	
      DBCloseArea()
  #ELSE
      _lGrava := .T.

      cChave := "RD_FILIAL+RD_MAT+RD_DATARQ+RD_PD"
      cInd   := CriaTrab(nil,.F.)
	  	
      cFil   := ''
      cFil   += 'RD_FILIAL $ "'+cFilDeAte2+'"    .AND. '
      cFil   += 'RD_DATARQ >= "'+_cPerIni+'"     .AND. '
      cFil   += 'RD_DATARQ <= "'+_cPerFim+'"'
      
      IndRegua("SRD",cInd,cChave,,cFil,"")
	
      nIndex := RetIndex("SRD")
      dbSelectArea("SRD")

   	  #IFNDEF TOP
	   	dbSetIndex(cInd+OrdBagExt())
	  #ENDIF
		
  	  dbSetOrder(nIndex+1)
	  dbGoTop()                               		
	  
/*	  dbSetOrder(1)
	  dbSeek(xFilial("SRD")+"000000",.T.)
*/		
      While !SRD->(Eof())
      
      		If !(SRD->RD_DATARQ >= _cPerIni .And. SRD->RD_DATARQ <= _cPerFim ) 
      		   SRD->(dbskip())
      		   Loop
      		endif      
      
			DBSelectArea("SRA")
			DBSeek(SRD->RD_FILIAL+SRD->RD_MAT)

			_cADMISSAO := MesAno(SRA->RA_ADMISSA)
			_cDEMISSAO := MesAno(SRA->RA_DEMISSA)

			IF RIGHT(SRA->RA_AFASFGT,1) $ "C"		// Admitido por Transferencia
				DBSelectArea("SRE")
				DBSetOrder(2)

                IF DBSeek(cEmpAnt + SRA->RA_FILIAL + SRA->RA_MAT)
					_cADMISSAO := MesAno(SRE->RE_DATA)
					DBSelectArea("SRD") 
				ELSE										// Caso nao encontre o funcionario nao ha como buscar a data de admissao
					DBSelectArea("SRD") 
					DBSkip()
					Loop
				ENDIF
			ENDIF

         
    		//---- SR6 - TURNO DE TRABALHO
	   	cTURNO := ""
	   	DBSelectArea("SR6")
	   	IF DBSeek(xFilial("SR6")+SRA->RA_TNOTRAB) 
	   		cTURNO := SR6->R6_TURNO
	   	ENDIF
			
			//---- SRV - VERBAS
	   	cVERBA := ""
	   	DBSelectArea("SRV")
	   	IF DBSeek(xFilial("SRV")+SRD->RD_PD)
	      	cVERBA := SRV->RV_COD
	   	ENDIF
		
			//---- SRJ - FUNCAO
	   	cFUNCAO := ""
	   	DBSelectArea("SRJ")
	   	IF DBSeek(SRA->RA_FILIAL+SRA->RA_CODFUNC)
	      	cFUNCAO := SRJ->RJ_DESC
	   	ENDIF

			//----- VERBAS 	      
//	      nVLVERBA := nVLVERBAP := nVLVERBAD := nVLVERBAB := nVLVERBAV := 0
	      nVLVERBA := nVLVERBAP := nVLVERBAD := nVLVERBAB := 0
	      
			IF "5.07"$cVersao
		      IF SRD->RD_PD < '400' .OR. SRD->RD_PD > '699'
		      	nVLVERBA := SRD->RD_VALOR	
		      ENDIF
		      
			   DO CASE
			      CASE SRD->RD_PD >= '100' .AND. SRD->RD_PD <= '399'  // PROVENTOS
			        nVLVERBAP := SRD->RD_VALOR
			      CASE SRD->RD_PD >= '400' .AND. SRD->RD_PD <= '699'  // DESCONTOS
			        nVLVERBAD := SRD->RD_VALOR
			      CASE SRD->RD_PD >= '700' .AND. SRD->RD_PD <= '999'  // BASE
			        nVLVERBAB := SRD->RD_VALOR
			   END CASE	
			ELSE 
		      IF SRV->RV_TIPOCOD <> '2'
		      	nVLVERBA := SRD->RD_VALOR	
		      ENDIF
		      
			   DO CASE
			      CASE SRV->RV_TIPOCOD == '1'  								 // PROVENTOS
			        nVLVERBAP := SRD->RD_VALOR
			      CASE SRV->RV_TIPOCOD == '2'  								 // DESCONTOS
			        nVLVERBAD := SRD->RD_VALOR
			      CASE SRV->RV_TIPOCOD == '3'  								 // BASE
			        nVLVERBAB := SRD->RD_VALOR
			   END CASE	
			ENDIF

/*			DBSelectArea("SZY")
			IF DBSeek(SRA->RA_FILIAL+SRA->RA_MAT+SRD->RD_DATARQ+SRD->RD_PD)
			   nVLVERBAV := SZY->ZY_VALOR
			ENDIF
*/			
			//---- CÁLCULO DE FALTAS
			_nFaltas := 0
	 	 	IF SRV->RV_CODFOL $ '054,055,203,242,243,244,245'	// Faltas/Atrasos/Falta Mes Anterior/Reembolso
					If SRD->RD_TIPO1 == "D"
						_nFaltas := SRD->RD_HORAS
					ElseIf SRD->RD_TIPO1 == "H"
						nDia := (SRD->RD_HORAS/(SRA->RA_HRSMES/30)) - Int(SRD->RD_HORAS/(SRA->RA_HRSMES/30))
						If nDia < 0.5
							_nFaltas := Int(SRD->RD_HORAS/(SRA->RA_HRSMES/30))
						Else
							_nFaltas := Int(SRD->RD_HORAS/(SRA->RA_HRSMES/30)) + 0.5
						Endif
					Endif
					
					IF SRV->RV_CODFOL $ '244,245'
					   _nFaltas := _nFaltas * -1
					ENDIF
 	 		ENDIF

			//---- FUNCIONARIOS ADMITIDOS
			_nADM := 0                  
			
			IF SRD->RD_DATARQ == _cADMISSAO .AND. !_LADM
				_nADM := 1
				_LADM := .T.
	   	ENDIF
	
			//---- FUNCIONARIOS DEMITIDOS
			_nDEM := 0                  
			
			IF SRD->RD_DATARQ == _cDEMISSAO .AND. !_LDEM
				_nDEM := 1
				_LDEM := .T.	
	      ENDIF   
	
			//---- FUNCIONARIOS ATIVOS
			_nATV := 0                  
			
			IF (_nADM + _nDEM) == 0 .AND. !_LATV // Nao foi admitido no periodo e nem demitido
				IF SRD->RD_DATARQ > _cADMISSAO // Ativo antes do periodo   
					IF EMPTY(_cDEMISSAO) .OR. SRD->RD_DATARQ < _cDEMISSAO
						_nATV := 1
						_LATV := .T.
					ENDIF
				ENDIF
	      ENDIF
	      	
			//---- VALES AVULSOS      
/*			nVLVERBAV := 0 
			DBSelectArea("SZY")
			IF DBSeek(SRD->RD_FILIAL+SRD->RD_MAT+SRD->RD_DATARQ+SRD->RD_PD)
			   nVLVERBAV := SZY->ZY_VALOR
			ENDIF
*/
      cFILIAL     := SRD->RD_FILIAL

	      //---- VALIDA O TIPO DA VERBA
      	IF "5.07"$cVersao
		    	IF SRV->RV_PD >= '700' .AND. SRV->RV_PD <= '999' 
		   	 	_lGrava	:= .F.
		   	ENDIF
		   ELSE 
		    	IF SRV->RV_TIPOCOD == '3' 
		   	 	_lGrava	:= .F.
		   	ENDIF
		   ENDIF
	      	
	    	//---- GRAVA EIS
	     	_cFUNC		:= SRD->RD_MAT
	      _cFUNCPER	:= SRD->RD_MAT + SRD->RD_DATARQ
	      	
			IF _lGrava      	
				DBSelectArea("EIS")
			   RecLock("EIS", .T.)
			   EIS->PERIODO   := STOD(SRD->RD_DATARQ+'01')
         EIS->FILIAL   := cFILIAL
//			   EIS->NOMFUNC   := SRA->RA_NOME
			   EIS->CARGO     := SRA->RA_CODFUNC
			   EIS->MAT		  := SRA->RA_MAT
			   EIS->TURNO     := cTURNO
			   EIS->VERBA     := cVERBA
			   EIS->CATEG     := TABELA("28",SRA->RA_CATFUNC,.F.)
			   EIS->N_ATV     := _nATV
			   EIS->N_ADM     := _nADM
			   EIS->N_DEM     := _nDEM
			   EIS->N_FALTAS  := _nFaltas
			   EIS->VLVERBA   := nVLVERBA
			   EIS->VLVERBAP  := nVLVERBAP
			   EIS->VLVERBAD  := nVLVERBAD
		   	EIS->VLVERBAB  := nVLVERBAB
//		   	EIS->VLVERBAV  := nVLVERBAV
		   	MsUnLock("EIS")
		   	
//        		Eval(bMsg, 'Func : ' + SRA->RA_FILIAL + '-' + SRA->RA_MAT + ' : ' + SRD->RD_DATARQ)

	    	ENDIF
	    
     	 	SRD->(DBSKIP())             
	   	

		 	IF _CFUNC <> SRD->RD_MAT .AND. _LADM // Admitidos
	    		_LADM := .F.
	    	ENDIF
	    
		 	IF _CFUNC <> SRD->RD_MAT .AND. _LDEM // Demitidos
	    		_LDEM := .F.
	    	ENDIF
	    
		 	IF _CFUNCPER <> (SRD->RD_MAT + SRD->RD_DATARQ) .AND. _LATV // Ativos
	    		_LATV := .F.
       	ENDIF
	   End
	                        
//------------------ ATE AQUI	
	
    	RetIndex("SRD")
    	dbSelectArea("SRD")
		Set Filter to
		dbSetOrder(1)
//    	FErase(Trim(cInd+OrdBagExt()))
  #ENDIF
RETURN

//============================================================================
//---------------------- FUNCOES Utilizadas no Programa ----------------------
//============================================================================


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ SaveMV   																  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static FUNCTION SaveMV(aPar,cInd)
   
IF !SX6->(DBSEEK(SM0->M0_CODFIL+aPar[1]+cInd)) .AND. !SX6->(DBSEEK("  "+aPar[1]+cInd))
	RECLOCK("SX6",.T.)
   SX6->X6_VAR      	:= aPar[1]+cInd
	SX6->X6_TIPO 		:= aPar[2]
	SX6->X6_DESCRIC	:= aPar[3]
	SX6->X6_DESC1 		:= aPar[4]
	SX6->X6_DESC2 		:= aPar[5]+cInd
	SX6->X6_CONTEUD	:= aPar[6]
	SX6->(MSUNLOCK()) 
ENDIF
RETURN 


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±³Funcao    ³VALIDPERG 																  ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static FUNCTION ValidPerg
Local cAlias  := Alias(),I,J

cPerg   := PADR(cPerg,6)

//------------ Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
aRegs   := {}
If "5.07"$cVersao
	//507
  AADD(aRegs,{cPerg,"01","AAAAMM De ?","mv_ch1","C", 6,0,0,"G","","mv_par01","","","","","","","","","","","","","","",""})
  AADD(aRegs,{cPerg,"02","AAAAMM Ate?","mv_ch2","C", 6,0,0,"G","","mv_par02","","","","","","","","","","","","","","",""})
Else
	//508
  AADD(aRegs,{cPerg,"01","AAAAMM De ?","","","mv_ch1","C", 6,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
  AADD(aRegs,{cPerg,"02","AAAAMM Ate?","","","mv_ch2","C", 6,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
Endif


dbSelectArea("SX1")
dbSetOrder(1)

For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			FieldPut(j,aRegs[i,j])
		Next
		MsUnlock()
	Endif
Next
dbSelectArea(cAlias)

User Function Tst_Folha
  T_EISA007({'99','01','199001','200612'})   
Return