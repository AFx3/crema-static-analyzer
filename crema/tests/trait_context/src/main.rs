trait Step {
    fn value(&self) -> i32 {
        1
    }

    fn advance(&self) -> i32 {
        self.value()
    }
}

struct First;
struct Second;

impl Step for First {
    fn value(&self) -> i32 {
        2
    }

    fn advance(&self) -> i32 {
        first_value(self)
    }
}

impl Step for Second {
    fn value(&self) -> i32 {
        3
    }

    fn advance(&self) -> i32 {
        second_value(self)
    }
}

#[inline(never)]
fn first_value<T: Step>(step: &T) -> i32 {
    step.value()
}

#[inline(never)]
fn second_value<T: Step>(step: &T) -> i32 {
    step.value()
}

#[cfg(feature = "ffi")]
extern "C" {
    fn step_foreign(value: i32) -> i32;
}

fn main() {
    let first = First.advance();
    let second = Second.advance();
    #[cfg(feature = "ffi")]
    let first = unsafe { step_foreign(first) };
    std::hint::black_box((first, second));
}
