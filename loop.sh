#!/bin/bash
# Usage: ./loop.sh

# CONFIGURATION
# We use 'agy prompt' which is the standard command for the native agent
MODEL="gemini-3-pro" # Uses your free quota as an Antigravity user or you can choose between the models offered on Antigravity

# 1. THE LOOP
while true; do
    echo "---------------------------------------------------"
    echo "🤖 RALPH LOOP: Waking up Gemini..."
    
    # 2. READ CONTEXT (Fresh Memory Every Time)
    # We construct the prompt dynamically so the agent sees the latest file state
    PLAN=$(cat IMPLEMENTATION_PLAN.md 2>/dev/null || echo "No plan yet.")
    SPECS=$(find specs/ -name "*.md" -exec cat {} + 2>/dev/null)
    
    # 3. DEFINE THE PROMPT
    # We tell Gemini to act as a build agent and output ONLY the file content
    PROMPT="
    ROLE: You are an autonomous build agent.
    CONTEXT:
    - Specs: $SPECS
    - Current Plan: $PLAN
    
    TASK:
    1. Read the IMPLEMENTATION_PLAN.md.
    2. Pick the first 'NOT DONE' task.
    3. Write the code for this task.
    4. Output the result in this format:
       ## FILE: path/to/file.ext
       (File content here)
       ## UPDATE_PLAN
       (Updated plan content here)
    "

    # 4. EXECUTE AGENT (Native Command)
    # --no-stream: We want the full block before acting
    # --q: Quiet mode (suppress 'thinking' logs if you want pure speed)
    OUTPUT=$(echo "$PROMPT" | agy prompt --model "$MODEL" --no-stream)

    # 5. PARSE & APPLY (The "Command" Phase)
    # This block parses the agent's text and actually creates/edits the files in the IDE
    # This simulates you typing in the editor.
    
    if [[ "$OUTPUT" == *"## FILE:"* ]]; then
        # Extract filename and content (Simplified parsing logic)
        FILE_PATH=$(echo "$OUTPUT" | grep -oP "(?<=## FILE: ).*" | head -1 | tr -d '\r')
        
        # Save the code content
        # Note: Real parsing would require a stronger regex or python helper, 
        # but this simple sed command handles the bulk.
        echo "$OUTPUT" | sed -n '/## FILE:/,/## UPDATE_PLAN/p' | sed '1d;$d' > "$FILE_PATH"
        
        echo "✅ Agent created: $FILE_PATH"
        
        # Update the plan file
        echo "$OUTPUT" | sed -n '/## UPDATE_PLAN/,$p' | sed '1d' > IMPLEMENTATION_PLAN.md
        echo "✅ Plan updated."
        
        # 6. COMMIT (Antigravity Git Integration)
        git add .
        git commit -m "feat: Auto-implemented $FILE_PATH"
        
    else
        echo "✅ No more tasks or Agent decided to stop."
        break
    fi

    # 7. RESTART
    echo "🔄 Context cleared. Restarting loop..."
    sleep 2
done