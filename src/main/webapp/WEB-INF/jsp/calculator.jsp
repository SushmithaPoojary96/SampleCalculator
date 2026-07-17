<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Calculator and Conversion</title>
    <link href="https://fonts.googleapis.com/css2?family=Cinzel:wght@400;700&display=swap" rel="stylesheet">
	<script src="https://cdnjs.cloudflare.com/ajax/libs/mathjs/11.7.0/math.min.js"></script>
	
      <style>
      /* Default body styling */
		body {
		    font-family: "Lucida Console", "Courier New", monospace;
		    background-color: #f9dcc4;
		    margin: 0;
		    padding: 0;
		    overflow-x: hidden; /* Prevent horizontal scrolling */
		}
		
		/* Apply box-sizing to all elements */
		* {
		    box-sizing: border-box; /* Ensures padding and borders are included in width calculation */
		}
	    /* General container for layout */
		.container {
		    width: 100%;
		    height: 100%;
		    display: flex;
		    justify-content: center;
		    align-items: center;
		    flex-direction: column;
		}
	    /* Title Bar */
		.title-bar {
		    width: 100%;
		    background-color: #000;
		    color: white;
		    text-align: center;
		    padding: 10px;
		    font-size: 24px;
		    font-weight: bold;
		    position: relative;
		    margin: 0;
		}
		.title-bar .logo {
		    width: 60px;
		    height: 40px;
		    position: absolute;
		    left: 0;
		    top: 50%;
		    transform: translateY(-50%);
		}
		.convh1 {
	        text-align: center;           
		    margin-top: 0px;          
		    margin-bottom: 20px;   
		  }
       .main-box {
		    display: flex;
		    justify-content: space-between;
		    align-items: flex-start;
		    width: 100%;  /* Ensure it takes up full width */
		    max-width: 1200px;  /* Max width to avoid overflow */
		    flex-wrap: wrap;  /* Allow content to wrap */
		    padding: 20px;
		    gap: 20px;  /* Add gap between sections */
		}

        /* Adjustments for calculator and converter to fill the container properly */
		.calculator, .converter {
		    display: flex;
		    flex-direction: column;
		    border: 3px solid black;
		    border-radius: 15px;
		    padding: 10px;
		    background-color: #000;
		    color: white;
		    flex: 1 1 45%; /* Flex to take equal space */
		    margin-bottom: 20px;
		    height: 500px;
		     
		}
        h1 {
            text-align: center;
            color: white;
            font-size: 18px;
        }
	  .calculator-display, .result-display {
	    width: 100%; /* Make it fill the calculator box */
	    padding: 8px; /* Adjust padding to control the height */
	    font-size: 1.2em; /* Adjust font size as needed */
	    box-sizing: border-box; /* Include padding in the width calculation */
	    border-radius: 8px;
	    background-color: #fff;
	    color: black;
	    margin: 5px 0; /* Space between the display fields */
	}
     .placeholder-paren {
         color: rgba(0, 0, 0, 0.3); /* Lightly blurred effect */
         pointer-events: none;
     }
        
       /* Style the parenthesis hint */
	.calculator-display-wrapper {
	    position: relative;
	    display: inline-block;
	}

	#closing-parenthesis-hint {
	    position: absolute;
	    right: 15px; /* Adjust right positioning to align better */
	    top: 50%;
	    transform: translateY(-60%);
	    font-size: 24px;
	    color: rgba(0, 0, 0, 0.2);
	    display: none;
	    pointer-events: none;
	}

       .result-display {
           height: 40px;
           font-weight: bold;
           background-color: #e0e0e0;
       }

       /* Calculator buttons layout */
       .calculator-buttons {
           display: grid;
           grid-template-columns: repeat(6, 1fr);
           grid-gap: 5px;
           width: 100%;
       }

       .calculator-buttons button {
           padding: 6px;
           font-size: 16px;
           border-radius: 5px;
           background-color: #e7ad75;
           color: black;
           border: 1px solid #8a6e45;
           cursor: pointer;
       }

       .calculator-buttons button:hover {
           background-color: #d4884f;
       }
       
       .calculator-display {
	    font-size: 1.5em;
	    padding: 10px;
	    background-color: #f0f0f0;
	    color: #333;
   		padding-right: 30px; /* Increase right padding to accommodate blurred brackets */
   		text-align: left;
   		justify-content: flex-start;
	}
	
	.blur {
	    color: #888; /* Light color to simulate blur */
	    opacity: 0.5;
	}
       

       .mode-toggle {
           display: flex;
           justify-content: center;
           margin-bottom: 10px;
       }

       .mode-toggle label {
           margin-right: 15px;
           font-size: 16px;
       }

       /* Converter styling */
       .converter {
           display: flex;
           flex-direction: column;
           border: 3px solid black;
           border-radius: 15px;
           padding: 20px;
           background-color: #000; /* Keep black background for the converter */
           color: white;
           width: 45%;
           height: 500px;
           
       }

       /* Converter tabs styling */
       .converter-tabs {
           display: flex;
           justify-content: space-around;
           margin-bottom: 20px;
       }
       
       .converter-tabs button {
           width: 18%;
           padding: 15px;
           font-size: 18px;
           border-radius: 8px;
           background-color: #f4b183;
           color: black;
           border: 2px solid black;
           cursor: pointer;
           box-shadow: 0 3px 5px rgba(0,0,0,0.2);
       }

       /* Adjust other elements in the converter to align with the calculator */
       .converter-box {
           display: flex;
           justify-content: space-between;
           margin-bottom: 10px;
           
       }

       .converter-box input {
           width: 45%;
           padding: 10px;
           font-size: 16px;
           border-radius: 5px;
           background-color: white;
           border: 1px solid black;
           color: black;
       }
        /* Base style for dropdowns */
		.converter-box select {
		    width: 100%; /* Default width - allows full width */
		    padding: 10px;
		    font-size: 16px;
		    border-radius: 5px;
		    background-color: white;
		    border: 1px solid black;
		    color: black;
		}

        /* Convert button styling */
        .convert-button {
            width: 100%;
            padding: 10px;
            font-size: 18px;
            background-color: #e7ad75;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        .convert-button:hover {
            background-color: #d4884f;
        }

        /* Styling for focused (clicked) converter buttons */
        .converter-tabs button.focused {
            background-color: white;
            color: black;
            border: 2px solid black;
        }
        
         .website-description {
            font-family: 'Great Vibes', cursive; /* Stylish cursive font */
            font-size: 16px; /* Small yet elegant size */
            line-height: 1.8; /* Improves readability with spacing */
            color: #444; /* Subtle dark gray for better contrast */
            text-align: justify; /* Justifies the paragraph */
            padding-left: 20px; /* Adds gap at the beginning */
            padding-right: 20px; /* Adds gap at the end */
            position: relative;
        }
        .website-description p {
            margin: 0;
        }
        .website-description p::after {
            content: ''; /* Creates a virtual element */
            display: block;
            text-align: center; /* Center-aligns the last line */
        }
        .website-description h2 {
		    text-align: center; /* Center-aligns the heading */
		    font-size: 24px; /* Adjust font size for emphasis */
		    margin-bottom: 0px; /* Adds space below the heading */
		    color: #333; /* Sets a professional color for the heading */
		    font-family: 'Cinzel', serif; /* Decorative font for a sophisticated look */
		}
		.empty-box {
		    width: 100%; /* Same width as main-box for alignment */
		    height: 250px; /* Adjustable height for the empty space */
		    margin: 20px auto; /* Center-align and add space around */
		}
		.thank-you {
		    width: 100%; /* Same width as main-box for alignment */
		    height: 30px; /* Adjustable height for the box */
		    margin: 0 auto; /* Center-align without extra vertical margin */
		    padding: 0; /* Remove extra padding */
		    background-color: black;
		    text-align: center;
		    display: flex; /* Use flexbox for centering */
		    align-items: center; /* Center content vertically */
		    justify-content: center; /* Center content horizontally */
		}
		
		.thank-you h3 {
		    color: #f4b183; /* Light color for text */
		    font-family: 'Cinzel', serif; /* Consistent with overall theme */
		    font-size: 18px;
		    margin: 0; /* Remove default margin */
		}
		@media (max-width: 1024px) {
		   .converter-box select {
		       width: 100%; /* Full width on medium screens */
		       font-size: 16px; /* Ensure readability */
		   }
		       .calculator, .converter {
		           width: 100%; /* Full width for stacked layout */
		           flex: none; /* Remove flex-grow and flex-shrink */
		       }
		
		       .converter-box input, .converter-box select {
		           width: 100%; /* Make the select and input fill full width */
		           font-size: 16px; /* Ensure readability on tablets */
		       }
		   }
		
		   /* Responsive adjustments for smaller tablets */
		 @media (max-width: 768px) {
		   .converter-box select {
		       width: 100%; /* Full width on smaller tablets */
		       font-size: 14px; /* Slightly smaller font for better fit */
		   }
		   }
		
		   /* Adjustments for very small screens (smartphones) */
		  @media (max-width: 480px) {
		   .converter-box select {
		       width: 100%; /* Full width for mobile screens */
		       font-size: 12px; /* Smaller font size for compact view */
		       padding: 8px; /* Reduce padding */
		   }
		
		       .main-box {
		           width: 100%; /* Full width */
		           padding: 10px;
		       }
		
		       .calculator, .converter {
		           padding: 10px;
		           border-width: 2px;
		       }
		
		       .converter-box input, .converter-box select {
		           width: 100%; /* Full width for inputs */
		           padding: 10px;
		           font-size: 14px; /* Smaller font size for mobile */
		       }
		
		       .converter-tabs button {
		           font-size: 14px; /* Adjust tab button size */
		           padding: 10px; /* Reduce padding for small screens */
		       }
		   }
		
		   /* Further optimization: allow buttons to be responsive on very narrow devices */
		   @media (max-width: 320px) {
		       .converter-tabs button {
		           width: 25%; /* Smaller buttons to fit */
		       }
		   }
    </style>
    
