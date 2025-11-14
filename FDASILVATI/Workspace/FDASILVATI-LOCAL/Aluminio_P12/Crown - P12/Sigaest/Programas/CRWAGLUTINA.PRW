#Include "TopConn.ch"
#INCLUDE "protheus.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณ Funo   ณ AGLOP001 ณ Autor ณ Marcos Cesar(Revisao) ณ Data ณ 07/12/05 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤณฑฑ
ฑฑณ Descrioณ Aglutinacao de apontamentos de producao                    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ 															  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณProgramador ณ Data   ณ Motivo da Alteracao                             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณMarcos Cesarณ04/07/06ณRevisao geral do fonte(nao gerava as requisi-    ณฑฑ
ฑฑณ            ณ        ณcoes com a qtd correta)                          ณฑฑ 
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณMarcos Cesarณ12/09/06ณRevisao geral do fonte(Consumindo estrutura erra-ณฑฑ
ฑฑณ            ณ        ณda, geracao de LOG de erros, Controle de transa- ณฑฑ
ฑฑณ            |        |cao, Flag de OP's processadas)                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณMarcos Cesarณ20/10/06ณRevisao geral do fonte/Gerar log no remote.      ณฑฑ   
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณMarcos Cesarณ23/10/06ณAcerto do log no remote.                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณMarcos Cesarณ31/10/06ณVerificar se OP ja' foi encerrada(Abrir e fechar)ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณCristiane   ณ31/03/09ณCriei o parametro LPERDINF que o Mata250 trata   ณฑฑ
ฑฑณ            ณ        ณna versao do protheus 10                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณFelipe      ณ04/08/11ณErro quando nao encontra empenho da OP no SD4    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณFelipe (MRC)ณ01/12/11ณChamado 233048: Ignora OPs geradas pelo modulo deณฑฑ
ฑฑณ            ณ        ณManutencao de Ativos                             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณAlberto     ณ04/12/12ณChamado 257517: Marca como estornadas as requisi-ณฑฑ
ฑฑณ            ณ        ณcoes de MOD geradas pelo Manutencao de ativo     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ 
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function AGLOP001(_lAuto)
*--------------------------------------------------------------* 
*  Alterado por Cristiane - 31/03/2009                                *
*--------------------------------------------------------------*
Public _lauto, LPERDINF := .F.
*--------------------------------------------------------------*
lDelOpSC := GetMV("MV_DELOPSC")== "S"
*
IF _lAuto == NIL
  _lAuto := .f.
ENDIF
*
IF !_lAuto
  cPerg   := "AAGP05    "
  _fCriaSx1()
  *
  IF pergunte(cPerg,.t.)		
	Processa({|| AGLOPFIL() },"Aguarde, processando...")
  ENDIF
  *
ELSE
  MV_PAR01:=MV_PAR02:=GETMV("CC_DTAGLT")++
  AGLOPFIL()
Endif
*
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAGLOPFIL  บAutor  ณMicrosiga           บ Data ณ  07/12/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static function AGLOPFIL
*
Private lMsHelpAuto := .T.
Private lMsErroAuto := _lErroOp := _lOcoErro := .F.
Private _cTexto     := _cErros  := '' 
Private _aRecno     := {}

//Alberto - 04/12/2012- Estorna requisicoes MOD geradas pelo SIGAMNT
_cUpdate := ""
_cUpdate += " UPDATE "+RetSqlName('SD3')+" SET D3_ESTORNO = 'S' "
_cUpdate += " WHERE D3_FILIAL = '"+xFilial('SD3')+"' "
_cUpdate += " AND   D3_EMISSAO  	BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"'"
_cUpdate += " AND   SUBSTR(D3_OP,7,2) = 'OS' " 
_cUpdate += " AND   SUBSTR(D3_COD,1,3) = 'MOD' " 
_cUpdate += " AND   D_E_L_E_T_ = ' ' "

memowrite("AGLUTINA.SQL",_cUpdate)
           
TcSqlExec( _cUpdate )
TcSqlExec( "COMMIT" )


*
cQuery    := ""
cQuery    += " SELECT   *"
cQuery    += " FROM     "+RETSQLNAME('SD3')
cQuery    += " WHERE    "+RETSQLNAME('SD3')+".D_E_L_E_T_ <> '*'"
cQuery    += " AND      D3_FILIAL 		=  '"+XFILIAL('SD3')+"'"
cQuery    += " AND      D3_OP 			<> '"+SPACE(LEN(SD3->D3_OP))+"'"
cQuery    += " AND      D3_ESTORNO  	<> 'S' "
cQuery    += " AND      D3_TASKPMS      <> 'S' "  
cQuery    += " AND      D3_CF			= 'PR0' "
cQuery    += " AND      D3_EMISSAO  	BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"'"
cQuery    += " AND      SUBSTR(D3_OP,7,2) <> 'OS' " //Felipe - 01/12/11 - Ignora OPs geradas pelo SIGAMNT
cQuery    += " ORDER BY D3_OP,D3_COD,D3_NUMSEQ"
TCQUERY cQuery NEW ALIAS "TRB"
*
TCSETFIELD("TRB","D3_CUSTO1"  ,"N",14,2)
TCSETFIELD("TRB","D3_EMISSAO" ,"D", 8,0)
*
DbSelectArea("TRB")
_nRec := 0
DbEval({|| _nRec++  })
*
TRB->(ProcRegua(LastRec()*10))
TRB->(dbGoTop())
*
WHILE !EOF()
  *         
  DbSelectArea("SF5")
  DbSetOrder(1)
  IF DbSeek(xFilial("SF5")+TRB->D3_TM)  
    IF SF5->F5_ATUEMP <> "S"  //Verifica se a movimentacao atualiza empenho ou nao.
      *                       //Se nao atualiza nao e' necessario o acumulo da quantidade e sua baixa.
      INCPROC()
      *
      DbSelectArea("TRB")
      dbSkip()	
      *
      LOOP
      *
    ENDIF
  ENDIF  
  *  
  _cOPAlt  := SPACE(11)
  _dFechOp := CTOD(" ")
  *
  DbSelectArea("SC2")
  DbSetOrder(1)
  DbSeek(xFilial("SC2")+TRB->D3_OP)
  IF !EMPTY(SC2->C2_DATRF)		//Verificar se OP ja' foi encerrada.
    *
    _dFechOp := SC2->C2_DATRF
    _cOPAlt  := TRB->D3_OP
    *
    RECLOCK("SC2",.F.)
    C2_DATRF := CTOD(" ")
    MSUNLOCK()   
    *
  ENDIF
  *
  DbSelectArea("TRB") 
  *
  lMsErroAuto := .F.
  _cNumseq 	  := TRB->D3_NUMSEQ
  _nprod 	  := _nperda := 0
  _Cop 		  := TRB->D3_OP
  _dEmissao	  := TRB->D3_EMISSAO
  _ctexto 	  += "ORDEM DE PRODUCAO.: "+ _Cop + " -  DT.EMIS.: "+DTOC(_dEmissao) + CHR(13)+CHR(10)
  _cDoc 	  := TRB->D3_DOC
  _cCod 	  := TRB->D3_COD
  _nRec 	  := TRB->R_E_C_N_O_                                    
  _aRecno	  := {}
  *
  WHILE !EOF() .AND. _Cop == D3_OP
    *
    INCPROC()
	*	          
	aAdd(_aRecno,TRB->R_E_C_N_O_) 	//Guarda o numero do recno no TRB para atualizar o campo D3_TASKPMS
	*
	_nperda += D3_PERDA
	_nprod  += D3_QUANT
	_ctexto += D3_NUMSEQ +" - "+TRANSFORM(D3_QUANT,"@e 999,999,999.99")+CHR(13)+CHR(10)
	*                 
	DbSelectArea("TRB") 
	dbSkip()	
  END
  *      
  BEGIN TRANSACTION 
  BAIXA_MPS()      
  END TRANSACTION 
  *
  IF !_lErroOp 		//Se nao ocorreu erros, atualizar o flag de ja processado.
    dbSelectArea("SC2")
    dbSetOrder(1)
    dbSeek(xfilial("SC2")+_Cop)
    *
    IF SC2->C2_QUJE+SC2->C2_PERDA >= SC2->C2_QUANT
      lIntQual 	:= .T.
	  lProdAut	:= .F.
	  dbSelectArea("SD3")
	  dbGoto(_nRec)
	  IF !EOF()
	    A250END(.T.)
	  ENDIF
    ENDIF                                        
    *
    _ctexto += REPLICATE("-",70)+CHR(13)+CHR(10)
    *
    IF !EMPTY(_cOPAlt)
      *
      RECLOCK("SC2",.F.)
      C2_DATRF := _dFechOp
      MSUNLOCK()   
      *
    ENDIF
    *
    FOR I := 1 TO LEN(_aRecno)
      * 
      INCPROC()
      *
      DbSelectArea("SD3")
      dbGoto(_aRecno[I])
      RECLOCK("SD3",.F.)
      D3_TASKPMS := "S"
      MSUNLOCK()    
      *
    NEXT  
  ENDIF              
  *
  DbSelectArea("TRB")
  *
END       
*
_cPath     := "\LOG_OPS\" 
_cFile 	   := _cPath+"OP"+GETMV("CC_PROXLOG")
_cFileErro := _cFile+".ERR"
*
PUTMV("CC_PROXLOG",SOMA1(GETMV("CC_PROXLOG")))
*
MemoWrite(_cFile+".LOG", _cTexto)
MemoWrite(_cFile+".ERR", _cErros)
*                                                                                                       
IF _lOcoErro                          
  *
  _nCriouDir := MakeDir("C:\LOG_OPS\")
  CpyS2T(ALLTRIM(_cFileErro), "C:\LOG_OPS\", .F. ) // Copia arquivos de LOG do servidor para o remote.
  *
  MSGSTOP("Ocorreram erros no processamento, consulte o LOG de erros em C:"+UPPER(ALLTRIM(_cFileErro))+"."  +CHR(13)+CHR(10)+CHR(13)+CHR(10)+ ;
          "Depois de corrigir os erros execute a rotina novamente." ,"ATENวยO")
  *
ENDIF
*
DbCloseArea("TRB")
*
Return




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออหออออออออออหอออออออหอออออออออออออออออออออหออออออหอออออออออออออปฑฑ
ฑฑบPrograma  บBAIXA_MPS บAutor  บMarcos Cesar(Revisao)บData  บ  04/07/06   บฑฑ
ฑฑฬออออออออออฮออออออออออสอออออออสอออออออออออออออออออออสออออออสอออออออออออออนฑฑ
ฑฑบDesc.     บ                                                             บฑฑ
ฑฑบ          บ                                                             บฑฑ
ฑฑฬออออออออออฮอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       บ AP                                                          บฑฑ
ฑฑฬออออออออออสอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		       บฑฑ
ฑฑฬอออออออออออออออหอออออออออหออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ PROGRAMADOR   บ  DATA   บ ALTERACAO OCORRIDA 		       	           บฑฑ
ฑฑฬอออออออออออออออฮอออออออออฮออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบMarcos Cesar   บ04/07/06 บRevisao geral do fonte(nao gerava as requisi- บฑฑ
ฑฑบ               บ         บcoes com a qtd correta)                       บฑฑ
ฑฑศอออออออออออออออสอออออออออสออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
STATIC FUNCTION BAIXA_MPS()
*
Local 	_lOk 		:= .T.
Local 	_nIndice 	:= 0
Local 	_cTpMvEst 	:= GetMV("CC_TPMVAG")
Local 	_aSd3 		:= {}
*
_aTamSX3 := TamSX3("D3_QUANT")
_nDecSD3 := _aTamSX3[2]
_aTamSX3 := TamSX3("D4_QUANT")
_nDecSD4 := _aTamSX3[2]
_lErroOp := .F.
*
dbSelectArea("SC2")
dbSetOrder(1)
dbSeek(xFilial()+_cOp)
_nIndice  := MIN(1,(_nProd+_nperda)/SC2->C2_QUANT)
*
dbSelectArea("SDC")                   
dbSetOrder(2)                         
*
dbSelectArea("SD4")
dbSetOrder(2)
If dbSeek(xFilial("SD4")+_cOp)
	WHILE !EOF() .And. D4_FILIAL+D4_OP == xFilial("SD4")+_cOp
	  *
	  INCPROC()
	  *
	  _cAreaSd4   := GETAREA()                                          
	  _nQuant     := A250PotMax(SD4->D4_COD,SD4->D4_POTENCI,AGLCALCD4(SD4->D4_QTDEORI,_nIndice,SD3->D3_PARCTOT,SD4->D4_QUANT),_nDecSD4)
	  * 
	  IF _nQuant # 0		 
	    *
	    DbSelectArea("SB1")
	    DbSetOrder(1)
	    DbSeek(xFilial("SB1") + SD4->D4_COD )
	    *		
	    _aSd3 := {}
	    *			
	    aAdd(_aSd3, {"D3_FILIAL" 	, XFILIAL('SD3') 	, NIL})
	    aAdd(_aSd3, {"D3_TM" 		, _cTpMvEst		 	, NIL})
	    aAdd(_aSd3, {"D3_COD"		, SD4->D4_COD	 	, NIL})
	    aAdd(_aSd3, {"D3_OP" 		, _cOp			 	, NIL})				
	    aAdd(_aSd3, {"D3_UM"     	, SB1->B1_UM		, NIL})
	    aAdd(_aSd3, {"D3_QUANT"  	, ABS(_nQuant)		, NIL})				
	    aAdd(_aSd3, {"D3_LOCAL"  	, SD4->D4_LOCAL 	, NIL})
	    aAdd(_aSd3, {"D3_EMISSAO"	, _dEmissao 		, NIL})
	    aAdd(_aSd3, {"D3_USUARIO"	, "AGLUTINADO" 		, NIL})
	    aAdd(_aSd3, {"D3_DOC"    	, _cDoc     		, Nil})
	    aAdd(_aSd3, {"D3_NUMSEQ" 	, _cNumseq    		, Nil})
	    aAdd(_aSd3, {"D3_CONTA"	    , SB1->B1_CONTA    	, NIL})
	    *
	    DbSelectArea("SD3")
	    DbSetOrder(1)	
	    *			
	    MSExecAuto({|x| MATA240(x)}, _aSd3)
	    *	
	    IF lMsErroAuto
	      * 
	      _lErroOp  := .T.		//Flag para controle de marcacao do D3_TASKPMS
	      _lOcoErro := .T.		//Flag para mensagem de erro.                                
	      _cTexto   += SD4->D4_COD +" - "+TRANSFORM(ABS(_nQuant),"@e 9999,999.999999")+" - ERRO! NAO BAIXADO " +CHR(13)+CHR(10)
	      _cErros   += "    OP                PRODUTO             QTD.REQ."+ CHR(13)+CHR(10)
		  _cErros   += SD4->D4_OP  +" - "+SD4->D4_COD +" - "+TRANSFORM(ABS(_nQuant),"@e 9999,999.999999")+;
		               "  -  DT.OP: "+DTOC(SC2->C2_EMISSAO)+"  -  DT.PROD. "+DTOC(_dEmissao)+" "+CHR(13)+CHR(10)
		  _cErros   += REPLICATE("-",70)+CHR(13)+CHR(10)     
		  *
		  MostraErro()
	      *
	      DisarmTransaction()
	      BREAK
	      * 
	    ELSE
	      *
		  RECLOCK("SD3",.F.)
		  D3_TM		 := "999"
		  D3_CF   	 := "RE0"
		  D3_NUMSEQ	 := _cNumseq
		  D3_DOC 	 := _cDoc
		  D3_USUARIO := "AGLUTINADO"    
		  D3_OP      := _COP
	   	  MSUNLOCK()
	   	  *              
	   	  _lErroOp := .F. 		//Flag para controle de marcacao do D3_TASKPMS
	   	  _cTexto  += "PRODUTO: "+SD4->D4_COD +" -  LOCAL: "+SD4->D4_LOCAL+" -  QTD: "+TRANSFORM(ABS(_nQuant),"@e 9999,999.999999")+" - OK "+CHR(13)+CHR(10)
	   	  *
	    ENDIF
	    *
	  ENDIF 
	  *
	  dbSelectArea("SD4")
	  RESTAREA(_cAreaSd4)
	  dbSkip()
	  *	
	END
	*
Else //Felipe - 04/08/2011 - Erro quando nao encontra empenho da OP
	_lErroOp  := .T.		//Flag para controle de marcacao do D3_TASKPMS
	_lOcoErro := .T.		//Flag para mensagem de erro.                                
	_cTexto   += "NรO FOI LOCALIZADO EMPENHO NO SD4 PARA A OP: " + _cOp + CHR(13)+CHR(10)
	_cErros   += "    OP                PRODUTO             QTD.REQ.        DT.OP: " + CHR(13)+CHR(10)
	_cErros   += _cOp  + " - " + SC2->C2_PRODUTO + " - " + TRANSFORM(ABS(SC2->C2_QUANT) ,"@e 9999,999.999999")+;
              "         " + DTOC(SC2->C2_EMISSAO) + " - " + "NรO FOI LOCALIZADO EMPENHO NO SD4 PARA A OP!!! " +CHR(13)+CHR(10)
	_cErros   += REPLICATE("-",100) +CHR(13)+CHR(10)     
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณAGLCALCD4 ณ Autor ณ Marcos Cesar          ณ Data ณ 07/06/01 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Calcula D4_QTDEORI arredondado                             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ nQtde, nIndice                                             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณ Valor arredondado com base nas decimais do SX3             ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AGLCALCD4(_nQtde, _nIndice, _cParcTot, _nSaldo)
Local _nRound     := Max(TamSX3("D4_QTDEORI")[2], TamSX3("D4_QUANT")[2])
Local _nRetorno   := Round(_nQtde*_nIndice,_nRound)
*
DEFAULT _nSaldo   := 0
DEFAULT _cParcTot := "P"
*
If _cParcTot == "T" .And. _nSaldo > 0
  If ABS(_nSaldo - _nRetorno) <= 0.01
	_nRetorno := _nSaldo
  EndIf
EndIf
*
Return(_nRetorno)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAGLOP001  บAutor  ณMicrosiga           บ Data ณ  07/12/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function _fCriaSx1()
DBSELECTAREA("SX1")
If ! DbSeek(cPerg+"01",.t.)
	Reclock("SX1",.t.)
	SX1->X1_GRUPO   := cPerg
	SX1->X1_ORDEM   := "01"
	SX1->X1_PERGUNT := "Data de"
	SX1->X1_VARIAVL := "mv_ch1"
	SX1->X1_TIPO    := "D"
	SX1->X1_TAMANHO := 8
	SX1->X1_DECIMAL := 0
	SX1->X1_PRESEL  := 0
	SX1->X1_GSC     := "G"
	SX1->X1_VALID   := ""
	SX1->X1_VAR01   := "mv_par01"
	MsUnLock()
Endif
*
If ! DbSeek(cPerg+"02",.t.)
	Reclock("SX1",.t.)
	SX1->X1_GRUPO   := cPerg
	SX1->X1_ORDEM   := "02"
	SX1->X1_PERGUNT := "Data ate"
	SX1->X1_VARIAVL := "mv_ch2"
	SX1->X1_TIPO    := "D"
	SX1->X1_TAMANHO := 8
	SX1->X1_DECIMAL := 0
	SX1->X1_PRESEL  := 0
	SX1->X1_GSC     := "G"
	SX1->X1_VALID   := ""
	SX1->X1_VAR01   := "mv_par02"
	MsUnLock()
Endif
*
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณvldpctt   บAutor  ณMicrosiga           บ Data ณ  12/14/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function vldpctt
m->d3_parctot := "P"
return .t.
