import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.StandardCopyOption;
import java.util.UUID;

public class RenameFilesToUUID {

    private static final String S3_ENDPOINT = "https://minio-api.phanescloud.com/replay/theme/";

    public static void main(String[] args) throws IOException {
        String basePath = "C:\\Users\\rave\\Desktop\\방탈출 데이터";

        File[] folderList = new File(basePath).listFiles();

        for (File folder : folderList) {
            File dir = new File(basePath + "\\" + folder.getName());

            if (dir.exists() && dir.isDirectory()) {
                renameFilesRecursively(dir);
            }
        }
    }

    private static void renameFilesRecursively(File dir) throws IOException {
        File[] files = dir.listFiles();

        if (files == null) {
            return;
        }

        System.out.println("--------------" + dir.getName() + "---------------------");
        for (File file : files) {
            if (file.isDirectory()) {
                renameFilesRecursively(file);
            } else if (file.isFile()) {
                String extension = getFileExtension(file);
                String uuid = UUID.randomUUID().toString();

                File newFile = new File(file.getParent(), uuid + extension);
                Files.move(file.toPath(), newFile.toPath(), StandardCopyOption.REPLACE_EXISTING);

                System.out.println(file.getName() + " → " + S3_ENDPOINT + newFile.getName());
            }
        }
    }

    private static String getFileExtension(File file) {
        String name = file.getName();
        int lastDot = name.lastIndexOf(".");
        if (lastDot != -1 && lastDot < name.length() - 1) {
            return name.substring(lastDot);
        }
        return "";
    }
}