</head>
<!-- <body> -->

    <!-- Title Bar -->
    <div class="title-bar">
    <img class="logo" src="resources/images/logoCal.png" alt="Logo " />
     My Calculator and Conversion
		<a href="${pageContext.request.contextPath}/resources/user_manual.pdf" download="user_manual.pdf" 
		   style="float: right; color: white; text-decoration: none; margin-right: 20px; font-size: 16px;">
		   Manual
		</a>
    </div>

    <div class="container">
        <div class="main-box">
            <!-- Calculator Section -->
            <div class="calculator">
                <h1>Calculator</h1>
				<div class="calculator-display-wrapper">
				    <input type="text" class="calculator-display" id="calculator-display" onkeydown="return false;">
				    <span id="closing-parenthesis-hint" class="placeholder-paren">)</span>
				</div>
                <input type="text" class="result-display" id="result-display" readonly>

                <div class="mode-toggle">
                    <label><input type="radio" name="mode" id="deg" checked onclick="setMode('deg')"> Deg</label>
                    <label><input type="radio" name="mode" id="rad" onclick="setMode('rad')"> Rad</label>
                </div>

                <div class="calculator-buttons">
                    <!-- Trigonometric and Math functions -->
                    <button onclick="insertFunction('sin')">sin</button>
                    <button onclick="insertFunction('cos')">cos</button>
                    <button onclick="insertFunction('tan')">tan</button>
                    <button onclick="insertFunction('asin')">sin⁻¹</button>
                    <button onclick="insertFunction('acos')">cos⁻¹</button>
                    <button onclick="insertFunction('atan')">tan⁻¹</button>
                    <button onclick="insertFunction('log10')">log</button>
                    <button onclick="insertLn()">ln</button>
                    <button onclick="insertConstant('π')">π</button>
                    <button onclick="insertConstant('e')">e</button>

                    <!-- Other math operations -->
                    <button onclick="insertExponent()">xⁿ</button>
                    <button onclick="insertTenPower()">10ⁿ</button>
					<button onclick="insertSquare()">x²</button>
					<button onclick="insertCube()">x³</button>
                    <button onclick="insertFactorial()">n!</button>
                    <button onclick="insertSquareRoot()">√</button>
                    <button onclick="insertCubeRoot()">³√</button>
                    <button onclick="insertReciprocal()">1/x</button>
                    <button onclick="clearDisplay()">AC</button>
                    <button onclick="insertOperator('(')">(</button>
                    <button onclick="insertOperator(')')">)</button>
                    <button onclick="insertOperator('%')">%</button>
                    <button onclick="negate()">±</button>
                    <button onclick="evaluateAnswer()">=</button>

                    <!-- Number and basic operator buttons -->
                    <button onclick="insertNumber(7)">7</button>
                    <button onclick="insertNumber(8)">8</button>
                    <button onclick="insertNumber(9)">9</button>
                    <button onclick="insertOperator('/')">÷</button>
                    <button onclick="insertOperator('*')">×</button>
                    <button onclick="backspace()">Back</button>

                    <button onclick="insertNumber(4)">4</button>
                    <button onclick="insertNumber(5)">5</button>
                    <button onclick="insertNumber(6)">6</button>
                    <button onclick="insertOperator('-')">−</button>
                    <button onclick="insertOperator('+')">+</button>
                    <button onclick="insertDecimal()">.</button>

                    <button onclick="insertNumber(1)">1</button>
                    <button onclick="insertNumber(2)">2</button>
                    <button onclick="insertNumber(3)">3</button>
                    <button onclick="insertNumber(0)">0</button>
                    <button onclick="random()">RND</button>

                    <!-- Memory functions -->
                    <button onclick="memoryAdd()">M+</button>
                    <button onclick="memorySubtract()">M-</button>
                    <button onclick="memoryRecall()">MR</button>
                    <button onclick="memoryClear()">MC</button>
                    <button onclick="memoryRecallClear()">MRC</button>
                    <button onclick="insertFunction('exp')">EXP</button>
                    <button onclick="insertAns()">ANS</button>
                    
                </div>
            </div>
            
             <!-- Converter Section -->
            <div class="converter">
                <h1 class="convh1">Conversion</h1>

                <div id="converter-tabs" class="converter-tabs">
                    <!-- Buttons to select conversion type -->
                    <button onclick="showDropdown('Length')">Length</button>
                    <button onclick="showDropdown('Temp')">Temp</button>
                    <button onclick="showDropdown('Area')">Area</button>
                    <button onclick="showDropdown('Volume')">Volume</button>
                    <button onclick="showDropdown('Weight')">Weight</button>
                    <button onclick="showDropdown('Time')">Time</button>
                    <button onclick="showDropdown('Speed')">Speed</button>
                    <button onclick="showDropdown('Data')">Data</button>
                    <button onclick="showDropdown('Fuel')">Fuel</button>
                    <button onclick="showDropdown('Pressure')">Pressure</button>
                    <div id="navigation-arrows">
                        <button id="prev-arrow" class="nav-arrow" onclick="prevButtons()"
                            style="display:none;">&lt;</button>
                        <button id="next-arrow" class="nav-arrow" onclick="nextButtons()">&gt;</button>
                    </div>

                </div>
                <!-- Arrow buttons to navigate through conversion types -->
                <!-- From and To headings -->
                <div class="converter-box">
                    <div style="width: 45%; text-align: left;color: #f4b183; ">
                        <label for="from-value">From:</label>
                    </div>
                    <div style="width: 48%; text-align: left;color: #f4b183">
                        <label for="to-value">To:</label>
                    </div>
                </div>
                <!-- Dropdown for units and conversion input/output -->
                <div class="converter-box">

                    <input type="text" id="from-value" placeholder="Enter value" oninput="convert(); restrictInputToNumbers(this)">
                    <button id="exchange-button" onclick="exchangeValues()"
                        style="background-color: #f4b183; border: none; cursor: pointer;">⇄</button>
                    <input type="text" id="to-value" readonly>
                </div>
                <div class="converter-box">
                    <select id="from-unit" onchange="convert()"></select>
                    <select id="to-unit" onchange="convert()"></select>
                </div>
            </div>

        </div>
    </div>
    
     <!-- Empty Box for Spacing -->
    <div class="empty-box"></div>

    <!-- ABOUT Section -->
    <div class="website-description">
        <h2>ABOUT</h2>
        <p>
				Welcome to our all-in-one Calculator and Converter tool—your ultimate solution for quick and accurate calculations and conversions! Whether you're tackling complex math problems, managing finances, or simply converting units like length, weight, or currency, our intuitive platform is designed to make your tasks effortless. Perfect for students, professionals, and everyday users, our tools are here to simplify your work and save time.
				Explore, calculate, and convert seamlessly—all in one place! With features like real-time calculations, precise unit conversions, and an easy-to-use interface, this tool is built to cater to diverse needs. Whether you're a student solving equations, a professional handling critical data, or a homemaker managing <span style="align:center;">household tasks, we've got you covered.</span>
        </p>
    </div>
        <!-- CONTACT US Section -->
    <div class="contact-us" style="margin-top: 50px; padding: 20px; background-color: #f4b183; border-radius: 15px; width: 100%;  text-align: center;">
        <h2 style="font-family: 'Great Vibes', cursive; color: #333;">Contact Us</h2>
        <p style="font-family: 'Great Vibes', cursive; font-size: 16px; color: #444;">
            Have any questions, feedback, or suggestions? We'd love to hear from you! Reach out to us at:
        </p>
        <p style="font-family: 'Lucida Console', 'Courier New', monospace; font-size: 16px; color: #444; font-weight: bold;">
            Email: calculators380@gmail.com
        </p>
        <p style="font-family: 'Great Vibes', cursive; font-size: 16px; color: #444;">
           
        </p>
    </div>
  </div>

  <div class="thank-you"><h3>Thank you</h3></div>
    
    
