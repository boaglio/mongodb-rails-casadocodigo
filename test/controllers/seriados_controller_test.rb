require 'test_helper'

class SeriadosControllerTest < ActionDispatch::IntegrationTest
  setup do
    Seriado.delete_all
    @seriado = Seriado.create!(nome: 'Chaves', personagens: 'Seu Barriga, Chaves')
  end

  test "should get index" do
    get seriados_url
    assert_response :success
    assert_select 'td', 'Chaves'
  end

  test "should get new" do
    get new_seriado_url
    assert_response :success
  end

  test "should create seriado" do
    assert_difference('Seriado.count') do
      post seriados_url, params: { seriado: { nome: 'Lost', personagens: 'Jack, Kate' } }
    end

    assert_redirected_to seriado_url(Seriado.find_by(nome: 'Lost'))
  end

  test "should show seriado" do
    get seriado_url(@seriado)
    assert_response :success
  end

  test "should get edit" do
    get edit_seriado_url(@seriado)
    assert_response :success
  end

  test "should update seriado" do
    patch seriado_url(@seriado), params: { seriado: { nome: 'Chapolin' } }
    assert_redirected_to seriado_url(@seriado)
    assert_equal 'Chapolin', @seriado.reload.nome
  end

  test "should destroy seriado" do
    assert_difference('Seriado.count', -1) do
      delete seriado_url(@seriado)
    end

    assert_redirected_to seriados_url
  end
end
