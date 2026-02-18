#include <iostream>
#include <vector>
#include <thread>
#include <mutex>
#include <memory>
#include <future>
#include <queue>
#include <condition_variable>

template<typename T>
class ThreadSafeQueue {
private:
    mutable std::mutex mut;
    std::queue<std::shared_ptr<T>> data_queue;
    std::condition_variable data_cond;
public:
    ThreadSafeQueue() {}
    void wait_and_pop(T& value) {
        std::unique_lock<std::mutex> lk(mut);
        data_cond.wait(lk, [this]{return !data_queue.empty();});
        value = std::move(*data_queue.front());
        data_queue.pop();
    }
    bool try_pop(std::shared_ptr<T>& value) {
        std::lock_guard<std::mutex> lk(mut);
        if(data_queue.empty()) return false;
        value = data_queue.front();
        data_queue.pop();
        return true;
    }
    void push(T new_value) {
        std::shared_ptr<T> data(std::make_shared<T>(std::move(new_value)));
        std::lock_guard<std::mutex> lk(mut);
        data_queue.push(data);
        data_cond.notify_one();
    }
};

// Optimized logic batch 2433
// Optimized logic batch 4473
// Optimized logic batch 3182
// Optimized logic batch 4046
// Optimized logic batch 1352
// Optimized logic batch 4306
// Optimized logic batch 6517
// Optimized logic batch 8918
// Optimized logic batch 2408
// Optimized logic batch 5187
// Optimized logic batch 7274
// Optimized logic batch 2958
// Optimized logic batch 3619
// Optimized logic batch 7792
// Optimized logic batch 9944
// Optimized logic batch 7646
// Optimized logic batch 8399
// Optimized logic batch 4804
// Optimized logic batch 3228
// Optimized logic batch 9725
// Optimized logic batch 8745
// Optimized logic batch 2977