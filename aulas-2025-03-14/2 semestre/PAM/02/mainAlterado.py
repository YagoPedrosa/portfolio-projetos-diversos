from kivymd.app import MDApp 
from kivy.lang import Builder
from kivy.core.window import Window

KV = '''
FloatLayout:
        MDTopAppBar:
                title: 'Home'
                pos_hint:{'center_x' : .5, 'center_y': .95}
                right_action_items: [["dots-vertical", lambda x: app.callback_1()],["clock", lambda x: app.callback_2()]]
                
        MDLabel:
                pos_hint:{'center_y': .7}
                halign: 'center'
                text: 'Seja bem vindo'

        MDIconButton:
                pos_hint:{'center_x' : .5, 'center_y': .8}
                icon: 'android'
                icon_size: "64sp"

        MDTextField:
                size_hint_x: .9
                hint_text: 'Email'
                pos_hint:{'center_x' : .5, 'center_y': .5}

        MDTextField:
                size_hint_x: .9
                hint_text: 'Senha'
                pos_hint:{'center_x' : .5, 'center_y': .4}

        MDRaisedButton:
                pos_hint:{'center_x' : .5, 'center_y': .2}
                text: 'Login'

        MDTextField:
                size_hint_x: .9
                hint_text: 'Você tem algo melhor para fazer?'
                pos_hint: {'center_x' : .5, 'center_y' : .3}

        
'''
class Principal(MDApp):
        Window.size = (340, 640)
        def build(self):
             return Builder.load_string(KV)

Principal().run()

