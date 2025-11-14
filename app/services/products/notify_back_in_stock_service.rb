# app/services/products/notify_back_in_stock_service.rb
module Products
    class NotifyBackInStockService
      def initialize(product)
        @product = product
      end
  
      # Punto de entrada principal del servicio
      def call
        # Aquí no validamos la condición "back_in_stock?"
        # Esa lógica ya vive en el callback del modelo Product
        notify_subscribers
      end
  
      private
  
      attr_reader :product
  
      def notify_subscribers
        product.subscribers.find_each do |subscriber|
          ProductMailer
            .with(product: product, subscriber: subscriber)
            .in_stock
            .deliver_later
        end
      end
    end
  end
  