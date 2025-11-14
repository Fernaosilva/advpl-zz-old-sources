*---------------------------------------------------------------*
#include "protheus.ch"
#include "rwmake.ch"    
#include "Topconn.ch"

/*----------------------*/
User Function EncerOp()
/*----------------------*/ 

If Pergunte("ENCOP")

MsgRun("Selecionando registros, Aguarde...","",{|| CursorWait(), montaC2() ,CursorArrow()}) 
   
Endif

Return

/************************/
Static Function montac2()
/*************************/
dbSelectArea("SC2")
aordem := SC2->(IndexOrd())
SC2->(DbSetOrder(9))
_cAlias := Alias()
_nRecno := Recno()
              

_cFiltr2 := 'C2_FILIAL = "01" .AND. C2_NUM >= "'+ MV_PAR01 + '" .AND. C2_ITEM >= "01" .AND. C2_PRODUTO = "' + MV_PAR02 + '" .AND. C2_LOCAL = "PA" .AND. EMPTY(C2_DATRF) '

MsFilter(_cFiltr2)
SC2->(DbGotop())

aRotina:= {{"Pesquisar"     ,"AxPesqui" , 0 , 1 },;
           {"Confirma Enc." ,'ExecBlock("cValida",.F.,.F.,4),CloseBrowse()' , 0 , 4 }}
                          
cMarca := GetMark() 
cCadastro := OEMTOANSI("Encerramento de OP´s")

MarkBrowse(_cAlias,"C2_OK", , ,.F.,cMarca, , , , , )     

SC2->(DbClearFilter())
SC2->(DbSetOrder(aordem))


Return 

/*********************/
User Function cValida()
/*********************/

If ApMsgYesNo("Confirma Encerramento das OP´s Marcadas ?")
   SC2->(DbGotop())
   While ! SC2->(Eof())
       If SC2->c2_OK == cMarca
          RecLock("SC2",.f.)
          SC2->C2_DATRF := dDatabase
          MsUnlock() 
       Endif   
       SC2->(DbSkip())
   Enddo
Endif      
Return