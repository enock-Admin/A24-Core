const express = require('express');
const mongoose = require('mongoose');
const path = require('path');
const app = express();

app.use(express.json());

// 🗄️ CONNECT TO YOUR ACTIVE MONGODB CLUSTER A24
const mongoURI = "mongodb+srv://enockchepkwony88_db_user:enock88@clustera24.bbf1rde.mongodb.net/a24_database?retryWrites=true&w=majority&appName=ClusterA24";
mongoose.connect(mongoURI)
    .then(() => console.log('[A24-DATABASE] Successfully connected to your MongoDB ClusterA24!'))
        .catch(err => console.error(`[A24-DATABASE-ERROR] Connection Failed: ${err.message}`));

        // 📝 MONGODB SCHEMA STRINGS CONFIGURATION
        const UserSchema = new mongoose.Schema({
                username: { type: String, required: true, unique: true, lowercase: true, trim: true },
                    lockedIP: { type: String, default: null },
                        status: { type: String, enum: ['active', 'disabled'], default: 'disabled' },
                            tierName: { type: String, default: 'None' },
                                expirationTime: { type: Date, default: null },
                                    v2rayConfigLink: { type: String, default: null }
        }, { timestamps: true });

        const User = mongoose.model('User', UserSchema);

        // 🖥️ INJECT HTML DESIGNS DIRECTLY INTO THE API ROUTER
        app.get('/dashboard', (req, res) => res.sendFile(path.join(__dirname, 'dashboard.html')));
        app.get('/store', (req, res) => res.sendFile(path.join(__dirname, 'index.html')));

        // Dynamic path linkages for each left menu column link tab view asset
        app.get('/user-vault', (req, res) => res.sendFile(path.join(__dirname, 'user-vault.html')));
        app.get('/package-factory', (req, res) => res.sendFile(path.join(__dirname, 'package-factory.html')));
        app.get('/payment-ledger', (req, res) => res.sendFile(path.join(__dirname, 'payment-ledger.html')));

        // API Endpoint to stream database information blocks to the panel dashboard
        app.get('/api/v1/system-stats', async (req, res) => {
                try {
                            const activeTunnels = await User.countDocuments({ status: 'active' });
                                    res.status(200).json({ revenue: 0, activeTunnels: activeTunnels });
                } catch (err) {
                            res.status(500).json({ error: err.message });
                }
        });

        // API Endpoint to query all registered system accounts for your User Vault
        app.get('/api/v1/users', async (req, res) => {
                try {
                            const users = await User.find({}).sort({ createdAt: -1 });
                                    res.status(200).json(users);
                } catch (err) {
                            res.status(500).json({ error: err.message });
                }
        });

        // 💳 PAYHERO WEBHOOK LISTENER GATEWAY
        app.post('/api/v1/payhero-callback', async (req, res) => {
                const { status, amount, reference } = req.body;
                    if (status === 'Success') {
                                console.log(`[A24-PAYMENT] Successful receipt recorded: KSh ${amount}`);
                    }
                        res.sendStatus(200);
        });

        const PORT = 5000;
        app.listen(PORT, () => console.log(`[A24-LITE] Core Engine Active on System Port ${PORT}`));
        
                    }
        })
                }
                }
        })
                }
                }
        })
        })