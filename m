Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425839;
	b=MqQKGPivuSm85zvFvvAn83Wpji/Ppbf8pUABPojvkdabGuoOxIa4spXCiGGAp9Jbh2aD
	 96Jr28NAmTiXIxEkG/9qEXQCHVy9SD+djcqro+0hxccqEcJONE1Vmrn47gbcvKgc9XlbN
	 LM6JJct0BxaRQvDamnQpZIYEd0Yt8oadccOxlzViw5Fy4LQcB6ZHf2G3XLlgizzwLr/Dh
	 xXVFFOHeIRm+5gYgXWKLqEPGAsbzmMbV+Dlwr8oV8oEDCu/hDGIXZSznF6bN8CST8rQwG
	 5nIatEg4kzP1XzQ9VDMKwneMPP2bYbCqXepQbs5sCXjeI8CLovGWY0zlN+lpWW9bZug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=+4ZUHr/ODbcGpgVCJ2dkRO9bcWefxP6ynR0Sp7R3UsE=;
	b=MItJv8cnSDrjW3y1jWDiINdXix5XX+zRCQ+nfzleRillAh91qtyGUDbxbs1kPrN9ms4l
	 O+D3CuKMxkfcqs/J5ngOtEIPQsOs+laTVG+T3+DN5oPHSKs07M/lJJAgnDwFhY7W6YNEv
	 JQFdLXbFRIBiG19tXcI4+QqrZaL4xh5UfKJCmZH9xf783nufgd5nTmDcOrgAWgQWRLYEL
	 tf7LUONSKhFcrZ4f5RSLkmIZP+Q6sTXXKtk0M6RpPO/zGuWJ+PUCuSF6L/KonUTban8Oi
	 Fi5TSp4pY+rOv8F/r+z2zIVPGG2xblXxgMpqhYyCXM05DEnHRZJW74fWUgUsDBuB8LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aGiKzKTd;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1D4C606A685
	for <io-uring@vger.kernel.org>; Fri,  4 Dec 2026 23:10:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1D4C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aGiKzKTd
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386c3309469so2624977eec.0
        for <io-uring@vger.kernel.org>; Fri, 04 Dec 2026 15:10:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796425838; x=1797030638; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+4ZUHr/ODbcGpgVCJ2dkRO9bcWefxP6ynR0Sp7R3UsE=;
        b=aGiKzKTdTlnc7HRkMCDnBzaF0lLoWZ37xV6KStZZoTF8wKFIDblIEO1H9iQ8JAzLpR
         0Q3H1h2+WAwhRxx3LluNsP77BZTsGz4fxB34zbgp0CGEL2lGlayb0iK6XsMdumAbcUsq
         3ia9bmfRM02TgDWBV0u3fhIXWvfsKqHWmGVQDb++XfaQXT4FOcJrjN7z8M8cxgWKeZ9j
         Q68yCxPbkECHY/w9INGDKvdNlS742MmSktIxSSWqNlotUj9HtqYWlkyxxtnmda7Nda+a
         ww1S8HsvjWiGRNRnP6rrALrGXZSvAl39KA9clKY339bb7JZQngs6MASRKRwTjovdrR2K
         9otg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425838; x=1797030638;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+4ZUHr/ODbcGpgVCJ2dkRO9bcWefxP6ynR0Sp7R3UsE=;
        b=1PnHBOjnXnHbWrL4+jlisvpUqYXwI2w+qclydt3k9ru5jspxosAUbHlgeAEdOn2Nl4
         8P5dX240ws401JEyZnD0e7RnY2BmzomYnFdGu8QH5RbNweFd/f42hjZ0/buNkVCFhRGU
         4O5LSFE8R30XKqwdRHkU+Nwp40T4ynyebYD7YT8d8fE0FjEV8l80sP0uilw467TsZ4I1
         Fc0KZJ2+TGmuAFjdVEfHVS1yr1zJj+UsgS2b/s56NB6IF12V2G7hwFu7xNIGdRCtHpnZ
         piA5UYcvNXXJIJFflrRMNxRga2VB6Z7lHJrrhrw39375N7KkJ2k4ruusxxJt4Xmg3Zt0
         8Mog==
X-Forwarded-Encrypted: i=1; AL+hErGSSXzcoWcOY9gkFICuDYKD4izU1QWKyqOe4EWWBbL5NFafxouoXaMihoqBkJSZqxNSW5K78vw/VA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+QtAE1KGqF7/NyNwZ5Yfy6nf+LjTJfAgihX6orYpduiltRPYht
	x+7zsVMHNhABnCkPiKdVtmUmTyCEJLfZQObfcu/z6FrRYGKDQk+dXjE+aPycljkTupvyrIRRDHr
	bB9jY3/gRBj0J/ZLp9lU7b5fkOw==
