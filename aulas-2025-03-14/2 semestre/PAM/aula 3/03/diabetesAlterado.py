from kivymd.app import MDApp 
from kivy.lang import Builder
from kivy.core.window import Window

KV = '''
Screen:
        BoxLayout:
                orientation: 'vertical'
                MDTopAppBar:
                        title: 'Contrle do Diabetes'       
                TelaLogin:
                        
<TelaLogin@FloatLayout>:
        MDIconButton:
                pos_hint:{'center_x' : .5, 'center_y': .7}
                icon: 'pill-multiple'
                icon_size: "64sp"

        MDLabel:
                pos_hint:{'center_y': .6}
                halign: 'center'
                text: 'Seja bem vindo'

        MDTextField:
                hint_text: 'Email'
                icon_right: 'email'
                pos_hint:{'center_x' : .5, 'center_y': .5}
                size_hint_x: .9

        MDTextField:
                size_hint_x: .9
                hint_text: 'Celular'
                icon_right: 'whatsapp'
                pos_hint:{'center_x' : .5, 'center_y': .4}

        MDRaisedButton:
                pos_hint:{'center_x' : .5, 'center_y': .3}
                text: 'Login'
                
        
'''
class Principal(MDApp):
        Window.size = (340, 640)
        def build(self):
                return Builder.load_string(KV)

Principal().run()	
    
