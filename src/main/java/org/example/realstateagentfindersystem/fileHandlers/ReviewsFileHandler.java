package org.example.realstateagentfindersystem.fileHandlers;

import org.example.realstateagentfindersystem.models.Review;

import java.io.BufferedWriter;
import java.io.File;
import java.io.FileWriter;
import java.io.IOException;
import java.time.LocalDate;

public class ReviewsFileHandler {
    public static boolean addReview(Review review) {
        boolean isReviewAdded = false;

        String title = review.getReviewTitle();
        String content = review.getReviewContent();
        String reviewCreatedUser = review.getReviewCreatedUser();
        String reviewForAgent = review.getReviewForAgent();
        String transactionType = review.getTransactionType();
        LocalDate date = review.getDate();
        String starsCount = String.valueOf(review.getStarsCount());

        File file = new File("D:\\Lab Submissions\\Y1S2\\OOP Projects\\RealStateAgentFinderSystem\\src\\app-data\\reviews.txt");

        try (BufferedWriter writer = new BufferedWriter(new FileWriter(file, true))) {
            String details = String.join("|", title, content, reviewCreatedUser, reviewForAgent, transactionType, date.toString(), starsCount);
            writer.write(details);
            writer.newLine();
            isReviewAdded = true;

        } catch (IOException e) {
            System.out.println("Error : "+e.getMessage());
        }

        return isReviewAdded;
    }
}