X-Received: from dlea12-n1.prod.google.com ([2002:a05:701b:420c:10b0:1a2:fac5:d706])
 (user=almasrymina job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701a:ccd5:20b0:179:a1d0:be39 with SMTP id a92af1059eb24-1b5d724773bmr2613144c88.29.1796425837778;
 Fri, 04 Dec 2026 15:10:37 -0800 (PST)
Date: Fri,  4 Dec 2026 23:10:30 +0000
In-Reply-To: <20261204231030.3815575-1-almasrymina@google.com>
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204231030.3815575-1-almasrymina@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204231030.3815575-7-almasrymina@google.com>
Subject: [PATCH net-next v5 6/6] selftests: net: add leased devmem RX and TX
 netdev unregister tests
From: Mina Almasry <almasrymina@google.com>
To: netdev@vger.kernel.org
Cc: Mina Almasry <almasrymina@google.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-kselftest@vger.kernel.org, Stanislav Fomichev <sdf.kernel@gmail.com>, 
	Bobby Eshleman <bobbyeshleman@meta.com>, Nikolay Aleksandrov <razor@blackwall.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, David Wei <dw@davidwei.uk>, 
	Pavel Begunkov <asml.silence@gmail.com>, Jens Axboe <axboe@kernel.dk>, 
	Weiming Shi <bestswngs@gmail.com>, io-uring@vger.kernel.org, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Ilias Apalodimas <ilias.apalodimas@linaro.org>
Content-Type: text/plain; charset="UTF-8"

Extend nl_netdev.py to cover netdev unregistration and validation for
devmem RX and TX bindings on a virtual netkit device leasing an RX queue
from netdevsim:

1. devmem_lease_bind_rx_unregister_check: verifies direct bind-rx on a
   leased-out physical queue and mixed unleased/leased bitmaps on netkit
   are rejected with EOPNOTSUPP, and verifies clean immediate dmabuf
   detach both when netkit is deleted first (while netdevsim stays up)
   and when netdevsim is unregistered directly (cascading unregistration
   to netkit).
2. devmem_lease_bind_rx_netns_check: binds a leased RX dmabuf, moves
   netkit into a child netns, and verifies clean dmabuf detach and
   physical queue cleanup when the netns exits while the netlink socket
   remains open.
3. devmem_lease_bind_tx_unregister_check: binds a TX dmabuf to a netkit
   device backed by a leased netdevsim queue and verifies the physical
   TX mapping remains attached when netkit is deleted first and detaches
   immediately when netdevsim is unregistered.

Signed-off-by: Mina Almasry <almasrymina@google.com>
---
v4 -> v5:
- Add negative checks for direct bind-rx on leased-out physical queues
  and mixed unleased/leased bitmaps on netkit.
- Add devmem_lease_bind_rx_netns_check for netkit netns exit teardown.
- Update devmem_lease_bind_tx_unregister_check to verify the physical TX
  mapping remains attached when netkit is deleted first.

---
 tools/testing/selftests/net/nl_netdev.py | 223 ++++++++++++++++++++++-
 1 file changed, 219 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/net/nl_netdev.py b/tools/testing/selftests/net/nl_netdev.py
index dd0321c0b463a..bfc1e165df633 100755
--- a/tools/testing/selftests/net/nl_netdev.py
+++ b/tools/testing/selftests/net/nl_netdev.py
@@ -12,8 +12,10 @@ import os
 import struct
 from os import system
 from lib.py import ksft_run, ksft_exit, KsftFailEx, KsftSkipEx
-from lib.py import ksft_eq, ksft_ge, ksft_ne, ksft_raises, ksft_busy_wait
-from lib.py import EthtoolFamily, NetdevFamily, NetdevSimDev, NlError, defer, ip
+from lib.py import ksft_eq, ksft_ge, ksft_in, ksft_ne, ksft_not_in
+from lib.py import ksft_raises, ksft_busy_wait
+from lib.py import EthtoolFamily, NetdevFamily, NetdevSimDev, Netlink
+from lib.py import NetNS, NlError, RtnlFamily, cmd, defer, ip
 
 
 def empty_check(nf) -> None:
@@ -423,12 +425,22 @@ def _dmabuf_attach_count(dmabuf_fd) -> int:
     raise KsftFailEx(f"dma-buf {ino} not found in {path}")
 
 
-def _devmem_bind(bind, attrs) -> None:
+def _devmem_bind(bind, attrs, phys_attrs=None) -> None:
     """Run a devmem bind op, skip the test if the device can't do devmem."""
     try:
         bind(attrs)
     except NlError as e:
         if e.error == errno.EOPNOTSUPP:
+            if phys_attrs is not None:
+                try:
+                    bind(phys_attrs)
+                except NlError as probe_e:
+                    if probe_e.error == errno.EOPNOTSUPP:
+                        raise KsftSkipEx(
+                            f"devmem binding not supported: {probe_e}"
+                        ) from probe_e
+                    raise e from probe_e
+                raise
             raise KsftSkipEx(f"devmem binding not supported: {e}") from e
         raise
 
@@ -483,6 +495,206 @@ def devmem_bind_tx_unregister_check(_nf) -> None:
     nf_priv.close()
 
 
+def _create_netkit_single(rxqueues=2):
+    """Create a single-device netkit interface for queue lease tests."""
+    ifname = f"nk{os.getpid()}"
+    try:
+        with RtnlFamily() as rtnl:
+            rtnl.newlink(
+                {
+                    "ifname": ifname,
+                    "linkinfo": {
+                        "kind": "netkit",
+                        "data": {
+                            "mode": "l2",
+                            "pairing": "single",
+                        },
+                    },
+                    "num-rx-queues": rxqueues,
+                },
+                flags=[Netlink.NLM_F_CREATE, Netlink.NLM_F_EXCL],
+            )
+    except NlError as e:
+        if e.error in (errno.EOPNOTSUPP, errno.ENOENT):
+            raise KsftSkipEx(f"netkit single mode not supported: {e}") from e
+        raise
+    defer(cmd, f"ip link del dev {ifname}", fail=False)
+
+    link = ip(f"-d link show dev {ifname}", json=True)[0]
+    return ifname, link["ifindex"]
+
+
+def _queue_lease(nf, nk_ifindex, phys_ifindex, phys_qid=1):
+    try:
+        return nf.queue_create({
+            "ifindex": nk_ifindex,
+            "type": "rx",
+            "lease": {
+                "ifindex": phys_ifindex,
+                "queue": {"id": phys_qid, "type": "rx"},
+            },
+        })
+    except NlError as e:
+        if e.error == errno.EOPNOTSUPP:
+            raise KsftSkipEx(f"queue lease not supported: {e}") from e
+        raise
+
+
+def devmem_lease_bind_rx_unregister_check(nf) -> None:
+    """Verify leased RX devmem bindings detach cleanly on virt/phys unregister."""
+    for remove_virt_first in (False, True):
+        dmabuf_fd = _create_udmabuf()
+        defer(os.close, dmabuf_fd)
+        nf_priv = NetdevFamily()
+        defer(nf_priv.close)
+        nsimdev = NetdevSimDev(queue_count=2)
+        defer(nsimdev.remove)
+        nsim = nsimdev.nsims[0]
+
+        ip(f"link set dev {nsim.ifname} up")
+        with EthtoolFamily() as ef:
+            ef.rings_set({"header": {"dev-index": nsim.ifindex},
+                          "tcp-data-split": "enabled"})
+
+        nk_ifname, nk_ifindex = _create_netkit_single(rxqueues=2)
+        ip(f"link set dev {nk_ifname} up")
+
+        res = _queue_lease(nf, nk_ifindex, nsim.ifindex)
+
+        _devmem_bind(nf_priv.bind_rx, {
+            "ifindex": nk_ifindex,
+            "fd": dmabuf_fd,
+            "queues": [{"id": res["id"], "type": "rx"}],
+        }, phys_attrs={
+            "ifindex": nsim.ifindex,
+            "fd": dmabuf_fd,
+            "queues": [{"id": 0, "type": "rx"}],
+        })
+        ksft_ge(_dmabuf_attach_count(dmabuf_fd), 1)
+        phys_q = nf.queue_get({"ifindex": nsim.ifindex, "id": 1, "type": "rx"})
+        ksft_in("dmabuf", phys_q)
+        ksft_in("lease", phys_q)
+
+        if not remove_virt_first:
+            # Reject direct bind-rx on a leased-out physical queue.
+            with ksft_raises(NlError) as e:
+                nf_priv.bind_rx({
+                    "ifindex": nsim.ifindex,
+                    "fd": dmabuf_fd,
+                    "queues": [{"id": 1, "type": "rx"}],
+                })
+            ksft_eq(e.exception.error, errno.EOPNOTSUPP)
+
+            # Reject mixed unleased + leased queue bitmaps on the virtual device.
+            with ksft_raises(NlError) as e:
+                nf_priv.bind_rx({
+                    "ifindex": nk_ifindex,
+                    "fd": dmabuf_fd,
+                    "queues": [
+                        {"id": 0, "type": "rx"},
+                        {"id": res["id"], "type": "rx"},
+                    ],
+                })
+            ksft_eq(e.exception.error, errno.EOPNOTSUPP)
+
+        if remove_virt_first:
+            ip(f"link del dev {nk_ifname}")
+            phys_q = nf.queue_get({"ifindex": nsim.ifindex, "id": 1,
+                                   "type": "rx"})
+            ksft_not_in("dmabuf", phys_q)
+            ksft_not_in("lease", phys_q)
+            ksft_eq(_dmabuf_attach_count(dmabuf_fd), 0)
+            nsimdev.remove()
+        else:
+            nsimdev.remove()
+            ksft_ne(cmd(f"ip link show dev {nk_ifname}", fail=False).ret, 0)
+            cmd(f"ip link del dev {nk_ifname}", fail=False)
+        ksft_eq(_dmabuf_attach_count(dmabuf_fd), 0)
+
+        nf_priv.close()
+
+
+def devmem_lease_bind_rx_netns_check(nf) -> None:
+    """Verify leased RX devmem bindings detach cleanly on netns teardown."""
+    dmabuf_fd = _create_udmabuf()
+    defer(os.close, dmabuf_fd)
+    nf_priv = NetdevFamily()
+    defer(nf_priv.close)
+    nsimdev = NetdevSimDev(queue_count=2)
+    defer(nsimdev.remove)
+    nsim = nsimdev.nsims[0]
+
+    ip(f"link set dev {nsim.ifname} up")
+    with EthtoolFamily() as ef:
+        ef.rings_set({"header": {"dev-index": nsim.ifindex},
+                      "tcp-data-split": "enabled"})
+
+    nk_ifname, nk_ifindex = _create_netkit_single(rxqueues=2)
+    ip(f"link set dev {nk_ifname} up")
+
+    res = _queue_lease(nf, nk_ifindex, nsim.ifindex)
+    _devmem_bind(nf_priv.bind_rx, {
+        "ifindex": nk_ifindex,
+        "fd": dmabuf_fd,
+        "queues": [{"id": res["id"], "type": "rx"}],
+    }, phys_attrs={
+        "ifindex": nsim.ifindex,
+        "fd": dmabuf_fd,
+        "queues": [{"id": 0, "type": "rx"}],
+    })
+    ksft_ge(_dmabuf_attach_count(dmabuf_fd), 1)
+
+    with NetNS() as netns:
+        ip(f"link set dev {nk_ifname} netns {netns.name}")
+        ip(f"link set dev {nk_ifname} up", ns=netns)
+
+    ksft_busy_wait(lambda: _dmabuf_attach_count(dmabuf_fd) == 0, deadline=10)
+    phys_q = nf.queue_get({"ifindex": nsim.ifindex, "id": 1, "type": "rx"})
+    ksft_not_in("dmabuf", phys_q)
+    ksft_not_in("lease", phys_q)
+    nf_priv.close()
+
+
+def devmem_lease_bind_tx_unregister_check(nf) -> None:
+    """Verify leased TX devmem bindings detach cleanly on virt/phys unregister."""
+    for remove_virt_first in (False, True):
+        dmabuf_fd = _create_udmabuf()
+        defer(os.close, dmabuf_fd)
+        nf_priv = NetdevFamily()
+        defer(nf_priv.close)
+        nsimdev = NetdevSimDev(queue_count=2)
+        defer(nsimdev.remove)
+        nsim = nsimdev.nsims[0]
+
+        ip(f"link set dev {nsim.ifname} up")
+
+        nk_ifname, nk_ifindex = _create_netkit_single(rxqueues=2)
+        ip(f"link set dev {nk_ifname} up")
+
+        _queue_lease(nf, nk_ifindex, nsim.ifindex)
+
+        _devmem_bind(nf_priv.bind_tx, {
+            "ifindex": nk_ifindex,
+            "fd": dmabuf_fd,
+        }, phys_attrs={
+            "ifindex": nsim.ifindex,
+            "fd": dmabuf_fd,
+        })
+        ksft_ge(_dmabuf_attach_count(dmabuf_fd), 1)
+
+        if remove_virt_first:
+            ip(f"link del dev {nk_ifname}")
+            ksft_ge(_dmabuf_attach_count(dmabuf_fd), 1)
+            nsimdev.remove()
+        else:
+            nsimdev.remove()
+            ksft_ne(cmd(f"ip link show dev {nk_ifname}", fail=False).ret, 0)
+            cmd(f"ip link del dev {nk_ifname}", fail=False)
+        ksft_eq(_dmabuf_attach_count(dmabuf_fd), 0)
+
+        nf_priv.close()
+
+
 def main() -> None:
     """ Ksft boiler plate main """
     nf = NetdevFamily()
@@ -498,7 +710,10 @@ def main() -> None:
               page_pool_ifindex_leak_check,
               page_pool_stats_ifindex_check,
               devmem_bind_rx_unregister_check,
-              devmem_bind_tx_unregister_check
+              devmem_bind_tx_unregister_check,
+              devmem_lease_bind_rx_unregister_check,
+              devmem_lease_bind_rx_netns_check,
+              devmem_lease_bind_tx_unregister_check
               ],
              args=(nf, ))
     ksft_exit()
-- 
2.56.1.915.g69d5ec7298-goog

