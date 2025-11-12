import 'package:flutter/material.dart';
import 'package:new_random_user/screens/userDetails.dart';
import 'package:provider/provider.dart';
import '../Widgets/user_item.dart';
import '../providers/user_provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {

    UserProvider providerObject = Provider.of<UserProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Random User",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),



      body: Consumer<UserProvider>(
        builder: (context, value, child) {


          final result = value.userData?.result;    //[]

          if (result == null) {
            providerObject.fetchUsers();
            return const Center(child: CircularProgressIndicator());
          } 
          
          
          
          else {
            return ListView.separated(
              itemCount: result.length,
              itemBuilder: (context, index) {
                final user = result[index];

                return GestureDetector(
                  onTap: () {

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => UserDetailsPage(

                          name: user["name"]["first"] + " " + user["name"]["last"],
                          email: user["email"],
                          image: user["picture"]["large"],  // Full image for details page
                          address: user["location"]["street"]["name"] + ", " +
                              user["location"]["city"] + ", " +
                              user["location"]["state"],  // Assuming address is in 'location'
                        ),
                      ),
                    );
                  },


                  child: UserItem(
                    name: user["name"]["first"] + " " + user["name"]["last"],
                    email: user["email"],
                    image: user["picture"]["thumbnail"],
                  ),
                );
              },
              separatorBuilder: (context, index) => const SizedBox(height: 10),
            );
          }
        },
      ),




      floatingActionButton: FloatingActionButton(
        onPressed: () {
          providerObject.fetchUsers();
        },
        child: const Icon(Icons.refresh),
      ),
    );
  }



  
}
