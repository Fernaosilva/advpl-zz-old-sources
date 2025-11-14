// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : View
// Fonte  : About - Definição apresentação de informações sobre o produto
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0548-Alan Cândido     | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} About
Definição apresentação de informações sobre o produto

@author		0548 - Alan Cândido
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
register view About
  
presentation default type dialog
  width 50%
  height 50%
  center screen
  title "Sobre..."

  begin layer

    begin layer left size 50%
      add label
				add style "title"
        caption "Sobre"  
        align top
        height 60

      add label
        caption "Texto"
        align top

    end layer

    begin layer right size 50%
/*
      add image
        align top
        width 120
        height 120
        left 15
        resource name "logo.png"
        options transparent
*/        
    end layer

    begin layer bottom size 23

      add custom panel

        add button
				  caption "&Fechar"
					width 80
					align right
					on click doClose()

      end custom panel

    end layer

  end layer

end presentation

command doClose()

  presentation:dispatch(EV_CLOSE_VIEW, RC_CANCEL)

end command
  
end view