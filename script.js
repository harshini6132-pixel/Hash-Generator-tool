async function generateHash() {

    const text = document.getElementById("inputText").value;
    const algorithm = document.getElementById("algorithm").value;
    const result = document.getElementById("hashResult");
    const message = document.getElementById("message");

    if (text.trim() === "") {
        message.textContent = "Please enter some text!";
        result.value = "";
        return;
    }

    try {
        const response = await fetch("/generate", {
            method: "POST",
            headers: {
                "Content-Type": "application/json"
            },
            body: JSON.stringify({
                text: text,
                algorithm: algorithm
            })
        });

        const data = await response.json();

        if (!response.ok) {
            throw new Error(data.error || "Hash generation failed");
        }

        result.value = data.hash;
        message.textContent = "Hash generated successfully!";

    } catch (error) {
        message.textContent = "Backend connection failed. Start the backend.";
    }
}

function copyHash() {

    const result = document.getElementById("hashResult");

    if (result.value === "") {
        document.getElementById("message").textContent =
            "No hash available to copy!";
        return;
    }

    navigator.clipboard.writeText(result.value)
        .then(() => {
            document.getElementById("message").textContent =
                "Hash copied successfully!";
        });
}
