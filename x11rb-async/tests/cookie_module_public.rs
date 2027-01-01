//! Regression test for https://github.com/psychon/x11rb/issues/957

#[test]
fn cookie_module_is_public_like_x11rb() {
    // x11rb exposes `x11rb::cookie::Cookie`; this path must compile for x11rb-async too.
    use x11rb_async::connection::Connection;
    use x11rb_async::cookie::VoidCookie;

    fn _uses_cookie<C: Connection + ?Sized>(_marker: core::marker::PhantomData<VoidCookie<'_, C>>) {
    }
}
