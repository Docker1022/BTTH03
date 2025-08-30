package Test;

public class Main {
	public static void main(String[] args) {
		try {
			System.out.println(new DBConnection().getConnectionW());
		} catch (Exception e) {
			e.printStackTrace();
		}
	}
}
