stocks = [17,3,6,9,15,8,6,1,10]

def stock_picker(array)
  sell = array

  group = Hash.new(0)
  

  array.each_with_index do |buy_price, buy_day|
    profit = 0
    sell.each_with_index do |sell_price, sell_day|
      # remove all days before indicated day.
      if buy_day >= sell_day
        next
      end

      sales = sell_price - buy_price
      
      if sales > profit
        profit = sales
        group[sales] = [buy_day, sell_day]
      end
    end
  end
# store highest group[key] into grp_max then select desired index to pick.
  grp_max = group.max
  pick = grp_max[1]
  p pick

end

stock_picker(stocks)