<!-- Calculator -->
    <script>
	    let currentMode = 'deg';
	    const display = document.getElementById("calculator-display");
	    const resultDisplay = document.getElementById("result-display");
	    let memory = 0;
	    let functionActive = false;
	    let openBracketCount = 0; // Track the number of unmatched open brackets
	    let ans = 0;

	    
        function setMode(mode) {
            currentMode = mode;
            evaluateExpression();
        }
        

        function insertNumber(num) {
            if (functionActive) {
                display.value += num;
                evaluateExpression();
            } else {
                display.value += num;
                evaluateExpression();
            }
        }
        
        
        function insertOperator(operator) {
            if (operator === '(') {
                openBracketCount++; // Increment for each opening bracket
                display.value += operator;
            } else if (operator === ')' && openBracketCount > 0) {
                openBracketCount--; // Decrement for each closing bracket
                display.value += operator;
            } else if (operator !== '(' && operator !== ')') {
                display.value += operator;  // Add other operators directly
            }
            updateBlurredBrackets(); // Update the blurred parenthesis hint
            evaluateExpression();  // Dynamically evaluate after any operator insertion
        }


        function insertFunction(func) {
            // Append the function with an open parenthesis to the display for user visibility
            display.value += func + '(';
            openBracketCount++; // Increase unmatched open bracket count
            updateBlurredBrackets(); // Show blurred parenthesis hints
            
            // Do not evaluate if the function is just inserted
            if (display.value.endsWith(func + '(')) {
                resultDisplay.value = ""; // Do not evaluate
                return;
            }
            
            evaluateExpression(); // Real-time evaluation if more input is added after the function
        }

        function insertSquare() {
            let displayValue = display.value.trim();

            // Count the number of open and close parentheses
            let openParenthesesCount = (displayValue.match(/\(/g) || []).length;
            let closeParenthesesCount = (displayValue.match(/\)/g) || []).length;

            // If the expression ends with an open parenthesis or if there is no value
            if (displayValue.endsWith("(") || displayValue === "") {
				return;
            }

            // Handle cases where a trigonometric function is open (sin, cos, tan)
            if (displayValue.includes("sin(") || displayValue.includes("cos(") || displayValue.includes("tan(")) {
                let lastOpenFunctionIndex = Math.max(displayValue.lastIndexOf("sin("),
                                                     displayValue.lastIndexOf("cos("),
                                                     displayValue.lastIndexOf("tan("));
                if (lastOpenFunctionIndex !== -1) {
                    let functionContent = displayValue.slice(lastOpenFunctionIndex + 4); // Skip the "sin(", "cos(", "tan("

                    // If there are balanced parentheses, apply square to the whole function
                    if (openParenthesesCount === closeParenthesesCount) {
                        display.value = ( + displayValue + )²;
                    } else {
                        // If parentheses are not balanced, apply square to the argument inside the function
                        if (functionContent.startsWith("(") && functionContent.endsWith(")")) {
                            // Wrap the entire function call in parentheses and apply square
                            display.value = displayValue.slice(0, lastOpenFunctionIndex + 4) + "(" + functionContent + ")²";
                        } else {
                            // Apply square directly to the argument if no parentheses are around
                            display.value = displayValue.slice(0, lastOpenFunctionIndex + 4) + "(" + functionContent + ")²";
                        }
                    }
                }
            } else if (displayValue.endsWith(")")) {
                // If the expression ends with closing parentheses, apply square to the entire expression
                if (openParenthesesCount === closeParenthesesCount) {
                    display.value = ( + displayValue + )²;
                } else {
                    display.value += "²"; // Apply square to the inside expression
                }
            } else if (displayValue.endsWith("²")) {
                // If the expression already has a square, apply square to the entire expression
                display.value = ( + displayValue + )²;
            } else if (displayValue.includes("sin(") || displayValue.includes("cos(") || displayValue.includes("tan(")) {
                // If the function is open but no closing parenthesis, assume a zero argument
                return; // Add default argument with square
            } else {
                // Case: No function open, just square the entire expression
                display.value = ( + displayValue + )²;
            }

            // Evaluate the updated expression
            evaluateExpression();
        }

        function insertCube() {
            let displayValue = display.value.trim();

            // Count the number of open and close parentheses
            let openParenthesesCount = (displayValue.match(/\(/g) || []).length;
            let closeParenthesesCount = (displayValue.match(/\)/g) || []).length;

            // If the expression ends with an open parenthesis or if there is no value
            if (displayValue.endsWith("(") || displayValue === "") {
				return;
            }

            // Handle cases where a trigonometric function is open (sin, cos, tan)
            if (displayValue.includes("sin(") || displayValue.includes("cos(") || displayValue.includes("tan(")) {
                let lastOpenFunctionIndex = Math.max(displayValue.lastIndexOf("sin("),
                                                     displayValue.lastIndexOf("cos("),
                                                     displayValue.lastIndexOf("tan("));
                if (lastOpenFunctionIndex !== -1) {
                    let functionContent = displayValue.slice(lastOpenFunctionIndex + 4); // Skip the "sin(", "cos(", "tan("

                    // If there are balanced parentheses, apply cube to the whole function
                    if (openParenthesesCount === closeParenthesesCount) {
                        display.value = ( + displayValue + )³; // Apply cube to the entire function
                    } else {
                        // If parentheses are not balanced, apply cube to the argument inside the function
                        if (functionContent.startsWith("(") && functionContent.endsWith(")")) {
                            // Wrap the entire function call in parentheses and apply cube
                            display.value = displayValue.slice(0, lastOpenFunctionIndex + 4) + "(" + functionContent + ")³";
                        } else {
                            // Apply cube directly to the argument if no parentheses are around
                            display.value = displayValue.slice(0, lastOpenFunctionIndex + 4) + "(" + functionContent + ")³";
                        }
                    }
                }
            } else if (displayValue.endsWith(")")) {
                // If the expression ends with closing parentheses, apply cube to the entire expression
                if (openParenthesesCount === closeParenthesesCount) {
                    display.value = ( + displayValue + )³;
                } else {
                    display.value += "³"; // Apply cube to the inside expression
                }
            } else if (displayValue.endsWith("³")) {
                // If the expression already has a cube, apply cube to the entire expression
                display.value = ( + displayValue + )³;
            } else if (displayValue.includes("sin(") || displayValue.includes("cos(") || displayValue.includes("tan(")) {
                // If the function is open but no closing parenthesis, assume a zero argument
				return;
            } else {
                // Case: No function open, just cube the entire expression
                display.value = ( + displayValue + )³;
            }

            // Replace ³ with ^3 for evaluation using math.js
            const expressionToEvaluate = display.value.replace(/²/g, "^2").replace(/³/g, "^3");
            try {
                resultDisplay.value = math.evaluate(expressionToEvaluate);
            } catch (error) {
                resultDisplay.value = "Error";
            }

            // Evaluate the updated expression
            evaluateExpression();
        }

 
        function insertExponent() {
            const displayValue = display.value || "0"; // Default to 0 if no number is entered
            display.value = displayValue + "^";
            // Allow user to enter exponent after "^"
            evaluateExpression();
        }

        function insertTenPower() {
            const displayValue = display.value.trim(); // Get the current display value
            if (displayValue === "") {
                // If the display is empty, just start with "10^("
                display.value = "10^";
            } else {
                // Append "×10^" to the current value in the display
                display.value += "×10^";
            }
            evaluateExpression(); // Evaluate the expression after inserting 10^
        }

        
        
        function insertFactorial() {
            let displayValue = display.value.trim();

            try {
                // Check if the last character is a digit or a closing parenthesis (valid for factorial)
                if (/\d$/.test(displayValue) || /\)$/.test(displayValue) || /\!$/.test(displayValue)) {
                    // Append '!' to the display value
                    display.value += "!";
                    console.log("After adding '!':", display.value);  // Debug log
                    evaluateExpression(); // Dynamically evaluate the expression
                } else {
                    // Handle invalid placement of '!'
                    console.error("Invalid factorial placement.");
                    return;
                }
            } catch (error) {
                // Gracefully handle errors
                console.error("Evaluation Error:", error);
                resultDisplay.value = "Error"; // Show error in result
            }
        }
        
     	// Calculate factorial and return in scientific notation
        function calculateFactorial(n) {
            if (n < 0) return NaN; // Factorial for negative numbers doesn't exist
            if (n === 0 || n === 1) return 1; // Base case: 0! = 1! = 1
            
            let result = 1;
            for (let i = 2; i <= n; i++) {
                result *= i;
            }

            // If factorial result is too large, return as scientific notation
            if (result > Number.MAX_VALUE) {
                return result.toExponential(); // Return scientific notation (e.g., 9.332621544 × 10^157)
            }

            return result;
        }

       
        function insertReciprocal() {
            let displayValue = display.value.trim();

            // Handle cases where display is empty or zero (prevention of divide by zero)
            if (displayValue === '' || displayValue === '0') {
                display.value = '1/0';
                resultDisplay.value = 'Infinity'; // Prevent divide by zero
            } else if (displayValue.includes('(') && !displayValue.endsWith(')')) {
                // Case 1: Function has an open parenthesis but no closing parenthesis (e.g., sin(, cos(, tan())
                if (displayValue.includes('sin(')) {
                    display.value = displayValue.replace('sin(', 'sin((1/');
                } else if (displayValue.includes('cos(')) {
                    display.value = displayValue.replace('cos(', 'cos((1/');
                } else if (displayValue.includes('tan(')) {
                    display.value = displayValue.replace('tan(', 'tan((1/');
                } else {
                    display.value = '(1/' + displayValue + ')';
                }
                evaluateExpression();
            } else if (displayValue.endsWith(')')) {
                // Case 2: Expression is properly enclosed with parentheses (like sin(2), cos(3), etc.)
                if (displayValue.includes('sin(') || displayValue.includes('cos(') || displayValue.includes('tan(')) {
                    display.value = '(1/' + displayValue + ')'; // Wrap function in 1/() for proper reciprocal
                } else {
                    display.value = '(1/' + displayValue + ')'; // Simple reciprocal for numbers
                }
                evaluateExpression();
            } else {
                // Case 3: Simple reciprocal for a value or expression
                display.value = '(1/' + displayValue + ')';
                evaluateExpression();
            }
        }


		// Event handler for dynamic evaluation inside the square root
		function insertSquareRoot() {
		    let displayValue = display.value.trim();
		
		    // Add "√(" to the display
		    display.value += "√(";
		    openBracketCount++; // Track unmatched open parentheses
		
		    // Dynamically evaluate the expression
		    const expressionToEvaluate = display.value
		        .replace(/√\(/g, "sqrt(")
		        .replace(/³√\(/g, "cbrt(")
		        .replace(/²/g, "^2")
		        .replace(/³/g, "^3");
		
		    try {
		        resultDisplay.value = math.evaluate(expressionToEvaluate);
		    } catch (error) {
		        resultDisplay.value = "Error";
		    }
		}

		function insertCubeRoot() {
		    let displayValue = display.value.trim();
		
		    // Add "³√(" to the display
		    display.value += "³√(";
		    openBracketCount++; // Track unmatched open parentheses
		
		    // Dynamically evaluate the expression
		    const expressionToEvaluate = display.value
		        .replace(/√\(/g, "sqrt(")
		        .replace(/³√\(/g, "cbrt(")
		        .replace(/²/g, "^2")
		        .replace(/³/g, "^3");
		
		    try {
		        resultDisplay.value = math.evaluate(expressionToEvaluate);
		    } catch (error) {
		        resultDisplay.value = "Error";
		    }
		}


        function updateBlurredBrackets() {
            const closingParenHint = document.getElementById('closing-parenthesis-hint');
            closingParenHint.innerHTML = ')'.repeat(openBracketCount);
            closingParenHint.style.display = openBracketCount > 0 ? 'inline' : 'none';
        }

        function updateDisplayWithBlurredParenthesis() {
            display.value += ')';
            display.setSelectionRange(display.value.length - 1, display.value.length - 1);
            evaluateExpression();
        }

		// Function to insert constants like π and e, displaying π in the input field
		function insertConstant(constant) {
		    // If constant is "π", display it as "π" but store it as "pi" for evaluation
		    if (constant === 'π') {
		        display.value += 'π';
		    } else if (constant === 'e') {
		        display.value += 'e';
		    }
		    evaluateExpression();
		}
     
     // Function to insert natural logarithm (ln) without calling any other function
		function insertLn() {
		    // Display "ln(" to the user
		    display.value += "ln(";
		    openBracketCount++; // Increase unmatched open bracket count for parentheses
		    updateBlurredBrackets(); // Update visual hints for parentheses
		
		    // Do not evaluate immediately
		    if (display.value.endsWith("ln(")) {
		        resultDisplay.value = ""; // Clear result display
		        return;
		    }
		
		    evaluateExpression(); // Evaluate as more input is added
		}

		function negate() {
		    let displayValue = display.value.trim();

		    // If the display is empty, we start with "-".
		    if (displayValue === "") {
		        display.value = "-";
		        return;
		    }

		    // Find the last number or expression in the display
		    const lastNumberMatch = displayValue.match(/-?\d+(\.\d+)?$/);
		    if (lastNumberMatch) {
		        const lastNumber = lastNumberMatch[0];
		        const startIdx = displayValue.lastIndexOf(lastNumber);

		        // Toggle the sign of the last number
		        if (lastNumber.startsWith("-")) {
		            // If negative, make it positive
		            display.value = displayValue.slice(0, startIdx) + lastNumber.slice(1);
		        } else {
		            // If positive, make it negative
		            display.value = displayValue.slice(0, startIdx) + "-" + lastNumber;
		        }
		    } else {
		        // If there is no clear number (e.g., ends with operator), start a negative sign
		        display.value += "-";
		    }

		    evaluateExpression(); // Update the result display
		}


        function insertDecimal() {
            display.value += '.';
            evaluateExpression();
        }

	     // Clear display function should hide blurred closing parenthesis
	    function clearDisplay() {
	        display.value = '';
	        resultDisplay.value = '';
	        openBracketCount = 0; // Reset bracket count on clear
	        updateBlurredBrackets();
	    }


	    function backspace() {
	        const functions = ['sin', 'cos', 'tan', 'asin', 'acos', 'atan', 'log10', 'log', 'sqrt', 'cbrt', 'exp', 'factorial', 'square', 'cube'];
	        const displayValue = display.value;

	        // Check if the end of the display value matches any function name
	        for (let func of functions) {
	            if (displayValue.endsWith(func + '(')) {
	                // Remove the entire function name and open bracket
	                display.value = displayValue.slice(0, -func.length - 1);
	                openBracketCount--; // Adjust bracket count if an open bracket was removed
	                updateBlurredBrackets();
	                evaluateExpression();
	                return; // Exit after removing the function
	            }
	        }

	        // If no function name is at the end, proceed with normal backspace
	        const lastChar = displayValue.slice(-1);
	        if (lastChar === '(') {
	            openBracketCount--;
	        } else if (lastChar === ')' && openBracketCount < (displayValue.match(/\(/g) || []).length) {
	            openBracketCount++;
	        }

	        // Remove the last character
	        display.value = displayValue.slice(0, -1);
	        updateBlurredBrackets();
	        evaluateExpression();
	    }



        function random() {
            display.value += Math.random().toFixed(2);
            evaluateExpression();
        }
          
       function calculate() {
		    try {
		        let expression = display.value;
		
		        // Replace ANS with the stored value of ans if it exists in the expression
		        expression = expression.replace(/ANS/g, ans);
		
		        // Evaluate the current expression and update the result display
		        const result = math.evaluate(expression);
		        resultDisplay.value = result;
		        ans = parseFloat(result); // Store the result in ans
		
		        // Retain only the expression in the display
		        display.value = expression;
		    } catch (error) {
		        console.error("Calculation error:", error);
		        resultDisplay.value = 'Error';
		    }
		}


        // Insert the last calculated answer (ANS) as a numeric value in the display
        function insertAns() {
		    display.value += ans; // Append the numeric ans value to the expression
		    evaluateExpression(); // Update the result display dynamically
		}
       

        function evaluateExpression() {
            try {
                let expression = display.value;
                console.log("Original Expression:", expression);
                
                // Replace "³√" with "cbrt" and "√" with "sqrt" for math.js compatibility
                expression = expression.replace(/³√\(/g, "cbrt(").replace(/√\(/g, "sqrt(");
                
                // Replace "×10^" with "*10^" for math.js compatibility
                expression = expression.replace(/×10\^/g, "*10^");
                
                // Replace ⁿ with ^ for math.js compatibility
                expression = expression.replace(/(\d+|[a-zA-Z_][a-zA-Z0-9_]*)ⁿ/g, "$1^"); // Handle xⁿ or 10ⁿ
                
                // Replace factorials in the expression dynamically
                let factorialRegex = /(\d+)!/g;
                while (factorialRegex.test(expression)) {
                    console.log("Before factorial replacement:", expression); // Debug log
                    expression = expression.replace(factorialRegex, (match, number) => {
                        let factorialResult = calculateFactorial(parseInt(number)); // Compute factorial
                        
                        // If the result is too large, display it in scientific notation
                        if (factorialResult === Infinity || factorialResult > Number.MAX_VALUE) {
                            console.log(Factorial of ${number} is too large, setting to Infinity.);
                            return "Infinity"; // Return Infinity if the result is too large
                        }

                        console.log(Replacing factorial: ${number}! = ${factorialResult}); // Debug log
                        return factorialResult; // Replace with factorial result
                    });
                }
                
                // Replace π and e with their numeric values for correct evaluation
                expression = expression.replace('π', Math.PI).replace('e', Math.E); 
                
                // Replace all trigonometric functions (e.g., sin(1/2)) for math.js compatibility
                expression = expression.replace(/sin\(/g, "sin(").replace(/cos\(/g, "cos(").replace(/tan\(/g, "tan(");

                // Handle reciprocal display for trigonometric, logarithmic, and root functions
                expression = expression.replace(/1\/sin/g, '1/sin')
                                       .replace(/1\/cos/g, '1/cos')
                                       .replace(/1\/tan/g, '1/tan')
                                       .replace(/1\/log/g, '1/log')
                                       .replace(/1\/ln/g, '1/ln')
                                       .replace(/1\/sqrt/g, '1/sqrt')
                                       .replace(/1\/cbrt/g, '1/cbrt');
                
                // Replace constants and other functions
                expression = expression.replace(/π/g, "pi").replace(/ln\(/g, "log(").replace(/ANS/g, ans);
                expression = expression.replace(/²/g, "^2").replace(/³/g, "^3");
                
                // Replace √ with sqrt for math.js compatibility
                expression = expression.replace(/√\(/g, "sqrt(");
                // Handle ² and ³ by converting them into exponentiation
                expression = expression.replace(/(\d+|\))²/g, "($1)^2");
                expression = expression.replace(/(\d+|\))³/g, "($1)^3");

                
		        // Handle trigonometric calculations dynamically based on mode
        expression = expression.replace(/(sin|cos|tan|asin|acos|atan)\(([^()]+)\)/g, (match, func, value) => {
            const parsedValue = eval(value); // Evaluate inner expression
            if (isNaN(parsedValue)) return match; // Ignore invalid inputs
            
            if (["sin", "cos", "tan"].includes(func)) {
                // Convert input to radians if mode is degrees
                const angle = currentMode === "deg" ? toRadians(parsedValue) : parsedValue;
                switch (func) {
                    case "sin": return Math.sin(angle);
                    case "cos": return Math.cos(angle);
                    case "tan": return Math.tan(angle);
                }
            } else if (["asin", "acos", "atan"].includes(func)) {
                // Inverse trig functions: Convert output to degrees if in "deg" mode
                const result = (() => {
                    switch (func) {
                        case "asin": return Math.asin(parsedValue);
                        case "acos": return Math.acos(parsedValue);
                        case "atan": return Math.atan(parsedValue);
                    }
                })();
                return currentMode === "deg" ? toDegrees(result) : result;
            }
            return match;
        });

		         // Handle dynamic trigonometric input (e.g., sin(30, asin(0.5)
		       	 expression = expression.replace(/(sin|cos|tan|asin|acos|atan)\(([^()]*?)$/, (match, func, value) => {
			            const parsedValue = parseFloat(value);
			            if (isNaN(parsedValue)) return match; // Ignore invalid inputs
			            
			            if (["sin", "cos", "tan"].includes(func)) {
			                const angle = currentMode === "deg" ? toRadians(parsedValue) : parsedValue;
			                switch (func) {
			                    case "sin": return Math.sin(angle);
			                    case "cos": return Math.cos(angle);
			                    case "tan": return Math.tan(angle);
			                }
			            } else if (["asin", "acos", "atan"].includes(func)) {
			                const result = (() => {
			                    switch (func) {
			                        case "asin": return Math.asin(parsedValue);
			                        case "acos": return Math.acos(parsedValue);
			                        case "atan": return Math.atan(parsedValue);
			                    }
			                })();
			                return currentMode === "deg" ? toDegrees(result) : result;
			            }
			            return match;
			        });


                // Balance parentheses dynamically
                const openParens = (expression.match(/\(/g) || []).length;
                const closeParens = (expression.match(/\)/g) || []).length;
                if (openParens > closeParens) {
                    expression += ")".repeat(openParens - closeParens);
                }
                console.log("Expression after balancing parentheses:", expression);

                // Evaluate the expression
                let result = math.evaluate(expression);
                console.log("Raw Evaluated Result:", result);

                // Correct floating-point errors for near-integer results
                if (Math.abs(result - Math.round(result)) < 1e-10) {
                    result = Math.round(result);
                }

                
                // Handle large numbers and infinities
                if (Math.abs(result) > Number.MAX_VALUE) {
                    result = result > 0 ? Infinity : -Infinity;
                }

                // Display the result
                resultDisplay.value = isNaN(result) ? "Error" : result;
                console.log("Final Evaluated Result:", result);
            } catch (error) {
                console.error("Evaluation error:", error);
                resultDisplay.value = "Error";
            }
        }


        // Helper functions to convert between degrees and radians
        function toRadians(degrees) {
            return degrees * Math.PI / 180;
        }

        function toDegrees(radians) {
            return radians * 180 / Math.PI;
        }




        // Memory functions
        function memoryAdd() {
            memory += parseFloat(resultDisplay.value || 0);
        }

        function memorySubtract() {
            memory -= parseFloat(resultDisplay.value || 0);
        }

        function memoryRecall() {
            display.value += memory;
            evaluateExpression();
        }

        function memoryClear() {
            memory = 0;
        }

        function memoryRecallClear() {
            display.value = memory;
            evaluateExpression();
            memory = 0;
        }

        function evaluateAnswer() {
            try {
                let expression = display.value;

                // Step 1: Replace ANS with stored value if it exists
                expression = expression.replace(/ANS/g, ans);

                // Step 2: Replace π and e with their numeric values
                expression = expression.replace(/π/g, Math.PI).replace(/e/g, Math.E);

                // Step 3: Replace "ln" with "log" for correct interpretation
                expression = expression.replace(/ln\(/g, "log(");

                // Step 4: Replace exponentiation symbols (², ³, etc.) with **2, **3, etc.
                expression = expression.replace(/(\d+)(²)/g, (match, num) => ${num}**2)
                                       .replace(/(\d+)(³)/g, (match, num) => ${num}**3)
                                       .replace(/(\d+)(⁴)/g, (match, num) => ${num}**4)  // Handling ⁴
                                       .replace(/(\d+)(⁵)/g, (match, num) => ${num}**5);  // Handling ⁵
                                       
                // Step 5: Optional - Remove any lingering invalid characters (for debugging)
                expression = expression.replace(/[^\w\s\+\-\*\/\(\)\.^]/g, "");

                // Debug log the expression before evaluation to check replacements
                console.log("Expression before evaluation:", expression);

                // Step 6: Handle trigonometric functions with the correct mode
                expression = expression.replace(/(sin|cos|tan|asin|acos|atan)\(([^()]+)\)/g, (match, func, value) => {
                    const angle = currentMode === 'deg' ? toRadians(parseFloat(value)) : parseFloat(value);
                    switch (func) {
                        case 'sin': return Math.sin(angle);
                        case 'cos': return Math.cos(angle);
                        case 'tan': return Math.tan(angle);
                        case 'asin': return currentMode === 'deg' ? toDegrees(Math.asin(parseFloat(value))) : Math.asin(parseFloat(value));
                        case 'acos': return currentMode === 'deg' ? toDegrees(Math.acos(parseFloat(value))) : Math.acos(parseFloat(value));
                        case 'atan': return currentMode === 'deg' ? toDegrees(Math.atan(parseFloat(value))) : Math.atan(parseFloat(value));
                        default: return match;
                    }
                });

                // Step 7: Evaluate the expression using math.js
                const result = math.evaluate(expression);

                // Step 8: Debugging: Log result after evaluation to confirm correctness
                console.log("Result after evaluation:", result);

                // Step 9: Display result and store for future use
                resultDisplay.value = result;
                ans = result; // Store the result in ans for future use
            } catch (error) {
                // Step 10: Catch and display errors
                console.error("Evaluation error:", error);
                resultDisplay.value = 'Error'; // Display error message if evaluation fails
            }
        }




    </script>

<!-- Conversion -->
<script>
	let currentSet = 0;  // Index of current button set (0 means the first set)
	const buttonsPerSet = 5;  // Number of buttons to display per set
	const buttons = document.querySelectorAll('.converter-tabs button:not(.nav-arrow)'); // Get all buttons except navigation arrows
	
	// Function to show the current set of buttons and manage visibility of navigation arrows
	function showButtons() {
	    buttons.forEach((button, index) => {
	        button.style.display = 'none';  // Hide all buttons initially
	        if (index >= currentSet * buttonsPerSet && index < (currentSet + 1) * buttonsPerSet) {
	            button.style.display = 'inline-block';  // Show buttons in the current set
	        }
	    });
	
	    // Manage visibility of navigation arrows based on current set
	    const prevArrow = document.getElementById('prev-arrow');
	    const nextArrow = document.getElementById('next-arrow');
	
	    if (currentSet === 0) {
	        // Hide the Previous arrow on the first set and show Next if more sets exist
	        prevArrow.style.display = 'none';
	        nextArrow.style.display = buttons.length > buttonsPerSet ? 'inline-block' : 'none';
	    } else if ((currentSet + 1) * buttonsPerSet >= buttons.length) {
	        // Hide the Next arrow on the last set and show Previous arrow
	        nextArrow.style.display = 'none';
	        prevArrow.style.display = 'inline-block';
	    } else {
	        // Show both arrows for intermediate sets
	        prevArrow.style.display = 'inline-block';
	        nextArrow.style.display = 'inline-block';
	    }
	}
	
	// Function to show the next set of buttons
	function nextButtons() {
	    if ((currentSet + 1) * buttonsPerSet < buttons.length) {
	        currentSet++;
	        showButtons();
	        updateSelectedCategory(); // Update category display after changing button set
	    }
	}
	
	// Function to show the previous set of buttons
	function prevButtons() {
	    if (currentSet > 0) {
	        currentSet--;
	        showButtons();
	        updateSelectedCategory(); // Update category display after changing button set
	    }
	}
	
	// Function to update selected category based on the first visible button in the current set
	function updateSelectedCategory() {
	    const firstVisibleButton = buttons[currentSet * buttonsPerSet];
	    if (firstVisibleButton && firstVisibleButton.textContent !== '<' && firstVisibleButton.textContent !== '>' && conversionFactors[firstVisibleButton.textContent]) {
	        const category = firstVisibleButton.textContent;
	        showDropdown(category); // Update dropdowns and trigger conversion based on the category
	    }
	}
	
	function restrictInputToNumbers(input) {
	    // Replace any non-numeric characters except for '.' to allow decimals
	    input.value = input.value.replace(/[^0-9.]/g, '');

	    // Prevent entering more than one '.'
	    if ((input.value.match(/\./g) || []).length > 1) {
	        input.value = input.value.slice(0, -1);
	    }
	}
	
	// Initial call to display the first set of buttons
	showButtons();
		
	
	let selectedCategory = 'Fuel';  // Default selected category
    // Conversion factors for different units
    const conversionFactors = {
   		Length: {
   	        'Kilometers (km)': 1000,
   	        'Centimeters (cm)': 0.01,
   	        'Feet (ft)': 0.3048,
   	        'Inches (in)': 0.0254,
   	        'Miles (mi)': 1609.34,
   	        'Meters (m)': 1,
   	        'Millimeters (mm)': 0.001,
   	        'Micrometers (µm)': 1e-6,
   	        'Nanometers (nm)': 1e-9,
   	        'Light Years (ly)': 9.461e15
   	    },
        Temp: {
            'Celsius (°C)': 'Celsius',
            'Fahrenheit (°F)': 'Fahrenheit',
            'Kelvin (K)': 'Kelvin'
        },
        Area: {
            'Square Meters (m²)': 1, // Base unit
            'Square Kilometers (km²)': 1e6, // 1 square kilometer = 1,000,000 m²
            'Square Millimeters (mm²)': 1e-6, // 1 square millimeter = 1e-6 m²
            'Square Micrometers (µm²)': 1e-12, // 1 square micrometer = 1e-12 m²
            'Square Miles (mi²)': 2.59e6, // 1 square mile = 2.59 million m²
            'Square Yards (yd²)': 0.836127, // 1 square yard = 0.836127 m²
            'Square Feet (ft²)': 0.092903, // 1 square foot = 0.092903 m²
            'Square Inches (in²)': 0.00064516, // 1 square inch = 0.00064516 m²
            'Acres (ac)': 4046.86, // 1 acre = 4046.86 m²
            'Hectares (ha)': 10000 // 1 hectare = 10000 m²
        },
        Volume: {
            'Liters': 1, // Base unit
            'Cubic Meters (m³)': 1000, // 1 cubic meter = 1000 liters
            'Milliliters': 0.001, // 1 milliliter = 0.001 liters
            'Gallons (US)': 3.78541, // 1 gallon = 3.78541 liters
            'Cubic Kilometers (km³)': 1e12, // 1 cubic kilometer = 1 trillion liters
            'Cubic Centimeters (cm³)': 1e-3, // 1 cubic centimeter = 0.001 liters
            'Cubic Millimeters (mm³)': 1e-6, // 1 cubic millimeter = 0.000001 liters
            'US Quarts (qt)': 0.946353, // 1 US quart = 0.946353 liters
            'US Pints (pt)': 0.473176 // 1 US pint = 0.473176 liters
        },
        Weight: {
            'Kilograms (kg)': 1, // Base unit
            'Grams (g)': 0.001, // 1 gram = 0.001 kg
            'Milligrams (mg)': 1e-6, // 1 milligram = 1e-6 kg
            'Micrograms (µg)': 1e-9, // 1 microgram = 1e-9 kg
            'Pounds (lbs)': 0.453592, // 1 pound = 0.453592 kg
            'Ounces (oz)': 0.0283495, // 1 ounce = 0.0283495 kg
            'Tons (t)': 1000, // 1 ton = 1000 kg
            'Metric Tons (tonnes)': 1000, // 1 metric ton = 1000 kg
            'Long Tons (UK)': 1016.05, // 1 long ton (UK) = 1016.05 kg
            'Short Tons (US)': 907.185, // 1 short ton (US) = 907.185 kg
            'Atomic Mass (amu)': 1.66053906660e-27, // 1 atomic mass unit = 1.66053906660e-27 kg
            'Carats (ct)': 0.0002 // 1 carat = 0.0002 kg
        },
        Time: {
            'Hours (hrs)': 3600, // 1 hour = 3600 seconds
            'Minutes (min)': 60, // 1 minute = 60 seconds
            'Seconds (sec)': 1, // Base unit
            'Milliseconds (ms)': 1e-3, // 1 millisecond = 0.001 seconds
            'Microseconds (µs)': 1e-6, // 1 microsecond = 0.000001 seconds
            'Nanoseconds (ns)': 1e-9, // 1 nanosecond = 0.000000001 seconds
            'Picoseconds (ps)': 1e-12, // 1 picosecond = 0.000000000001 seconds
            'Days': 86400, // 1 day = 86400 seconds
            'Weeks': 604800, // 1 week = 604800 seconds
            'Months': 2.628e6, // 1 month = 2.628 million seconds (approx.)
            'Years': 3.154e7 // 1 year = 31.54 million seconds (approx.)
        },
        Speed: {
            'Meters per second (m/s)': 1, // Base unit (m/s)
            'Kilometers per hour (km/h)': 0.277778, // 1 km/h = 0.277778 m/s
            'Miles per hour (mph)': 0.44704, // 1 mph = 0.44704 m/s
            'Feet per second (ft/s)': 0.3048 // 1 ft/s = 0.3048 m/s
        },
        Data: {
            'Bits (b)': 1, // Base unit: 1 bit
            'Bytes (B)': 8, // 1 Byte = 8 bits
            'Kilobytes (KB)': 8192, // 1 Kilobyte = 8192 bits (1024 Bytes * 8 bits)
            'Megabytes (MB)': 8388608, // 1 Megabyte = 8388608 bits (1024 Kilobytes * 8192 bits)
            'Gigabytes (GB)': 8.59e9, // 1 Gigabyte = 8589934592 bits (1024 Megabytes * 8388608 bits)
            'Terabytes (TB)': 8.796e12 // 1 Terabyte = 8796093022208 bits (1024 Gigabytes * 8.59e9 bits)
        },
        Fuel: {
            'Liters': 1,               // Base unit (Liters)
            'Gallons (gallons)': 3.78541, // 1 gallon = 3.78541 liters
            'Barrels': 158.987          // 1 barrel = 158.987 liters
        },
        Pressure: {
            'Pascals (Pa)': 1, // Base unit (Pascals)
            'Kilopascals (kPa)': 1000, // 1 kPa = 1000 Pascals
            'Bar': 100000, // 1 Bar = 100,000 Pascals
            'Atmospheres (atm)': 101325, // 1 atm = 101,325 Pascals
            'Millimeters of Mercury (mmHg)': 133.322, // 1 mmHg = 133.322 Pascals
            'Pounds per Square Inch (psi)': 6894.76 // 1 psi = 6894.76 Pascals
        },

    };

	
 // Event listeners for button clicks to set the category
	document.querySelectorAll('.converter-tabs button').forEach(button => {
	    button.addEventListener('click', function() {
	        const category = this.textContent;  // Get the button text for the category
	        showDropdown(category); // Update dropdowns with units for the category
	    });
	});
	
	// Function to populate dropdowns with units for the selected category
	function showDropdown(category) {
	    if (!conversionFactors[category]) {
	        console.error("Invalid category selected: " + category);
	        return;
	    }

	    selectedCategory = category;  // Set the selected category
	    const fromSelect = document.getElementById('from-unit');
	    const toSelect = document.getElementById('to-unit');
	    fromSelect.innerHTML = '';  // Clear previous options
	    toSelect.innerHTML = '';

	    const units = Object.keys(conversionFactors[category]);  // Get available units
	    units.forEach(unit => {
	        const optionFrom = document.createElement('option');
	        optionFrom.value = unit;
	        optionFrom.textContent = unit;
	        fromSelect.appendChild(optionFrom);

	        const optionTo = document.createElement('option');
	        optionTo.value = unit;
	        optionTo.textContent = unit;
	        toSelect.appendChild(optionTo);
	    });

	    // Set default selected units and trigger conversion
	    if (units.length > 0) {
	        fromSelect.value = units[0];
	        toSelect.value = units[1] || units[0];
	        convert();  // Trigger conversion
	    }

	    // Highlight the selected button
	    document.querySelectorAll('.converter-tabs button').forEach(btn => {
	        btn.classList.remove('focused');  // Remove highlight from all buttons
	    });
	    const clickedButton = Array.from(document.querySelectorAll('.converter-tabs button'))
	                               .find(btn => btn.textContent === category);
	    if (clickedButton) {
	        clickedButton.classList.add('focused');  // Highlight the clicked button
	    }
	}

	// Initialize page with default Length category
	window.onload = function () {
	    showButtons(); // Display buttons based on current set
	    showDropdown('Length');  // Set default dropdown to Length category
	};
	
	// Conversion function to calculate and display converted values
	function convert() {
	    const fromUnit = document.getElementById('from-unit').value;
	    const toUnit = document.getElementById('to-unit').value;
	    const fromValue = parseFloat(document.getElementById('from-value').value);

	    // Validate input and selected category
	    if (!selectedCategory || !conversionFactors[selectedCategory] || !fromUnit || !toUnit || isNaN(fromValue)) {
	        document.getElementById('to-value').value = '';  // Clear output if conversion is not possible
	        return;
	    }

	    // Handle same-unit conversion
	    if (fromUnit === toUnit) {
	        document.getElementById('to-value').value = fromValue;
	        return;
	    }

	    let convertedValue;

	    // Special handling for temperature conversions
	    if (selectedCategory === 'Temp') {
	        if (fromUnit.includes("Celsius") && toUnit.includes("Fahrenheit")) {
	            convertedValue = (fromValue * 9 / 5) + 32;
	        } else if (fromUnit.includes("Fahrenheit") && toUnit.includes("Celsius")) {
	            convertedValue = (fromValue - 32) * 5 / 9;
	        } else if (fromUnit.includes("Celsius") && toUnit.includes("Kelvin")) {
	            convertedValue = fromValue + 273.15;
	        } else if (fromUnit.includes("Kelvin") && toUnit.includes("Celsius")) {
	            convertedValue = fromValue - 273.15;
	        } else if (fromUnit.includes("Fahrenheit") && toUnit.includes("Kelvin")) {
	            convertedValue = (fromValue - 32) * 5 / 9 + 273.15;
	        } else if (fromUnit.includes("Kelvin") && toUnit.includes("Fahrenheit")) {
	            convertedValue = ((fromValue - 273.15) * 9 / 5) + 32;
	        } else {
	            document.getElementById('to-value').value = 'Error';
	            return;
	        }
	    } else {
	        // Standard unit conversion using conversion factors
	        const conversionFactor = conversionFactors[selectedCategory][fromUnit] / conversionFactors[selectedCategory][toUnit];
	        convertedValue = fromValue * conversionFactor;
	    }

	    // Set precision based on value size
	    let precision = convertedValue < 1 ? 6 : convertedValue < 10 ? 4 : 2;

	    // Display converted value
	    document.getElementById('to-value').value = !isNaN(convertedValue)
	        ? parseFloat(convertedValue.toFixed(precision))
	        : 'Error';
	}

	// Function to swap the values of the input and output fields
	function exchangeValues() {
	    var fromValue = document.getElementById("from-value").value;
	    var toValue = document.getElementById("to-value").value;
	    document.getElementById("from-value").value = toValue;
	    document.getElementById("to-value").value = fromValue;
	}
</script>

</body>
</html>