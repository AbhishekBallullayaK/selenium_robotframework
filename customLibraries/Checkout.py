from typing import cast

from robot.api.deco import library, keyword
from robot.libraries.BuiltIn import BuiltIn
from SeleniumLibrary import SeleniumLibrary


@library
class Checkout:

    def __init__(self):
        self.selLib: SeleniumLibrary = cast(SeleniumLibrary, BuiltIn().get_library_instance('SeleniumLibrary'))

    @keyword
    def hello_world(self):
        print("Hello World")

    @keyword
    def add_item_in_checkout_page(self, product_added_list):
        # ${elements} = Get
        # Webelements    ${Items_Titles}
        i = 1
        product_added_titles = self.selLib.get_webelements(".media-body h4")
        for product_added_title in product_added_titles:
            if product_added_title.text in product_added_list:
                self.selLib.click_button("xpath:(//div[@class='card-footer'])["+str(i)+"]/button")
            i = i + 1

        # self.selLib.scroll_element_into_view("xpath://a[contains(text(), 'Checkout')]")
        self.selLib.click_element("xpath://a[contains(text(), 'Checkout')]")