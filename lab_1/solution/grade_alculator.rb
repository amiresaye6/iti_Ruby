def gradeCaclulator
  studentScores = []
  correctNumberOfGradesFlag = false
  correctScoreValueFlag = false

  while !correctNumberOfGradesFlag
    print"How many scores? "
    numberOfGrades = gets.chomp.to_i
    if !numberOfGrades || numberOfGrades <= 0
      puts "Invalid number of scores"
    else
      correctNumberOfGradesFlag = true
    end
  end


  for scoreIdx in 1..numberOfGrades do
    correctScoreValueFlag = false
    while !correctScoreValueFlag
      print "Enter score #{scoreIdx.to_s}: "
      currentScore = gets.chomp

      if currentScore.match?(/\A\d+\z/)
        currentScore = currentScore.to_i
        if currentScore && (0..100) === currentScore
          studentScores << currentScore
          correctScoreValueFlag = true
        else
          puts "invalid number, score must be a number form 0 to 100"
        end
      else
        puts "invalid number, score must be a number form 0 to 100"
      end
    end
  end

  puts "Results:"
  puts "\t Avrage : #{(studentScores.sum / studentScores.size.to_f).round(2)}"
  puts "\t Highest : #{studentScores.max}"
  puts "\t Lowest : #{studentScores.min}"

end

gradeCaclulator()