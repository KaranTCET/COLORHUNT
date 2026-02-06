package dao;

import java.sql.*;

public class GameDAO {

    public static void saveGame(int uid, int score, String level, float accuracy) {
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO games(user_id,score,level,accuracy) VALUES(?,?,?,?)");

            ps.setInt(1, uid);
            ps.setInt(2, score);
            ps.setString(3, level);
            ps.setFloat(4, accuracy);

            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
