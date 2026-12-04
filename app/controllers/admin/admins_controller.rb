module Admin
  class AdminsController < BaseController
    def index
      @admins = AdminAccount.order(:email)
      @new_admin = AdminAccount.new
    end

    def create
      @new_admin = AdminAccount.new(email: params.dig(:admin_account, :email).to_s.strip.downcase)
      if @new_admin.save
        redirect_to admin_admins_path, notice: "Адміністратора додано."
      else
        @admins = AdminAccount.order(:email)
        flash.now[:alert] = @new_admin.errors.full_messages.to_sentence
        render :index, status: :unprocessable_entity
      end
    end

    def destroy
      admin = AdminAccount.find(params[:id])
      if AdminAccount.count <= 1
        redirect_to admin_admins_path, alert: "Не можна видалити останнього адміністратора."
      else
        admin.destroy
        redirect_to admin_admins_path, notice: "Адміністратора видалено."
      end
    end
  end
end