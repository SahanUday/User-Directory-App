
cl import from "@tanstack/react-query" { QueryClient, QueryClientProvider, useQuery }

cl{

    glob queryClient = Reflect.construct(QueryClient, []);

    async def fetchUsers() -> any {
        res = await fetch("https://jsonplaceholder.typicode.com/users");
        return res.json();
    }

    def renderItem(data: dict, index: int) -> any {
        return (
            <div style={{
                border: "1px solid #ddd",
                borderRadius: "8px",
                padding: "20px",
                margin: "10px",
                boxShadow: "0 2px 4px rgba(0,0,0,0.1)",
                backgroundColor: "white"
            }}>
                <h2 style={{ margin: "0 0 15px 0", color: "#333" }}>{data["name"]}</h2>
                <div style={{ lineHeight: "1.8" }}>
                    <p style={{ margin: "5px 0" }}>
                        <strong>📧 Email:</strong> {data["email"]}
                    </p>
                    <p style={{ margin: "5px 0" }}>
                        <strong>📱 Phone:</strong> {data["phone"]}
                    </p>
                    <p style={{ margin: "5px 0" }}>
                        <strong>🌐 Website:</strong> {data["website"]}
                    </p>
                </div>
            </div>
        );
    }
    
    def Users() {
        queryResult = useQuery({
            queryKey: ["users"],
            queryFn: fetchUsers,
        });

        if (queryResult.isLoading){ 
        return <p>Loading...</p>;
        }
        if (queryResult.error){ 
            return <p>Error!</p>;
        }
        return (
            <div style={{
                display: "grid",
                gridTemplateColumns: "repeat(auto-fill, minmax(300px, 1fr))",
                gap: "20px",
                padding: "20px"
            }}>
                {(queryResult.data).map(renderItem)}
            </div>
        );
    }

    def:pub app -> any {
        return <QueryClientProvider client={queryClient}>
            <div style={{ fontFamily: "Arial, sans-serif", backgroundColor: "#f5f5f5", minHeight: "100vh" }}>
                <h1 style={{ 
                    textAlign: "center", 
                    padding: "20px", 
                    margin: "0", 
                    backgroundColor: "#4CAF50", 
                    color: "white" 
                }}>Users Directory</h1>
                <Users />
            </div>
        </QueryClientProvider>;
    
    }
}
